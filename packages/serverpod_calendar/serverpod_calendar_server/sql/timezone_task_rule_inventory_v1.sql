-- Apply once as schema owner after timezone_event_inventory_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_source_checkpoint (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    family text NOT NULL CHECK (family IN ('task', 'availability')),
    calendar_cursor uuid,
    source_cursor uuid,
    calendar_complete boolean NOT NULL DEFAULT true,
    scanned bigint NOT NULL DEFAULT 0 CHECK (scanned BETWEEN 0 AND 65536),
    inventory_complete boolean NOT NULL DEFAULT false,
    PRIMARY KEY (upgrade_id, scope_id, family),
    FOREIGN KEY (upgrade_id, scope_id)
        REFERENCES public.serverpod_calendar_timezone_scope_preparation (upgrade_id, scope_id)
);

CREATE TABLE public.serverpod_calendar_timezone_source_work (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    family text NOT NULL,
    source_id uuid NOT NULL,
    source_revision bigint NOT NULL CHECK (source_revision BETWEEN 1 AND 9007199254740991),
    required_proofs text[] NOT NULL CHECK (
        cardinality(required_proofs) BETWEEN 1 AND 3 AND (
            (family = 'task' AND required_proofs <@ ARRAY[
                'missingTaskData', 'invalidTaskTiming', 'dateTaskTiming', 'zonedTaskTiming', 'utcTaskHorizon',
                'taskRecurrenceOrHistory', 'retainedSource'
            ]::text[])
            OR (family = 'availability' AND required_proofs <@ ARRAY[
                'missingAvailabilityData', 'invalidAvailability', 'availabilityGeometry',
                'openingOverrides', 'retainedSource'
            ]::text[])
        )
    ),
    PRIMARY KEY (upgrade_id, scope_id, family, source_id),
    FOREIGN KEY (upgrade_id, scope_id, family)
        REFERENCES public.serverpod_calendar_timezone_source_checkpoint (upgrade_id, scope_id, family)
);

REVOKE ALL ON public.serverpod_calendar_timezone_source_checkpoint FROM PUBLIC;
REVOKE ALL ON public.serverpod_calendar_timezone_source_work FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_capture_timezone_sources(
    requested_upgrade uuid,
    admitted_generation bigint,
    requested_scope bigint,
    requested_family text,
    page_size integer DEFAULT 64
) RETURNS TABLE (scanned bigint, scan_complete boolean)
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $scan$
DECLARE
    activation public.serverpod_calendar_timezone_activation%ROWTYPE;
    preparation public.serverpod_calendar_timezone_scope_preparation%ROWTYPE;
    checkpoint public.serverpod_calendar_timezone_source_checkpoint%ROWTYPE;
    scope_key text;
    current_calendar uuid;
    source record;
    required text[];
    shared_count bigint;
    page_count integer := 0;
BEGIN
    IF requested_upgrade IS NULL OR requested_scope IS NULL OR requested_scope <= 0
        OR requested_family IS NULL OR requested_family NOT IN ('task', 'availability')
        OR page_size IS NULL OR page_size NOT BETWEEN 1 AND 64
    THEN
        RAISE EXCEPTION 'Invalid timezone source inventory parameters';
    END IF;
    SELECT * INTO activation
    FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 FOR UPDATE;
    IF NOT FOUND OR activation.mode <> 'maintenance' OR activation.preparation_aborting
        OR activation.generation IS DISTINCT FROM admitted_generation
        OR activation."pendingUpgradeId" IS DISTINCT FROM requested_upgrade
    THEN
        RAISE EXCEPTION 'Timezone source inventory requires the matching closed activation gate';
    END IF;
    SELECT * INTO preparation
    FROM public.serverpod_calendar_timezone_scope_preparation
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope;
    IF NOT FOUND OR NOT preparation.event_scan_complete THEN
        RAISE EXCEPTION 'Timezone source inventory requires a completed event inventory';
    END IF;
    SELECT "scopeKey" INTO scope_key
    FROM public.serverpod_calendar_scope
    WHERE id = requested_scope AND revision = preparation.captured_revision FOR SHARE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Timezone source inventory scope revision changed';
    END IF;

    INSERT INTO public.serverpod_calendar_timezone_source_checkpoint (upgrade_id, scope_id, family)
    VALUES (requested_upgrade, requested_scope, requested_family)
    ON CONFLICT (upgrade_id, scope_id, family) DO NOTHING;
    SELECT * INTO checkpoint
    FROM public.serverpod_calendar_timezone_source_checkpoint
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope AND family = requested_family;
    IF checkpoint.inventory_complete THEN
        RETURN QUERY SELECT checkpoint.scanned, true;
        RETURN;
    END IF;

    IF checkpoint.calendar_complete THEN
        SELECT id INTO current_calendar FROM public.serverpod_calendar_identity
        WHERE "scopeKey" = scope_key AND "deletedAt" IS NULL
            AND (checkpoint.calendar_cursor IS NULL OR id > checkpoint.calendar_cursor)
        ORDER BY id LIMIT 1;
        IF NOT FOUND THEN
            UPDATE public.serverpod_calendar_timezone_source_checkpoint
            SET inventory_complete = true
            WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope AND family = requested_family;
            RETURN QUERY SELECT checkpoint.scanned, true;
            RETURN;
        END IF;
        checkpoint.source_cursor := NULL;
    ELSE
        SELECT id INTO current_calendar FROM public.serverpod_calendar_identity
        WHERE id = checkpoint.calendar_cursor AND "scopeKey" = scope_key AND "deletedAt" IS NULL;
        IF NOT FOUND THEN
            RAISE EXCEPTION 'Timezone source inventory calendar changed';
        END IF;
    END IF;
    SELECT coalesce(sum(calendar_scanned + event_scanned + source_scanned), 0)
    INTO shared_count
    FROM public.serverpod_calendar_timezone_scope_preparation
    WHERE upgrade_id = requested_upgrade;

    FOR source IN
        (SELECT task.id, task.revision, data."calendarId" AS data_calendar,
            data.content::jsonb #>> '{timing,kind}' AS timing_kind,
            data."importBaseline" IS NOT NULL OR data."sourceState" IS NOT NULL AS retained,
            data."cancelledFrom" IS NOT NULL
                OR coalesce(data.content::jsonb->'recurrence', 'null'::jsonb) <> 'null'::jsonb
                OR EXISTS (SELECT 1 FROM public.serverpod_calendar_task_occurrence WHERE "taskId" = task.id)
                OR EXISTS (SELECT 1 FROM public.serverpod_calendar_task_history WHERE "taskId" = task.id)
                AS dependent_state
        FROM public.serverpod_calendar_task AS task
        LEFT JOIN public.serverpod_calendar_task_data AS data ON data."taskId" = task.id
        WHERE requested_family = 'task' AND task."calendarId" = current_calendar
            AND task."deletedAt" IS NULL AND (checkpoint.source_cursor IS NULL OR task.id > checkpoint.source_cursor)
        ORDER BY task.id LIMIT page_size)
        UNION ALL
        (SELECT rule.id, rule.revision, data."calendarId",
            CASE WHEN jsonb_typeof(data.content::jsonb->'openings') = 'array'
                THEN 'availability' END,
            data."importBaseline" IS NOT NULL,
            coalesce(data."timingOverrides"::jsonb, '[]'::jsonb) <> '[]'::jsonb
        FROM public.serverpod_calendar_availability AS rule
        LEFT JOIN public.serverpod_calendar_availability_data AS data ON data."availabilityId" = rule.id
        WHERE requested_family = 'availability' AND rule."calendarId" = current_calendar
            AND rule."deletedAt" IS NULL AND (checkpoint.source_cursor IS NULL OR rule.id > checkpoint.source_cursor)
        ORDER BY rule.id LIMIT page_size)
        ORDER BY id
    LOOP
        IF shared_count >= 65536 THEN
            RAISE EXCEPTION 'Timezone source inventory exceeded the shared row limit';
        END IF;
        required := ARRAY[]::text[];
        IF source.data_calendar IS DISTINCT FROM current_calendar THEN
            required := ARRAY[CASE requested_family
                WHEN 'task' THEN 'missingTaskData' ELSE 'missingAvailabilityData' END];
        ELSE
            IF requested_family = 'task' THEN
                CASE source.timing_kind
                    WHEN 'date' THEN required := array_append(required, 'dateTaskTiming');
                    WHEN 'zoned' THEN required := array_append(required, 'zonedTaskTiming');
                    WHEN 'utc' THEN
                        IF source.dependent_state THEN
                            required := array_append(required, 'utcTaskHorizon');
                        END IF;
                    WHEN 'undated' THEN NULL;
                    ELSE required := array_append(required, 'invalidTaskTiming');
                END CASE;
                IF source.dependent_state THEN
                    required := array_append(required, 'taskRecurrenceOrHistory');
                END IF;
            ELSE
                required := ARRAY[CASE WHEN source.timing_kind = 'availability'
                    THEN 'availabilityGeometry' ELSE 'invalidAvailability' END];
                IF source.dependent_state THEN
                    required := array_append(required, 'openingOverrides');
                END IF;
            END IF;
            IF source.retained THEN
                required := array_append(required, 'retainedSource');
            END IF;
        END IF;
        IF cardinality(required) > 0 THEN
            INSERT INTO public.serverpod_calendar_timezone_source_work
                (upgrade_id, scope_id, family, source_id, source_revision, required_proofs)
            VALUES (requested_upgrade, requested_scope, requested_family, source.id, source.revision, required);
        END IF;
        checkpoint.source_cursor := source.id;
        page_count := page_count + 1;
        shared_count := shared_count + 1;
    END LOOP;

    UPDATE public.serverpod_calendar_timezone_scope_preparation
    SET source_scanned = source_scanned + page_count
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope;
    UPDATE public.serverpod_calendar_timezone_source_checkpoint
    SET calendar_cursor = current_calendar,
        source_cursor = checkpoint.source_cursor,
        scanned = checkpoint.scanned + page_count,
        calendar_complete = page_count < page_size
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope AND family = requested_family;
    RETURN QUERY SELECT checkpoint.scanned + page_count, false;
END;
$scan$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_capture_timezone_sources(
    uuid, bigint, bigint, text, integer
) FROM PUBLIC;

COMMIT;

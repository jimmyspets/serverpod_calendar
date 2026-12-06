-- Apply once as schema owner after timezone_preparation_abort_v1.sql.
BEGIN;

ALTER TABLE public.serverpod_calendar_timezone_scope_preparation
    ADD COLUMN event_calendar_cursor uuid,
    ADD COLUMN event_cursor uuid,
    ADD COLUMN event_calendar_complete boolean NOT NULL DEFAULT true,
    ADD COLUMN event_scan_complete boolean NOT NULL DEFAULT false;

CREATE TABLE public.serverpod_calendar_timezone_event_work (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    event_id uuid NOT NULL,
    event_revision bigint NOT NULL CHECK (event_revision BETWEEN 1 AND 9007199254740991),
    required_proofs text[] NOT NULL CHECK (
        cardinality(required_proofs) BETWEEN 1 AND 4 AND required_proofs <@ ARRAY[
            'missingEventData', 'invalidTiming', 'dateGeometry',
            'zonedGeometry', 'recurrenceOrOverrides', 'retainedSource'
        ]::text[]
    ),
    PRIMARY KEY (upgrade_id, scope_id, event_id),
    FOREIGN KEY (upgrade_id, scope_id)
        REFERENCES public.serverpod_calendar_timezone_scope_preparation (upgrade_id, scope_id)
);

REVOKE ALL ON public.serverpod_calendar_timezone_event_work FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_capture_timezone_events(
    requested_upgrade uuid,
    admitted_generation bigint,
    requested_scope bigint,
    page_size integer DEFAULT 64
) RETURNS TABLE (scanned bigint, scan_complete boolean)
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $scan$
DECLARE
    activation public.serverpod_calendar_timezone_activation%ROWTYPE;
    preparation public.serverpod_calendar_timezone_scope_preparation%ROWTYPE;
    scope_key text;
    current_calendar uuid;
    source record;
    required text[];
    shared_count bigint;
BEGIN
    IF requested_upgrade IS NULL OR requested_scope IS NULL OR requested_scope <= 0
        OR page_size IS NULL OR page_size NOT BETWEEN 1 AND 64
    THEN
        RAISE EXCEPTION 'Invalid timezone event inventory parameters';
    END IF;
    SELECT * INTO activation
    FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 FOR UPDATE;
    IF NOT FOUND OR activation.mode <> 'maintenance' OR activation.preparation_aborting
        OR activation.generation IS DISTINCT FROM admitted_generation
        OR activation."pendingUpgradeId" IS DISTINCT FROM requested_upgrade
    THEN
        RAISE EXCEPTION 'Timezone event inventory requires the matching closed activation gate';
    END IF;
    SELECT * INTO preparation
    FROM public.serverpod_calendar_timezone_scope_preparation
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope;
    IF NOT FOUND OR NOT preparation.calendar_scan_complete THEN
        RAISE EXCEPTION 'Timezone event inventory requires a completed calendar scan';
    END IF;
    SELECT "scopeKey" INTO scope_key
    FROM public.serverpod_calendar_scope
    WHERE id = requested_scope AND revision = preparation.captured_revision FOR SHARE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Timezone event inventory scope revision changed';
    END IF;
    IF preparation.event_scan_complete THEN
        RETURN QUERY SELECT preparation.event_scanned, true;
        RETURN;
    END IF;

    IF preparation.event_calendar_complete THEN
        SELECT id INTO current_calendar FROM public.serverpod_calendar_identity
        WHERE "scopeKey" = scope_key AND "deletedAt" IS NULL
            AND (preparation.event_calendar_cursor IS NULL OR id > preparation.event_calendar_cursor)
        ORDER BY id LIMIT 1;
        IF NOT FOUND THEN
            UPDATE public.serverpod_calendar_timezone_scope_preparation
            SET event_scan_complete = true
            WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope;
            RETURN QUERY SELECT preparation.event_scanned, true;
            RETURN;
        END IF;
        preparation.event_calendar_cursor := current_calendar;
        preparation.event_cursor := NULL;
    ELSE
        SELECT id INTO current_calendar FROM public.serverpod_calendar_identity
        WHERE id = preparation.event_calendar_cursor AND "scopeKey" = scope_key
            AND "deletedAt" IS NULL;
        IF NOT FOUND THEN
            RAISE EXCEPTION 'Timezone event inventory calendar changed';
        END IF;
    END IF;
    SELECT coalesce(sum(calendar_scanned + event_scanned + source_scanned), 0) INTO shared_count
    FROM public.serverpod_calendar_timezone_scope_preparation
    WHERE upgrade_id = requested_upgrade;

    FOR source IN
        SELECT event.id, event.revision, data."eventId" AS data_id, data."calendarId" AS data_calendar,
            data.content::jsonb AS content, data."importBaseline" IS NOT NULL AS retained,
            data."timingOverrides" IS NOT NULL OR (
                data."futureContentRules" IS NOT NULL
                AND data."futureContentRules"::jsonb IS DISTINCT FROM '[]'::jsonb
            ) AS overrides
        FROM public.serverpod_calendar_event AS event
        LEFT JOIN public.serverpod_calendar_event_data AS data ON data."eventId" = event.id
        WHERE event."calendarId" = current_calendar AND event."deletedAt" IS NULL
            AND (preparation.event_cursor IS NULL OR event.id > preparation.event_cursor)
        ORDER BY event.id LIMIT page_size
    LOOP
        IF shared_count >= 65536 THEN
            RAISE EXCEPTION 'Timezone event inventory exceeded the shared row limit';
        END IF;
        required := ARRAY[]::text[];
        IF source.data_id IS NULL OR source.data_calendar <> current_calendar THEN
            required := ARRAY['missingEventData'];
        ELSE
            CASE source.content #>> '{timing,kind}'
                WHEN 'date' THEN required := array_append(required, 'dateGeometry');
                WHEN 'zoned' THEN required := array_append(required, 'zonedGeometry');
                WHEN 'utc' THEN NULL;
                ELSE required := array_append(required, 'invalidTiming');
            END CASE;
            IF source.overrides OR coalesce(source.content->'recurrence', 'null'::jsonb) <> 'null'::jsonb
                OR coalesce(source.content->'periods', 'null'::jsonb) NOT IN ('null'::jsonb, '[]'::jsonb)
            THEN
                required := array_append(required, 'recurrenceOrOverrides');
            END IF;
            IF source.retained THEN
                required := array_append(required, 'retainedSource');
            END IF;
        END IF;
        IF cardinality(required) > 0 THEN
            INSERT INTO public.serverpod_calendar_timezone_event_work
                (upgrade_id, scope_id, event_id, event_revision, required_proofs)
            VALUES (requested_upgrade, requested_scope, source.id, source.revision, required);
        END IF;
        preparation.event_cursor := source.id;
        preparation.event_scanned := preparation.event_scanned + 1;
        shared_count := shared_count + 1;
    END LOOP;

    UPDATE public.serverpod_calendar_timezone_scope_preparation
    SET event_calendar_cursor = current_calendar,
        event_cursor = preparation.event_cursor,
        event_scanned = preparation.event_scanned,
        event_calendar_complete = NOT EXISTS (
            SELECT 1 FROM public.serverpod_calendar_event
            WHERE "calendarId" = current_calendar AND "deletedAt" IS NULL
                AND (preparation.event_cursor IS NULL OR id > preparation.event_cursor)
        )
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope;
    RETURN QUERY SELECT preparation.event_scanned, false;
END;
$scan$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_capture_timezone_events(
    uuid, bigint, bigint, integer
) FROM PUBLIC;

COMMIT;

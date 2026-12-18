-- Apply once as schema owner after timezone_task_inputs_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_task_timing (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    task_id uuid NOT NULL,
    task_revision bigint NOT NULL CHECK (task_revision BETWEEN 1 AND 9007199254740991),
    input_digest bytea NOT NULL CHECK (octet_length(input_digest) = 32),
    timing_kind text NOT NULL CHECK (timing_kind IN ('date', 'zoned')),
    outcome text NOT NULL CHECK (outcome IN ('unchanged', 'changed', 'blocked')),
    evidence jsonb NOT NULL,
    family text NOT NULL DEFAULT 'task' CHECK (family = 'task'),
    PRIMARY KEY (upgrade_id, scope_id, task_id),
    FOREIGN KEY (upgrade_id, scope_id, family, task_id)
        REFERENCES public.serverpod_calendar_timezone_source_work (upgrade_id, scope_id, family, source_id)
);

REVOKE ALL ON public.serverpod_calendar_timezone_task_timing FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_validate_timezone_milestones(
    projection jsonb, timing_kind text, timing jsonb
) RETURNS boolean
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $milestones$
DECLARE
    status_text text := projection->>'status';
    start_text text := projection->>'start';
    due_text text := projection->>'due';
    value text;
    instant timestamptz;
BEGIN
    IF timing_kind = 'zoned' AND status_text IN ('missing', 'unknown', 'invalidBounds') THEN
        RETURN projection = jsonb_build_object('status', status_text);
    END IF;
    IF status_text IS DISTINCT FROM (CASE timing_kind WHEN 'date' THEN 'civil' ELSE 'projected' END)
        OR projection IS DISTINCT FROM jsonb_strip_nulls(jsonb_build_object(
            'status', status_text, 'start', start_text, 'due', due_text
        ))
        OR (start_text IS NULL AND due_text IS NULL)
        OR (start_text IS NOT NULL) <> (timing->>'start' IS NOT NULL)
        OR (due_text IS NOT NULL) <> (timing->>'due' IS NOT NULL OR timing->>'duration' IS NOT NULL)
        OR (start_text IS NOT NULL AND due_text IS NOT NULL AND start_text COLLATE "C" >= due_text COLLATE "C")
    THEN
        RETURN false;
    END IF;
    FOREACH value IN ARRAY ARRAY[start_text, due_text] LOOP
        IF value IS NULL THEN
            CONTINUE;
        END IF;
        IF timing_kind = 'date' THEN
            IF value !~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}$'
                OR value::date NOT BETWEEN DATE '1970-01-01' AND DATE '2099-12-31'
                OR to_char(value::date, 'YYYY-MM-DD') <> value
            THEN
                RETURN false;
            END IF;
        ELSE
            IF value !~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}[.]000Z$' THEN
                RETURN false;
            END IF;
            instant := value::timestamptz;
            IF instant < '1969-12-30T00:00:00Z'::timestamptz
                OR instant >= '2100-01-03T00:00:00Z'::timestamptz
                OR to_char(instant AT TIME ZONE 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS".000Z"') <> value
            THEN
                RETURN false;
            END IF;
        END IF;
    END LOOP;
    RETURN true;
EXCEPTION WHEN datetime_field_overflow OR invalid_datetime_format THEN
    RETURN false;
END;
$milestones$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_validate_timezone_milestones(jsonb, text, jsonb) FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_record_timezone_task_results(
    requested_upgrade uuid,
    admitted_generation bigint,
    requested_scope bigint,
    proof_kind text,
    after_task uuid,
    page_size integer,
    report jsonb
) RETURNS integer
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $record$
DECLARE
    inputs jsonb;
    entries jsonb;
    source jsonb;
    timing jsonb;
    entry jsonb;
    milestones jsonb;
    old_projection jsonb;
    new_projection jsonb;
    result text;
    result_evidence jsonb;
    digest bytea;
    inserted integer;
    total_inserted integer := 0;
    invalid_timing_reason text;
BEGIN
    IF report IS NULL OR octet_length(report::text) > 262144
        OR jsonb_typeof(report->'entries') IS DISTINCT FROM 'array'
    THEN
        RAISE EXCEPTION 'Invalid timezone task proof report';
    END IF;
    entries := report->'entries';
    IF jsonb_array_length(entries) > 64 THEN
        RAISE EXCEPTION 'Invalid timezone task proof report size';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    inputs := public.serverpod_calendar_read_timezone_task_inputs(
        requested_upgrade, admitted_generation, requested_scope, proof_kind, after_task, page_size
    );
    invalid_timing_reason := CASE proof_kind
        WHEN 'date' THEN 'invalidDateTiming' ELSE 'invalidZonedTiming' END;
    IF (report - 'entries') IS DISTINCT FROM (inputs - 'items')
        OR jsonb_array_length(entries) <> jsonb_array_length(inputs->'items')
    THEN
        RAISE EXCEPTION 'Timezone task proof report does not match the current page';
    END IF;

    FOR item_index IN 0..jsonb_array_length(entries) - 1 LOOP
        source := inputs->'items'->item_index;
        entry := entries->item_index;
        IF entry->'taskId' IS DISTINCT FROM source->'taskId'
            OR entry->'taskRevision' IS DISTINCT FROM source->'taskRevision'
            OR entry->'inputDigest' IS DISTINCT FROM source->'inputDigest'
        THEN
            RAISE EXCEPTION 'Timezone task proof input changed';
        END IF;
        timing := (source->>'timingJson')::jsonb;
        milestones := entry->'milestones';
        IF milestones IS NULL THEN
            IF (entry - 'taskId' - 'taskRevision' - 'inputDigest')
                IS DISTINCT FROM jsonb_build_object('outcome', 'blocked', 'reason', invalid_timing_reason)
            THEN
                RAISE EXCEPTION 'Invalid timezone task proof blocker';
            END IF;
            result := 'blocked';
            result_evidence := jsonb_build_object('reason', invalid_timing_reason);
        ELSE
            old_projection := milestones->'current';
            new_projection := milestones->'candidate';
            IF (entry - 'taskId' - 'taskRevision' - 'inputDigest')
                    IS DISTINCT FROM jsonb_build_object('milestones', milestones)
                OR public.serverpod_calendar_validate_timezone_milestones(old_projection, proof_kind, timing) IS NOT TRUE
                OR public.serverpod_calendar_validate_timezone_milestones(new_projection, proof_kind, timing) IS NOT TRUE
            THEN
                RAISE EXCEPTION 'Invalid timezone task proof milestones';
            END IF;
            result := CASE
                WHEN old_projection->>'status' IN ('missing', 'unknown', 'invalidBounds')
                    OR new_projection->>'status' IN ('missing', 'unknown', 'invalidBounds') THEN 'blocked'
                WHEN old_projection = new_projection THEN 'unchanged'
                ELSE 'changed'
            END;
            IF (proof_kind = 'date' AND result <> 'unchanged')
                OR milestones IS DISTINCT FROM jsonb_build_object(
                'outcome', result, 'current', old_projection, 'candidate', new_projection
            ) THEN
                RAISE EXCEPTION 'Inconsistent timezone task proof outcome';
            END IF;
            result_evidence := milestones - 'outcome';
        END IF;
        digest := decode(source->>'inputDigest', 'hex');
        INSERT INTO public.serverpod_calendar_timezone_task_timing AS stored
            (upgrade_id, scope_id, task_id, task_revision, input_digest, timing_kind, outcome, evidence)
        VALUES (requested_upgrade, requested_scope, (source->>'taskId')::uuid,
                (source->>'taskRevision')::bigint, digest, proof_kind, result, result_evidence)
        ON CONFLICT (upgrade_id, scope_id, task_id) DO NOTHING;
        GET DIAGNOSTICS inserted = ROW_COUNT;
        IF inserted = 0 AND NOT EXISTS (
            SELECT 1 FROM public.serverpod_calendar_timezone_task_timing AS stored
            WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
                AND stored.task_id = (source->>'taskId')::uuid
                AND stored.task_revision = (source->>'taskRevision')::bigint
                AND stored.input_digest = digest AND stored.timing_kind = proof_kind AND stored.outcome = result
                AND stored.evidence = result_evidence
        ) THEN
            RAISE EXCEPTION 'Timezone task proof conflicts with its recorded result';
        END IF;
        total_inserted := total_inserted + inserted;
    END LOOP;
    RETURN total_inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_task_results(
    uuid, bigint, bigint, text, uuid, integer, jsonb
) FROM PUBLIC;

COMMIT;

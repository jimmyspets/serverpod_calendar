-- Apply once as schema owner after timezone_event_date_inputs_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_date_proof (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    event_id uuid NOT NULL,
    event_revision bigint NOT NULL CHECK (event_revision BETWEEN 1 AND 9007199254740991),
    input_digest bytea NOT NULL CHECK (octet_length(input_digest) = 32),
    outcome text NOT NULL CHECK (outcome IN ('unchanged', 'changed', 'blocked')),
    evidence jsonb NOT NULL,
    PRIMARY KEY (upgrade_id, scope_id, event_id),
    FOREIGN KEY (upgrade_id, scope_id, event_id)
        REFERENCES public.serverpod_calendar_timezone_event_work (upgrade_id, scope_id, event_id)
);

REVOKE ALL ON public.serverpod_calendar_timezone_date_proof FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_validate_timezone_date_window(projection jsonb)
RETURNS boolean
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $window$
DECLARE
    status_text text := projection->>'status';
    start_text text := projection->>'start';
    end_text text := projection->>'endExclusive';
    start_time timestamptz;
    end_time timestamptz;
BEGIN
    IF status_text IN ('empty', 'missing', 'unknown') THEN
        RETURN projection = jsonb_build_object('status', status_text);
    END IF;
    IF status_text IS DISTINCT FROM 'projected'
        OR projection IS DISTINCT FROM jsonb_build_object(
            'status', status_text, 'start', start_text, 'endExclusive', end_text)
        OR start_text IS NULL OR end_text IS NULL
        OR start_text !~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}[.]000Z$'
        OR end_text !~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}[.]000Z$'
    THEN
        RETURN false;
    END IF;
    start_time := start_text::timestamptz;
    end_time := end_text::timestamptz;
    RETURN start_time >= '1969-12-30T00:00:00Z'::timestamptz
        AND start_time < end_time AND end_time < '2100-01-03T00:00:00Z'::timestamptz
        AND to_char(start_time AT TIME ZONE 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS".000Z"') = start_text
        AND to_char(end_time AT TIME ZONE 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS".000Z"') = end_text;
EXCEPTION WHEN datetime_field_overflow OR invalid_datetime_format THEN
    RETURN false;
END;
$window$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_validate_timezone_date_window(jsonb) FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_record_timezone_date_results(
    requested_upgrade uuid,
    admitted_generation bigint,
    requested_scope bigint,
    after_event uuid,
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
    entry jsonb;
    geometry jsonb;
    old_window jsonb;
    new_window jsonb;
    result text;
    result_evidence jsonb;
    digest bytea;
    inserted integer;
    total_inserted integer := 0;
BEGIN
    IF report IS NULL OR octet_length(report::text) > 262144
        OR jsonb_typeof(report->'entries') IS DISTINCT FROM 'array'
    THEN
        RAISE EXCEPTION 'Invalid timezone DATE proof report';
    END IF;
    entries := report->'entries';
    IF jsonb_array_length(entries) > 64 THEN
        RAISE EXCEPTION 'Invalid timezone DATE proof report size';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    inputs := public.serverpod_calendar_read_timezone_date_inputs(
        requested_upgrade, admitted_generation, requested_scope, after_event, page_size
    );
    IF (report - 'entries') IS DISTINCT FROM (inputs - 'items')
        OR jsonb_array_length(entries) <> jsonb_array_length(inputs->'items')
    THEN
        RAISE EXCEPTION 'Timezone DATE proof report does not match the current page';
    END IF;

    FOR item_index IN 0..jsonb_array_length(entries) - 1 LOOP
        source := inputs->'items'->item_index;
        entry := entries->item_index;
        IF entry->'eventId' IS DISTINCT FROM source->'eventId'
            OR entry->'eventRevision' IS DISTINCT FROM source->'eventRevision'
            OR entry->'inputDigest' IS DISTINCT FROM source->'inputDigest'
        THEN
            RAISE EXCEPTION 'Timezone DATE proof event input changed';
        END IF;
        geometry := entry->'geometry';
        IF geometry IS NULL THEN
            IF (entry - 'eventId' - 'eventRevision' - 'inputDigest')
                IS DISTINCT FROM '{"outcome":"blocked","reason":"invalidDateTiming"}'::jsonb
            THEN
                RAISE EXCEPTION 'Invalid timezone DATE proof blocker';
            END IF;
            result := 'blocked';
            result_evidence := jsonb_build_object('reason', 'invalidDateTiming');
        ELSE
            old_window := geometry->'current';
            new_window := geometry->'candidate';
            IF (entry - 'eventId' - 'eventRevision' - 'inputDigest')
                    IS DISTINCT FROM jsonb_build_object('geometry', geometry)
                OR public.serverpod_calendar_validate_timezone_date_window(old_window) IS NOT TRUE
                OR public.serverpod_calendar_validate_timezone_date_window(new_window) IS NOT TRUE
            THEN
                RAISE EXCEPTION 'Invalid timezone DATE proof geometry';
            END IF;
            result := CASE
                WHEN old_window->>'status' IN ('missing', 'unknown')
                    OR new_window->>'status' IN ('missing', 'unknown') THEN 'blocked'
                WHEN old_window = new_window THEN 'unchanged'
                ELSE 'changed'
            END;
            IF geometry IS DISTINCT FROM jsonb_build_object(
                'outcome', result, 'current', old_window, 'candidate', new_window
            ) THEN
                RAISE EXCEPTION 'Inconsistent timezone DATE proof outcome';
            END IF;
            result_evidence := geometry - 'outcome';
        END IF;
        digest := decode(source->>'inputDigest', 'hex');
        INSERT INTO public.serverpod_calendar_timezone_date_proof AS stored
            (upgrade_id, scope_id, event_id, event_revision, input_digest, outcome, evidence)
        VALUES (requested_upgrade, requested_scope, (source->>'eventId')::uuid,
                (source->>'eventRevision')::bigint, digest, result, result_evidence)
        ON CONFLICT (upgrade_id, scope_id, event_id) DO NOTHING;
        GET DIAGNOSTICS inserted = ROW_COUNT;
        IF inserted = 0 AND NOT EXISTS (
            SELECT 1 FROM public.serverpod_calendar_timezone_date_proof AS stored
            WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
                AND stored.event_id = (source->>'eventId')::uuid
                AND stored.event_revision = (source->>'eventRevision')::bigint
                AND stored.input_digest = digest AND stored.outcome = result
                AND stored.evidence = result_evidence
        ) THEN
            RAISE EXCEPTION 'Timezone DATE proof conflicts with its recorded result';
        END IF;
        total_inserted := total_inserted + inserted;
    END LOOP;
    RETURN total_inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_date_results(
    uuid, bigint, bigint, uuid, integer, jsonb
) FROM PUBLIC;

COMMIT;

-- Apply once as schema owner after timezone_event_originals_v1.sql
-- and timezone_event_original_results_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_recurring_event_spans (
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

REVOKE ALL ON public.serverpod_calendar_timezone_recurring_event_spans FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_validate_timezone_recurring_spans(
    projection jsonb, originals text[]
) RETURNS boolean
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $check$
DECLARE
    state text := projection->>'status';
    row_value jsonb;
    geometry jsonb;
    original text;
    index_value integer := 0;
BEGIN
    IF state IN ('missing', 'unknown', 'workLimit', 'invalidRecurrence', 'originalMissing', 'invalidBounds') THEN
        RETURN projection = jsonb_build_object('status', state);
    END IF;
    IF state IS DISTINCT FROM 'projected'
        OR jsonb_typeof(projection->'originals') IS DISTINCT FROM 'array'
        OR projection IS DISTINCT FROM jsonb_build_object('status', state, 'originals', projection->'originals')
    THEN
        RETURN false;
    END IF;
    IF jsonb_array_length(projection->'originals') <> cardinality(originals) THEN
        RETURN false;
    END IF;
    FOREACH original IN ARRAY originals LOOP
        row_value := projection->'originals'->index_value;
        IF row_value->>'original' IS DISTINCT FROM original THEN
            RETURN false;
        END IF;
        geometry := (row_value - 'original') || jsonb_build_object(
            'status', CASE WHEN row_value ? 'endExclusive' THEN 'projected' ELSE 'point' END
        );
        IF row_value ? 'status'
            OR public.serverpod_calendar_validate_timezone_geometry(geometry, 'zoned') IS NOT TRUE
        THEN
            RETURN false;
        END IF;
        index_value := index_value + 1;
    END LOOP;
    RETURN true;
END;
$check$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_validate_timezone_recurring_spans(jsonb, text[]) FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_record_timezone_recurring_event_spans(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    after_event uuid, report jsonb
) RETURNS integer
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $record$
DECLARE
    inputs jsonb;
    source jsonb;
    entry jsonb;
    series jsonb;
    proof jsonb;
    geometry jsonb;
    originals text[];
    before_projection jsonb;
    after_projection jsonb;
    result text;
    digest bytea;
    target_event uuid;
    target_revision bigint;
    inserted integer;
BEGIN
    IF report IS NULL OR octet_length(report::text) > 262144
        OR jsonb_typeof(report->'entries') IS DISTINCT FROM 'array'
    THEN
        RAISE EXCEPTION 'Invalid recurring event span report';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    inputs := public.serverpod_calendar_read_timezone_event_originals(
        requested_upgrade, admitted_generation, requested_scope, after_event, true
    );
    IF (report - 'entries') IS DISTINCT FROM (inputs - 'items')
        OR jsonb_array_length(report->'entries') <> jsonb_array_length(inputs->'items')
    THEN
        RAISE EXCEPTION 'Recurring event span report does not match the current page';
    END IF;
    IF jsonb_array_length(inputs->'items') = 0 THEN
        RETURN 0;
    END IF;

    source := inputs->'items'->0;
    entry := report->'entries'->0;
    IF entry->'eventId' IS DISTINCT FROM source->'eventId'
        OR entry->'eventRevision' IS DISTINCT FROM source->'eventRevision'
        OR entry->'inputDigest' IS DISTINCT FROM source->'inputDigest'
    THEN
        RAISE EXCEPTION 'Recurring event span input changed';
    END IF;
    series := (source->>'recurrenceJson')::jsonb;
    proof := entry - 'eventId' - 'eventRevision' - 'inputDigest';
    IF proof ? 'reason' THEN
        IF proof->>'reason' IS NULL
            OR proof->>'reason' NOT IN ('invalidRecurringEventInput', 'noRetainedOriginals', 'recurringEventInputLimit',
                'invalidRecurringEventGeometry')
            OR (proof->>'reason' = 'noRetainedOriginals' AND jsonb_array_length(series->'originals') <> 0)
            OR proof IS DISTINCT FROM jsonb_build_object('outcome', 'blocked', 'reason', proof->>'reason')
        THEN
            RAISE EXCEPTION 'Invalid recurring event span blocker';
        END IF;
        result := 'blocked';
    ELSE
        originals := public.serverpod_calendar_timezone_event_original_keys(series);
        geometry := proof->'effectiveGeometry';
        before_projection := geometry->'current';
        after_projection := geometry->'candidate';
        IF coalesce(cardinality(originals), 0) NOT BETWEEN 1 AND 128
            OR array_position(originals, NULL) IS NOT NULL
            OR public.serverpod_calendar_validate_timezone_recurring_spans(before_projection, originals) IS NOT TRUE
            OR public.serverpod_calendar_validate_timezone_recurring_spans(after_projection, originals) IS NOT TRUE
        THEN
            RAISE EXCEPTION 'Invalid recurring event span proof';
        END IF;
        result := CASE
            WHEN before_projection->>'status' <> 'projected' OR after_projection->>'status' <> 'projected'
                THEN 'blocked'
            WHEN before_projection = after_projection THEN 'unchanged'
            ELSE 'changed'
        END;
        IF geometry IS DISTINCT FROM jsonb_build_object(
                'outcome', result, 'current', before_projection, 'candidate', after_projection)
            OR proof IS DISTINCT FROM jsonb_build_object('outcome', result, 'effectiveGeometry', geometry)
        THEN
            RAISE EXCEPTION 'Inconsistent recurring event span outcome';
        END IF;
    END IF;

    target_event := (source->>'eventId')::uuid;
    target_revision := (source->>'eventRevision')::bigint;
    digest := decode(source->>'inputDigest', 'hex');
    INSERT INTO public.serverpod_calendar_timezone_recurring_event_spans
        (upgrade_id, scope_id, event_id, event_revision, input_digest, outcome, evidence)
    VALUES (requested_upgrade, requested_scope, target_event, target_revision, digest, result, proof - 'outcome')
    ON CONFLICT (upgrade_id, scope_id, event_id) DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_recurring_event_spans AS stored
        WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
            AND stored.event_id = target_event AND stored.event_revision = target_revision
            AND stored.input_digest = digest AND stored.outcome = result AND stored.evidence = proof - 'outcome'
    ) THEN
        RAISE EXCEPTION 'Recurring event span conflicts with its recorded result';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_recurring_event_spans(
    uuid, bigint, bigint, uuid, jsonb
) FROM PUBLIC;

COMMIT;

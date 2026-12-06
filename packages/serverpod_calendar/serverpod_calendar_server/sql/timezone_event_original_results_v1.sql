-- Apply once as schema owner after timezone_event_originals_v1.sql
-- and timezone_event_date_results_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_event_membership (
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

REVOKE ALL ON public.serverpod_calendar_timezone_event_membership FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_validate_timezone_event_membership(
    projection jsonb, originals text[]
) RETURNS boolean
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $check$
DECLARE
    state text := projection->>'status';
    row_value jsonb;
    original text;
    index_value integer := 0;
BEGIN
    IF state IN ('missing', 'unknown', 'workLimit', 'invalidRecurrence') THEN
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
        IF row_value->'member' = 'true'::jsonb THEN
            IF row_value IS DISTINCT FROM jsonb_build_object(
                    'original', original, 'member', true, 'instant', row_value->'instant')
                OR public.serverpod_calendar_validate_timezone_geometry(
                    jsonb_build_object('status', 'point', 'start', row_value->'instant'), 'zoned'
                ) IS NOT TRUE
            THEN
                RETURN false;
            END IF;
        ELSIF row_value IS DISTINCT FROM jsonb_build_object('original', original, 'member', false) THEN
            RETURN false;
        END IF;
        index_value := index_value + 1;
    END LOOP;
    RETURN true;
END;
$check$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_validate_timezone_event_membership(jsonb, text[]) FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_timezone_event_original_keys(series jsonb)
RETURNS text[]
LANGUAGE sql
SET search_path = pg_catalog
AS $keys$
    -- The offline tool deduplicates civil identities in first-seen order.
    WITH original_fields AS (
        SELECT anchor, anchor->'start' AS civil, position
        FROM jsonb_array_elements(series->'originals') WITH ORDINALITY AS anchors(anchor, position)
    ), original_keys AS (
        SELECT CASE WHEN anchor->>'kind' = 'zoned'
                AND anchor->>'zoneId' = series #>> '{master,zoneId}'
                AND anchor->>'end' IS NULL AND anchor->>'duration' IS NULL
                AND coalesce(civil->>'microsecond', '0') = '0'
            THEN lpad(civil->>'year', 4, '0') || '-' || lpad(civil->>'month', 2, '0')
            || '-' || lpad(civil->>'day', 2, '0') || 'T'
            || lpad(coalesce(civil->>'hour', '0'), 2, '0') || ':'
            || lpad(coalesce(civil->>'minute', '0'), 2, '0') || ':'
            || lpad(coalesce(civil->>'second', '0'), 2, '0') END AS identity,
            position
        FROM original_fields
    ), first_occurrence AS (
        SELECT identity, min(position) AS position FROM original_keys GROUP BY identity
    )
    SELECT array_agg(identity ORDER BY position) FROM first_occurrence;
$keys$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_timezone_event_original_keys(jsonb) FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_record_timezone_event_original_results(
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
    membership jsonb;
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
        RAISE EXCEPTION 'Invalid recurring event membership report';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    inputs := public.serverpod_calendar_read_timezone_event_originals(
        requested_upgrade, admitted_generation, requested_scope, after_event
    );
    IF (report - 'entries') IS DISTINCT FROM (inputs - 'items')
        OR jsonb_array_length(report->'entries') <> jsonb_array_length(inputs->'items')
    THEN
        RAISE EXCEPTION 'Recurring event membership report does not match the current page';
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
        RAISE EXCEPTION 'Recurring event membership input changed';
    END IF;
    series := (source->>'recurrenceJson')::jsonb;
    proof := entry - 'eventId' - 'eventRevision' - 'inputDigest';
    IF proof ? 'reason' THEN
        IF proof->>'reason' IS NULL
            OR proof->>'reason' NOT IN ('invalidRecurringEventInput', 'noRetainedOriginals', 'recurringEventInputLimit')
            OR (proof->>'reason' = 'noRetainedOriginals' AND jsonb_array_length(series->'originals') <> 0)
            OR proof IS DISTINCT FROM jsonb_build_object('outcome', 'blocked', 'reason', proof->>'reason')
        THEN
            RAISE EXCEPTION 'Invalid recurring event membership blocker';
        END IF;
        result := 'blocked';
    ELSE
        originals := public.serverpod_calendar_timezone_event_original_keys(series);
        membership := proof->'membership';
        before_projection := membership->'current';
        after_projection := membership->'candidate';
        IF coalesce(cardinality(originals), 0) NOT BETWEEN 1 AND 128
            OR array_position(originals, NULL) IS NOT NULL
            OR membership->>'zone' IS NULL
            OR membership->>'zone' IS DISTINCT FROM series #>> '{master,zoneId}'
            OR membership IS DISTINCT FROM jsonb_build_object(
                'zone', membership->'zone', 'current', before_projection, 'candidate', after_projection)
            OR public.serverpod_calendar_validate_timezone_event_membership(before_projection, originals) IS NOT TRUE
            OR public.serverpod_calendar_validate_timezone_event_membership(after_projection, originals) IS NOT TRUE
        THEN
            RAISE EXCEPTION 'Invalid recurring event membership proof';
        END IF;
        result := CASE
            WHEN before_projection->>'status' <> 'projected' OR after_projection->>'status' <> 'projected'
                OR before_projection->'originals' @> '[{"member":false}]'::jsonb
                OR after_projection->'originals' @> '[{"member":false}]'::jsonb THEN 'blocked'
            WHEN before_projection = after_projection THEN 'unchanged'
            ELSE 'changed'
        END;
        IF proof IS DISTINCT FROM jsonb_build_object('outcome', result, 'membership', membership) THEN
            RAISE EXCEPTION 'Inconsistent recurring event membership outcome';
        END IF;
    END IF;

    target_event := (source->>'eventId')::uuid;
    target_revision := (source->>'eventRevision')::bigint;
    digest := decode(source->>'inputDigest', 'hex');
    INSERT INTO public.serverpod_calendar_timezone_event_membership
        (upgrade_id, scope_id, event_id, event_revision, input_digest, outcome, evidence)
    VALUES (requested_upgrade, requested_scope, target_event, target_revision, digest, result, proof - 'outcome')
    ON CONFLICT (upgrade_id, scope_id, event_id) DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_event_membership AS stored
        WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
            AND stored.event_id = target_event AND stored.event_revision = target_revision
            AND stored.input_digest = digest AND stored.outcome = result AND stored.evidence = proof - 'outcome'
    ) THEN
        RAISE EXCEPTION 'Recurring event membership conflicts with its recorded result';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_event_original_results(
    uuid, bigint, bigint, uuid, jsonb
) FROM PUBLIC;

COMMIT;

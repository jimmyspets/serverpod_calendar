-- Apply once as schema owner after timezone_availability_inputs_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_availability_geometry (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    rule_id uuid NOT NULL,
    rule_revision bigint NOT NULL CHECK (rule_revision BETWEEN 1 AND 9007199254740991),
    input_digest bytea NOT NULL CHECK (octet_length(input_digest) = 32),
    family text NOT NULL DEFAULT 'availability' CHECK (family = 'availability'),
    outcome text NOT NULL CHECK (outcome IN ('unchanged', 'changed', 'blocked')),
    evidence jsonb NOT NULL,
    PRIMARY KEY (upgrade_id, scope_id, rule_id),
    FOREIGN KEY (upgrade_id, scope_id, family, rule_id)
        REFERENCES public.serverpod_calendar_timezone_source_work (upgrade_id, scope_id, family, source_id)
);

REVOKE ALL ON public.serverpod_calendar_timezone_availability_geometry FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_timezone_availability_span_outcome(
    span jsonb, has_start boolean, has_end boolean
) RETURNS text
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $span$
DECLARE
    projection jsonb;
    status_text text;
    start_text text;
    end_text text;
    value text;
    instant timestamptz;
    blocked boolean := false;
    outcome text;
BEGIN
    FOREACH projection IN ARRAY ARRAY[span->'current', span->'candidate'] LOOP
        status_text := projection->>'status';
        IF status_text IN ('missing', 'unknown', 'invalidBounds')
            AND projection = jsonb_build_object('status', status_text)
        THEN
            blocked := true;
            CONTINUE;
        END IF;
        start_text := projection->>'start';
        end_text := projection->>'endExclusive';
        IF status_text IS DISTINCT FROM 'projected'
            OR (start_text IS NOT NULL) IS DISTINCT FROM has_start
            OR (end_text IS NOT NULL) IS DISTINCT FROM has_end
            OR projection IS DISTINCT FROM jsonb_strip_nulls(jsonb_build_object(
                'status', status_text, 'start', start_text, 'endExclusive', end_text
            ))
            OR (has_start AND has_end AND start_text COLLATE "C" >= end_text COLLATE "C")
        THEN
            RETURN NULL;
        END IF;
        FOREACH value IN ARRAY ARRAY[start_text, end_text] LOOP
            IF value IS NULL THEN
                CONTINUE;
            END IF;
            IF value !~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}[.]000Z$' THEN
                RETURN NULL;
            END IF;
            instant := value::timestamptz;
            IF instant < '1969-12-30T00:00:00Z'::timestamptz
                OR instant >= '2100-01-03T00:00:00Z'::timestamptz
                OR to_char(instant AT TIME ZONE 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS".000Z"') <> value
            THEN
                RETURN NULL;
            END IF;
        END LOOP;
    END LOOP;
    outcome := CASE WHEN blocked THEN 'blocked'
        WHEN span->'current' = span->'candidate' THEN 'unchanged'
        ELSE 'changed' END;
    IF span IS DISTINCT FROM jsonb_build_object(
        'current', span->'current', 'candidate', span->'candidate', 'outcome', outcome
    ) THEN
        RETURN NULL;
    END IF;
    RETURN outcome;
EXCEPTION WHEN datetime_field_overflow OR invalid_datetime_format THEN
    RETURN NULL;
END;
$span$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_timezone_availability_span_outcome(
    jsonb, boolean, boolean
) FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_record_timezone_availability_results(
    requested_upgrade uuid,
    admitted_generation bigint,
    requested_scope bigint,
    after_rule uuid,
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
    openings jsonb;
    opening jsonb;
    opening_result jsonb;
    proof jsonb;
    required_blocker text;
    result text;
    span_result text;
    digest bytea;
    target_rule uuid;
    target_revision bigint;
    inserted integer;
BEGIN
    IF report IS NULL OR octet_length(report::text) > 262144
        OR jsonb_typeof(report->'entries') IS DISTINCT FROM 'array'
    THEN
        RAISE EXCEPTION 'Invalid timezone availability proof report';
    END IF;
    entries := report->'entries';
    IF jsonb_array_length(entries) > 1 THEN
        RAISE EXCEPTION 'Invalid timezone availability proof report size';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    inputs := public.serverpod_calendar_read_timezone_availability_inputs(
        requested_upgrade, admitted_generation, requested_scope, after_rule
    );
    IF (report - 'entries') IS DISTINCT FROM (inputs - 'items')
        OR jsonb_array_length(entries) <> jsonb_array_length(inputs->'items')
    THEN
        RAISE EXCEPTION 'Timezone availability proof report does not match the current page';
    END IF;
    IF jsonb_array_length(entries) = 0 THEN
        RETURN 0;
    END IF;

    source := inputs->'items'->0;
    entry := entries->0;
    IF entry->'ruleId' IS DISTINCT FROM source->'ruleId'
        OR entry->'ruleRevision' IS DISTINCT FROM source->'ruleRevision'
        OR entry->'inputDigest' IS DISTINCT FROM source->'inputDigest'
    THEN
        RAISE EXCEPTION 'Timezone availability proof input changed';
    END IF;
    geometry := (source->>'geometryJson')::jsonb;
    openings := geometry->'openings';
    proof := entry - 'ruleId' - 'ruleRevision' - 'inputDigest';
    required_blocker := CASE WHEN geometry->'hasOverrides' = 'true'::jsonb THEN 'openingOverrides'
        WHEN EXISTS (
            SELECT FROM jsonb_array_elements(openings) AS stored_opening(value)
            WHERE value->'hasRecurrence' = 'true'::jsonb
        ) THEN 'openingRecurrence' END;
    IF proof ? 'reason' THEN
        IF proof IS DISTINCT FROM jsonb_build_object(
            'outcome', 'blocked', 'reason', coalesce(required_blocker, 'invalidAvailabilityGeometry')
        ) THEN
            RAISE EXCEPTION 'Invalid timezone availability proof blocker';
        END IF;
        result := 'blocked';
    ELSE
        IF required_blocker IS NOT NULL
            OR jsonb_typeof(proof->'openings') IS DISTINCT FROM 'array'
        THEN
            RAISE EXCEPTION 'Invalid timezone availability proof geometry';
        END IF;
        IF jsonb_array_length(proof->'openings') <> jsonb_array_length(openings) THEN
            RAISE EXCEPTION 'Incomplete timezone availability opening proof';
        END IF;
        result := public.serverpod_calendar_timezone_availability_span_outcome(
            proof->'envelope',
            geometry->>'validFrom' IS NOT NULL,
            geometry->>'validUntil' IS NOT NULL OR geometry->>'validDuration' IS NOT NULL
        );
        IF result IS NULL THEN
            RAISE EXCEPTION 'Invalid timezone availability envelope proof';
        END IF;
        FOR item_index IN 0..jsonb_array_length(openings) - 1 LOOP
            opening := openings->item_index;
            opening_result := proof->'openings'->item_index;
            span_result := public.serverpod_calendar_timezone_availability_span_outcome(
                opening_result->'geometry', true, true
            );
            IF span_result IS NULL OR (opening->>'uid') IS NULL
                OR opening_result IS DISTINCT FROM jsonb_build_object(
                    'uid', opening->'uid', 'geometry', opening_result->'geometry'
                )
            THEN
                RAISE EXCEPTION 'Invalid timezone availability opening proof';
            END IF;
            IF span_result = 'blocked' OR (span_result = 'changed' AND result = 'unchanged') THEN
                result := span_result;
            END IF;
        END LOOP;
        IF proof IS DISTINCT FROM jsonb_build_object(
            'outcome', result, 'envelope', proof->'envelope', 'openings', proof->'openings'
        ) THEN
            RAISE EXCEPTION 'Inconsistent timezone availability proof outcome';
        END IF;
    END IF;

    target_rule := (source->>'ruleId')::uuid;
    target_revision := (source->>'ruleRevision')::bigint;
    digest := decode(source->>'inputDigest', 'hex');
    INSERT INTO public.serverpod_calendar_timezone_availability_geometry
        (upgrade_id, scope_id, rule_id, rule_revision, input_digest, outcome, evidence)
    VALUES (requested_upgrade, requested_scope, target_rule, target_revision, digest, result, proof - 'outcome')
    ON CONFLICT (upgrade_id, scope_id, rule_id) DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_availability_geometry AS stored
        WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
            AND stored.rule_id = target_rule AND stored.rule_revision = target_revision
            AND stored.input_digest = digest AND stored.outcome = result AND stored.evidence = proof - 'outcome'
    ) THEN
        RAISE EXCEPTION 'Timezone availability proof conflicts with its recorded result';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_availability_results(
    uuid, bigint, bigint, uuid, jsonb
) FROM PUBLIC;

COMMIT;

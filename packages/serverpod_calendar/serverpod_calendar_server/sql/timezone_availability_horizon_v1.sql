-- Apply once as schema owner after timezone_availability_results_v1.sql
-- and timezone_recurring_event_horizon_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_availability_horizon (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    rule_id uuid NOT NULL,
    rule_revision bigint NOT NULL CHECK (rule_revision BETWEEN 1 AND 9007199254740991),
    input_digest bytea NOT NULL CHECK (octet_length(input_digest) = 32),
    outcome text NOT NULL CHECK (outcome IN ('unchanged', 'changed', 'blocked')),
    evidence jsonb NOT NULL,
    family text NOT NULL DEFAULT 'availability' CHECK (family = 'availability'),
    PRIMARY KEY (upgrade_id, scope_id, rule_id),
    FOREIGN KEY (upgrade_id, scope_id, family, rule_id)
        REFERENCES public.serverpod_calendar_timezone_source_work (upgrade_id, scope_id, family, source_id)
);

REVOKE ALL ON public.serverpod_calendar_timezone_availability_horizon FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_record_timezone_availability_horizon(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    after_rule uuid, report jsonb
) RETURNS integer
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $record$
DECLARE
    inputs jsonb;
    source jsonb;
    entry jsonb;
    proof jsonb;
    geometry jsonb;
    horizon jsonb;
    envelope_result text;
    blocked_opening text;
    coverage jsonb;
    coverage_projection jsonb;
    coverage_result text;
    summaries jsonb;
    before_projection jsonb;
    after_projection jsonb;
    added integer;
    removed integer;
    changed integer;
    retained integer;
    result text;
    digest bytea;
    target_rule uuid;
    target_revision bigint;
    inserted integer;
BEGIN
    IF report IS NULL OR octet_length(report::text) > 16384
        OR jsonb_typeof(report->'entries') IS DISTINCT FROM 'array'
    THEN
        RAISE EXCEPTION 'Invalid availability horizon report';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    inputs := public.serverpod_calendar_read_timezone_availability_inputs(
        requested_upgrade, admitted_generation, requested_scope, after_rule, true
    );
    IF (report - 'entries') IS DISTINCT FROM (inputs - 'items')
        OR jsonb_array_length(report->'entries') <> jsonb_array_length(inputs->'items')
    THEN
        RAISE EXCEPTION 'Availability horizon report does not match the current page';
    END IF;
    IF jsonb_array_length(inputs->'items') = 0 THEN
        RETURN 0;
    END IF;

    source := inputs->'items'->0;
    entry := report->'entries'->0;
    IF entry->'ruleId' IS DISTINCT FROM source->'ruleId'
        OR entry->'ruleRevision' IS DISTINCT FROM source->'ruleRevision'
        OR entry->'inputDigest' IS DISTINCT FROM source->'inputDigest'
    THEN
        RAISE EXCEPTION 'Availability horizon input changed';
    END IF;
    proof := entry - 'ruleId' - 'ruleRevision' - 'inputDigest';
    geometry := (source->>'geometryJson')::jsonb;
    IF proof ? 'reason' THEN
        IF proof IS DISTINCT FROM jsonb_build_object(
            'outcome', 'blocked', 'reason', CASE
                WHEN geometry->'hasOverrides' = 'true'::jsonb THEN 'invalidOpeningOverrides'
                ELSE 'invalidAvailabilityHorizon' END
        ) THEN
            RAISE EXCEPTION 'Invalid availability horizon blocker';
        END IF;
        result := 'blocked';
    ELSE
        IF geometry->'hasOverrides' = 'true'::jsonb AND (
            jsonb_typeof(geometry->'openingEdits') IS DISTINCT FROM 'array'
            OR EXISTS (
                SELECT FROM jsonb_array_elements(CASE WHEN jsonb_typeof(geometry->'openingEdits') = 'array'
                    THEN geometry->'openingEdits' ELSE '[]'::jsonb END) AS edit(value)
                WHERE value->'hasInvalidShape' IS DISTINCT FROM 'false'::jsonb
                    OR value->'hasCutoff' IS DISTINCT FROM 'false'::jsonb
                    OR EXISTS (
                        SELECT FROM jsonb_array_elements(
                            coalesce(nullif(value->'singles', 'null'::jsonb), '[]'::jsonb) ||
                            coalesce(nullif(value->'future', 'null'::jsonb), '[]'::jsonb)
                        ) AS row_data(row_value)
                        WHERE row_value->'hasDependentContent' IS DISTINCT FROM 'false'::jsonb
                    )
            )
        ) THEN
            RAISE EXCEPTION 'Availability horizon requires an opening overrides blocker';
        END IF;
        envelope_result := public.serverpod_calendar_timezone_availability_span_outcome(
            proof->'envelope',
            geometry->>'validFrom' IS NOT NULL,
            geometry->>'validUntil' IS NOT NULL OR geometry->>'validDuration' IS NOT NULL
        );
        IF envelope_result IS NULL THEN
            RAISE EXCEPTION 'Invalid availability horizon envelope';
        END IF;
        horizon := proof->'horizon';
        before_projection := horizon->'current';
        after_projection := horizon->'candidate';
        blocked_opening := proof->>'blockedOpening';
        IF blocked_opening IS NOT NULL THEN
            IF NOT EXISTS (
                SELECT FROM jsonb_array_elements(geometry->'openings') AS opening(value)
                WHERE value->>'uid' = blocked_opening
            ) OR before_projection->>'status' = 'projected'
                OR after_projection->>'status' = 'projected'
                OR (
                    public.serverpod_calendar_validate_timezone_horizon_summary(before_projection) IS NOT TRUE
                    AND before_projection IS DISTINCT FROM '{"status":"incomplete"}'::jsonb
                ) OR (
                    public.serverpod_calendar_validate_timezone_horizon_summary(after_projection) IS NOT TRUE
                    AND after_projection IS DISTINCT FROM '{"status":"incomplete"}'::jsonb
                ) OR (before_projection = '{"status":"incomplete"}'::jsonb AND before_projection = after_projection)
            THEN
                RAISE EXCEPTION 'Invalid availability horizon blocked opening';
            END IF;
        ELSIF envelope_result = 'blocked' THEN
            IF before_projection IS DISTINCT FROM '{"status":"envelopeBlocked"}'::jsonb
                OR before_projection IS DISTINCT FROM after_projection
            THEN
                RAISE EXCEPTION 'Invalid availability horizon envelope blocker';
            END IF;
        ELSIF public.serverpod_calendar_validate_timezone_horizon_summary(before_projection) IS NOT TRUE
            OR public.serverpod_calendar_validate_timezone_horizon_summary(after_projection) IS NOT TRUE
            OR before_projection->>'status' <> 'projected' OR after_projection->>'status' <> 'projected'
        THEN
            RAISE EXCEPTION 'Invalid availability horizon summary';
        END IF;
        IF NOT EXISTS (
            SELECT FROM jsonb_array_elements(geometry->'openings') AS opening(value)
            WHERE value #>> '{timing,kind}' IS DISTINCT FROM 'utc'
        ) AND before_projection IS DISTINCT FROM after_projection THEN
            RAISE EXCEPTION 'UTC availability horizon summaries must match';
        END IF;
        summaries := jsonb_build_object('current', before_projection, 'candidate', after_projection);
        IF before_projection->>'status' <> 'projected' OR after_projection->>'status' <> 'projected' THEN
            result := 'blocked';
            IF horizon IS DISTINCT FROM summaries THEN
                RAISE EXCEPTION 'Blocked availability horizon cannot include change counts';
            END IF;
        ELSE
            IF jsonb_typeof(horizon->'addedOriginals') IS DISTINCT FROM 'number'
                OR jsonb_typeof(horizon->'removedOriginals') IS DISTINCT FROM 'number'
                OR jsonb_typeof(horizon->'changedSpans') IS DISTINCT FROM 'number'
                OR coalesce(horizon->>'addedOriginals', '') !~ '^(0|[1-9][0-9]{0,4})$'
                OR coalesce(horizon->>'removedOriginals', '') !~ '^(0|[1-9][0-9]{0,4})$'
                OR coalesce(horizon->>'changedSpans', '') !~ '^(0|[1-9][0-9]{0,4})$'
            THEN
                RAISE EXCEPTION 'Invalid availability horizon change counts';
            END IF;
            added := (horizon->>'addedOriginals')::integer;
            removed := (horizon->>'removedOriginals')::integer;
            changed := (horizon->>'changedSpans')::integer;
            retained := (before_projection->>'occurrences')::integer - removed;
            IF retained < changed OR retained <> (after_projection->>'occurrences')::integer - added
                OR ((added + removed + changed = 0)
                    IS DISTINCT FROM (before_projection->>'spanDigest' = after_projection->>'spanDigest'))
                OR horizon IS DISTINCT FROM summaries || jsonb_build_object(
                    'addedOriginals', added, 'removedOriginals', removed, 'changedSpans', changed
                )
            THEN
                RAISE EXCEPTION 'Inconsistent availability horizon change counts';
            END IF;
            result := CASE WHEN added + removed + changed = 0 AND envelope_result = 'unchanged'
                THEN 'unchanged' ELSE 'changed' END;
        END IF;
        coverage := proof->'openingCoverage';
        IF result <> 'blocked' THEN
            FOREACH coverage_projection IN ARRAY ARRAY[coverage->'current', coverage->'candidate'] LOOP
                IF jsonb_typeof(coverage_projection->'intervals') IS DISTINCT FROM 'number'
                    OR coalesce(coverage_projection->>'intervals', '') !~ '^(0|[1-9][0-9]{0,4})$'
                    OR coalesce(coverage_projection->>'digest', '') !~ '^[0-9a-f]{64}$'
                    OR coverage_projection IS DISTINCT FROM jsonb_build_object(
                        'intervals', coverage_projection->'intervals', 'digest', coverage_projection->'digest'
                    )
                THEN
                    RAISE EXCEPTION 'Invalid availability opening coverage summary';
                END IF;
            END LOOP;
            IF (coverage #>> '{current,intervals}')::integer > (before_projection->>'occurrences')::integer
                OR (coverage #>> '{candidate,intervals}')::integer > (after_projection->>'occurrences')::integer
                OR (coverage #>> '{current,digest}' = coverage #>> '{candidate,digest}'
                    AND coverage->'current' IS DISTINCT FROM coverage->'candidate')
            THEN
                RAISE EXCEPTION 'Inconsistent availability opening coverage summary';
            END IF;
            coverage_result := CASE WHEN coverage->'current' = coverage->'candidate' THEN 'unchanged' ELSE 'changed' END;
            IF coverage IS DISTINCT FROM jsonb_build_object(
                'current', coverage->'current', 'candidate', coverage->'candidate', 'outcome', coverage_result
            ) OR (result = 'unchanged' AND coverage_result = 'changed') THEN
                RAISE EXCEPTION 'Inconsistent availability opening coverage outcome';
            END IF;
        ELSIF proof ? 'openingCoverage' THEN
            RAISE EXCEPTION 'Blocked availability horizon cannot include opening coverage';
        END IF;
        IF proof IS DISTINCT FROM (jsonb_build_object(
            'outcome', result, 'horizon', horizon, 'envelope', proof->'envelope'
        ) || CASE WHEN result = 'blocked' THEN '{}'::jsonb ELSE jsonb_build_object('openingCoverage', coverage) END
            || CASE WHEN blocked_opening IS NULL THEN '{}'::jsonb
            ELSE jsonb_build_object('blockedOpening', blocked_opening) END) THEN
            RAISE EXCEPTION 'Inconsistent availability horizon outcome';
        END IF;
    END IF;

    target_rule := (source->>'ruleId')::uuid;
    target_revision := (source->>'ruleRevision')::bigint;
    digest := decode(source->>'inputDigest', 'hex');
    INSERT INTO public.serverpod_calendar_timezone_availability_horizon
        (upgrade_id, scope_id, rule_id, rule_revision, input_digest, outcome, evidence)
    VALUES (requested_upgrade, requested_scope, target_rule, target_revision, digest, result, proof - 'outcome')
    ON CONFLICT (upgrade_id, scope_id, rule_id) DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_availability_horizon AS stored
        WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
            AND stored.rule_id = target_rule AND stored.rule_revision = target_revision
            AND stored.input_digest = digest AND stored.outcome = result AND stored.evidence = proof - 'outcome'
    ) THEN
        RAISE EXCEPTION 'Availability horizon conflicts with its recorded result';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_availability_horizon(
    uuid, bigint, bigint, uuid, jsonb
) FROM PUBLIC;

COMMIT;

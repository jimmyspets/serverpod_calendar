-- Apply once as schema owner after timezone_final_activation_receipt_v1.sql
-- and timezone_baseline_stage_status_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_preflight_timezone_baseline_activation(
    requested_upgrade uuid, admitted_generation bigint, expected_preparation_revision bigint,
    current_release text, current_digest text, current_profile bigint,
    candidate_release text, candidate_digest text, candidate_profile bigint
) RETURNS TABLE (verification_rows bigint, rewrite_rows bigint, rewrite_bytes bigint)
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $preflight$
DECLARE
    captured_scope bigint;
    stage_status record;
    available_stages bigint;
BEGIN
    PERFORM public.serverpod_calendar_lock_timezone_activation_inputs(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile,
        candidate_release, candidate_digest, candidate_profile
    );

    verification_rows := 0;
    FOR captured_scope IN
        SELECT scope_id FROM public.serverpod_calendar_timezone_scope_preparation
        WHERE upgrade_id = requested_upgrade ORDER BY scope_id
    LOOP
        SELECT * INTO STRICT stage_status
        FROM public.serverpod_calendar_timezone_baseline_stage_status(
            requested_upgrade, admitted_generation, captured_scope
        );
        IF NOT stage_status.staging_complete THEN
            RAISE EXCEPTION 'Timezone baseline activation requires complete staging for every scope';
        END IF;
        verification_rows := verification_rows + stage_status.staged_count;
    END LOOP;

    SELECT count(*) INTO available_stages
    FROM (
        SELECT 1 FROM public.serverpod_calendar_timezone_baseline_stage
        WHERE upgrade_id = requested_upgrade LIMIT 257
    ) AS bounded;
    IF verification_rows <> available_stages OR available_stages > 256 THEN
        RAISE EXCEPTION 'Timezone baseline activation staging does not match the captured scopes';
    END IF;

    -- Measure the actual new JSON value, including any change in profile length.
    SELECT count(*), coalesce(sum(octet_length(
        jsonb_set(baseline.value::jsonb, '{profile}', to_jsonb(stage.new_profile), false)::text
    )), 0)
    INTO rewrite_rows, rewrite_bytes
    FROM public.serverpod_calendar_timezone_baseline_stage AS stage
    CROSS JOIN LATERAL (
        SELECT "importBaseline" AS value FROM public.serverpod_calendar_event_data
        WHERE stage.family = 'event' AND "eventId" = stage.source_id
        UNION ALL
        SELECT "importBaseline" FROM public.serverpod_calendar_task_data
        WHERE stage.family = 'task' AND "taskId" = stage.source_id
        UNION ALL
        SELECT "importBaseline" FROM public.serverpod_calendar_availability_data
        WHERE stage.family = 'availability' AND "availabilityId" = stage.source_id
    ) AS baseline
    WHERE stage.upgrade_id = requested_upgrade AND stage.old_profile <> stage.new_profile;

    IF rewrite_rows <> (
        SELECT count(*) FROM public.serverpod_calendar_timezone_baseline_stage
        WHERE upgrade_id = requested_upgrade AND old_profile <> new_profile
    ) OR rewrite_bytes > 33554432 THEN
        RAISE EXCEPTION 'Timezone baseline activation exceeded the baseline rewrite budget';
    END IF;
    RETURN NEXT;
END;
$preflight$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_preflight_timezone_baseline_activation(
    uuid, bigint, bigint, text, text, bigint, text, text, bigint
) FROM PUBLIC;

COMMIT;

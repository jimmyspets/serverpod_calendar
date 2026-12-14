-- Install after timezone_final_baseline_preflight_v1.sql. Call from the
-- owner activation transaction after all proof and budget checks succeed.
BEGIN;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_apply_timezone_baselines(
    requested_upgrade uuid, admitted_generation bigint,
    planned_rows bigint, planned_bytes bigint
) RETURNS bigint[]
LANGUAGE plpgsql SET search_path = pg_catalog
AS $write$
DECLARE
    actual_rows bigint;
    actual_bytes bigint;
    changed_scopes bigint[];
BEGIN
    IF (planned_rows BETWEEN 0 AND 256 AND planned_bytes BETWEEN 0 AND 33554432) IS NOT TRUE THEN
        RAISE EXCEPTION 'Timezone baseline writes exceed the activation budget';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 AND mode = 'maintenance' AND "pendingUpgradeId" = requested_upgrade
        AND generation = admitted_generation AND NOT preparation_aborting
    FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Timezone baseline writes require the pending locked activation';
    END IF;

    WITH planned AS MATERIALIZED (
        SELECT scope_id, family, source_id, old_profile, new_profile, baseline_digest
        FROM public.serverpod_calendar_timezone_baseline_stage
        WHERE upgrade_id = requested_upgrade AND old_profile <> new_profile
    ), written_events AS (
        UPDATE public.serverpod_calendar_event_data AS data
        SET "importBaseline" = jsonb_set(data."importBaseline"::jsonb,
            '{profile}', to_jsonb(plan.new_profile), false)::json
        FROM planned AS plan
        WHERE plan.family = 'event' AND data."eventId" = plan.source_id
            AND data."importBaseline"->>'profile' = plan.old_profile
            AND sha256(convert_to(data."importBaseline"->>'canonicalValue', 'UTF8')) = plan.baseline_digest
        RETURNING plan.scope_id, octet_length(data."importBaseline"::text) AS rewrite_bytes
    ), written_tasks AS (
        UPDATE public.serverpod_calendar_task_data AS data
        SET "importBaseline" = jsonb_set(data."importBaseline"::jsonb,
            '{profile}', to_jsonb(plan.new_profile), false)::json
        FROM planned AS plan
        WHERE plan.family = 'task' AND data."taskId" = plan.source_id
            AND data."importBaseline"->>'profile' = plan.old_profile
            AND sha256(convert_to(data."importBaseline"->>'canonicalValue', 'UTF8')) = plan.baseline_digest
        RETURNING plan.scope_id, octet_length(data."importBaseline"::text) AS rewrite_bytes
    ), written_rules AS (
        UPDATE public.serverpod_calendar_availability_data AS data
        SET "importBaseline" = jsonb_set(data."importBaseline"::jsonb,
            '{profile}', to_jsonb(plan.new_profile), false)::json
        FROM planned AS plan
        WHERE plan.family = 'availability' AND data."availabilityId" = plan.source_id
            AND data."importBaseline"->>'profile' = plan.old_profile
            AND sha256(convert_to(data."importBaseline"->>'canonicalValue', 'UTF8')) = plan.baseline_digest
        RETURNING plan.scope_id, octet_length(data."importBaseline"::text) AS rewrite_bytes
    ), written AS (
        SELECT * FROM written_events
        UNION ALL SELECT * FROM written_tasks
        UNION ALL SELECT * FROM written_rules
    )
    SELECT count(*), coalesce(sum(rewrite_bytes), 0),
        coalesce(array_agg(DISTINCT scope_id ORDER BY scope_id), ARRAY[]::bigint[])
    INTO actual_rows, actual_bytes, changed_scopes
    FROM written;

    IF ROW(actual_rows, actual_bytes) IS DISTINCT FROM ROW(planned_rows, planned_bytes) THEN
        RAISE EXCEPTION 'Timezone baseline writes did not match their activation plan';
    END IF;
    RETURN changed_scopes;
END;
$write$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_apply_timezone_baselines(uuid, bigint, bigint, bigint)
FROM PUBLIC;

COMMIT;

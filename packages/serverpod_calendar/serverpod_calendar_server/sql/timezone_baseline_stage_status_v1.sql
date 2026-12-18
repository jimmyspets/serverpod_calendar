-- Apply once as schema owner after timezone_baseline_staging_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_timezone_baseline_stage_status(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint
) RETURNS TABLE (
    required_count bigint, equivalent_count bigint, blocked_count bigint, pending_count bigint,
    staged_count bigint, rewrite_bytes bigint, staging_complete boolean
)
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $status$
DECLARE
    activation public.serverpod_calendar_timezone_activation%ROWTYPE;
    saved public.serverpod_calendar_timezone_baseline_stage%ROWTYPE;
    captured jsonb;
    snapshot jsonb;
    baseline jsonb;
    measured_bytes integer;
    total_rows bigint;
    total_bytes bigint;
BEGIN
    SELECT * INTO activation FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR SHARE;
    IF NOT FOUND OR activation.mode <> 'maintenance' OR activation.preparation_aborting
        OR activation.generation IS DISTINCT FROM admitted_generation
        OR requested_upgrade IS NULL OR activation."pendingUpgradeId" IS DISTINCT FROM requested_upgrade
        OR activation."candidateCalculationProfile" IS DISTINCT FROM activation."activeCalculationProfile"
    THEN
        RAISE EXCEPTION 'Timezone baseline stage status requires the matching closed activation gate';
    END IF;
    SELECT coalesce(sum(status.required_count), 0), coalesce(sum(status.equivalent_count), 0),
        coalesce(sum(status.blocked_count), 0), coalesce(sum(status.pending_count), 0)
    INTO required_count, equivalent_count, blocked_count, pending_count
    FROM public.serverpod_calendar_timezone_retained_source_status(
        requested_upgrade, admitted_generation, requested_scope
    ) AS status;

    SELECT count(*), coalesce(sum(stage.rewrite_bytes), 0) INTO total_rows, total_bytes
    FROM (
        SELECT action.rewrite_bytes
        FROM public.serverpod_calendar_timezone_baseline_stage AS action
        WHERE action.upgrade_id = requested_upgrade
        LIMIT 257
    ) AS stage;
    IF total_rows > 256 OR total_bytes > 33554432 THEN
        RAISE EXCEPTION 'Timezone baseline stages exceed the upgrade budget';
    END IF;

    staged_count := 0;
    rewrite_bytes := 0;
    FOR saved IN
        SELECT stage.* FROM public.serverpod_calendar_timezone_baseline_stage AS stage
        WHERE stage.upgrade_id = requested_upgrade AND stage.scope_id = requested_scope
        ORDER BY stage.family, stage.source_id
    LOOP
        captured := public.serverpod_calendar_read_timezone_retained_source(
            requested_upgrade, admitted_generation, requested_scope, saved.family, saved.source_id
        );
        snapshot := (captured->>'snapshotJson')::jsonb;
        baseline := snapshot #> '{row,importBaseline}';
        IF saved.scope_revision IS DISTINCT FROM (captured->>'scopeRevision')::bigint
            OR saved.source_revision IS DISTINCT FROM (snapshot->>'sourceRevision')::bigint
            OR saved.input_digest <> decode(captured->>'inputDigest', 'hex')
            OR saved.baseline_digest IS DISTINCT FROM sha256(convert_to(baseline->>'canonicalValue', 'UTF8'))
            OR saved.old_profile IS DISTINCT FROM baseline->>'profile'
            OR saved.new_profile <> replace(saved.old_profile,
                '/iana-' || activation."activeIanaRelease" || '/',
                '/iana-' || activation."candidateIanaRelease" || '/')
            OR NOT EXISTS (
                SELECT FROM public.serverpod_calendar_timezone_retained_source_evidence AS proof
                WHERE proof.upgrade_id = saved.upgrade_id AND proof.scope_id = saved.scope_id
                    AND proof.family = saved.family AND proof.source_id = saved.source_id
                    AND proof.outcome = 'equivalent' AND proof.source_revision = saved.source_revision
                    AND proof.input_digest = saved.input_digest AND proof.baseline_profile = saved.old_profile
                    AND proof.baseline_digest = saved.baseline_digest
            )
        THEN
            RAISE EXCEPTION 'Timezone baseline staging evidence changed';
        END IF;

        CASE saved.family
            WHEN 'event' THEN
                SELECT octet_length("importBaseline"::text) INTO STRICT measured_bytes
                FROM public.serverpod_calendar_event_data WHERE "eventId" = saved.source_id;
            WHEN 'task' THEN
                SELECT octet_length("importBaseline"::text) INTO STRICT measured_bytes
                FROM public.serverpod_calendar_task_data WHERE "taskId" = saved.source_id;
            ELSE
                SELECT octet_length("importBaseline"::text) INTO STRICT measured_bytes
                FROM public.serverpod_calendar_availability_data WHERE "availabilityId" = saved.source_id;
        END CASE;
        IF measured_bytes IS DISTINCT FROM saved.baseline_bytes THEN
            RAISE EXCEPTION 'Timezone baseline staging byte count changed';
        END IF;
        staged_count := staged_count + 1;
        rewrite_bytes := rewrite_bytes + saved.rewrite_bytes;
    END LOOP;
    staging_complete := required_count = equivalent_count AND equivalent_count = staged_count
        AND blocked_count = 0 AND pending_count = 0;
    RETURN NEXT;
END;
$status$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_timezone_baseline_stage_status(uuid, bigint, bigint) FROM PUBLIC;

COMMIT;

-- Apply once as schema owner after timezone_relative_alarm_results_v1.sql
-- and timezone_fixed_alarm_results_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_read_timezone_alarm_plan_evidence(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_plan uuid
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    page jsonb;
    observed jsonb;
    work_digest text;
    plan public.serverpod_calendar_alarm_plan%ROWTYPE;
    alarm public.serverpod_calendar_alarm%ROWTYPE;
    parent_revision bigint;
    firings jsonb;
    firing_count integer;
    oversize_original boolean;
    captured_count integer;
    proof_count integer;
    rebuild_requirement text;
BEGIN
    IF requested_plan IS NULL THEN
        RAISE EXCEPTION 'Invalid alarm plan evidence identity';
    END IF;
    page := public.serverpod_calendar_read_timezone_delivery_inventory(
        requested_upgrade, admitted_generation, requested_scope, 'alarmPlan', NULL, 1, requested_plan
    );
    SELECT encode(work.input_digest, 'hex') INTO work_digest
    FROM public.serverpod_calendar_timezone_delivery_work AS work
    JOIN public.serverpod_calendar_timezone_delivery_checkpoint AS checkpoint
        USING (upgrade_id, scope_id, family)
    WHERE work.upgrade_id = requested_upgrade AND work.scope_id = requested_scope
        AND work.family = 'alarmPlan' AND work.delivery_id = requested_plan
        AND checkpoint.inventory_complete;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Alarm plan evidence requires captured work in a completed inventory';
    END IF;
    observed := page->'items'->0;
    IF observed->>'inputDigest' IS DISTINCT FROM work_digest THEN
        RAISE EXCEPTION 'Captured alarm plan observation changed';
    END IF;
    PERFORM FROM public.serverpod_calendar_timezone_delivery_checkpoint
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
        AND family = 'alarmFiring' AND inventory_complete;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Alarm plan evidence requires a completed alarm firing inventory';
    END IF;

    SELECT * INTO STRICT plan FROM public.serverpod_calendar_alarm_plan WHERE id = requested_plan;
    SELECT * INTO alarm FROM public.serverpod_calendar_alarm WHERE id = plan."alarmId" AND "scopeKey" = plan."scopeKey";
    IF alarm.id IS NOT NULL AND (
        octet_length(alarm.definition::text) > 16384
        OR octet_length(alarm."recipientNamespace") > 512 OR octet_length(alarm."recipientKey") > 512
    ) THEN
        RAISE EXCEPTION 'Alarm plan evidence exceeds its input limits';
    END IF;
    IF alarm."parentKind" = 'event' THEN
        SELECT source.revision INTO parent_revision
        FROM public.serverpod_calendar_event AS source
        JOIN public.serverpod_calendar_identity AS calendar ON calendar.id = source."calendarId"
        WHERE source.id = alarm."parentId" AND source."calendarId" = alarm."calendarId"
            AND calendar."scopeKey" = alarm."scopeKey" AND calendar."deletedAt" IS NULL AND source."deletedAt" IS NULL;
    ELSIF alarm."parentKind" = 'task' THEN
        SELECT source.revision INTO parent_revision
        FROM public.serverpod_calendar_task AS source
        JOIN public.serverpod_calendar_identity AS calendar ON calendar.id = source."calendarId"
        WHERE source.id = alarm."parentId" AND source."calendarId" = alarm."calendarId"
            AND calendar."scopeKey" = alarm."scopeKey" AND calendar."deletedAt" IS NULL AND source."deletedAt" IS NULL;
    END IF;

    SELECT count(*), count(*) FILTER (WHERE firing.input_digest IS NOT NULL),
        count(*) FILTER (WHERE firing.fixed_binding IS NOT NULL OR firing.relative_binding IS NOT NULL),
        coalesce(bool_or(firing.original_key_oversize), false),
        jsonb_agg(jsonb_build_array(
            firing.id, firing.generation, firing.original_key, firing.kind, firing.repeat_ordinal,
            firing.snooze_revision, firing.due_at, firing.expires_at, firing.next_attempt_at,
            firing.attempt_count, firing.fence, firing.lease_owner, firing.lease_until,
            encode(firing.input_digest, 'hex'), encode(firing.fixed_binding, 'hex'),
            firing.fixed_outcome, encode(firing.relative_binding, 'hex'), firing.relative_outcome
        ) ORDER BY firing.id)
    INTO firing_count, captured_count, proof_count, oversize_original, firings
    FROM (
        SELECT pending.id, pending.generation,
            CASE WHEN octet_length(pending."originalKey") <= 512 THEN pending."originalKey" END AS original_key,
            octet_length(pending."originalKey") > 512 AS original_key_oversize, pending.kind,
            pending."repeatOrdinal" AS repeat_ordinal, pending."snoozeRevision" AS snooze_revision,
            pending."dueAt" AS due_at, pending."expiresAt" AS expires_at, pending."nextAttemptAt" AS next_attempt_at,
            pending."attemptCount" AS attempt_count, pending."leaseFence" AS fence,
            pending."leaseOwner" AS lease_owner, pending."leaseUntil" AS lease_until, work.input_digest,
            fixed.binding_digest AS fixed_binding, fixed.outcome AS fixed_outcome,
            relative.binding_digest AS relative_binding, relative.outcome AS relative_outcome
        FROM public.serverpod_calendar_alarm_firing AS pending
        LEFT JOIN public.serverpod_calendar_timezone_delivery_work AS work
            ON work.upgrade_id = requested_upgrade AND work.scope_id = requested_scope
                AND work.family = 'alarmFiring' AND work.delivery_id = pending.id
        LEFT JOIN public.serverpod_calendar_timezone_fixed_alarm_evidence AS fixed
            ON fixed.upgrade_id = requested_upgrade AND fixed.scope_id = requested_scope
                AND fixed.delivery_id = pending.id
        LEFT JOIN public.serverpod_calendar_timezone_relative_alarm_evidence AS relative
            ON relative.upgrade_id = requested_upgrade AND relative.scope_id = requested_scope
                AND relative.delivery_id = pending.id
        WHERE pending."alarmId" = plan."alarmId" AND pending.state = 'pending'
        ORDER BY pending.generation, pending."originalKey", pending.kind,
            pending."repeatOrdinal", pending."snoozeRevision"
        LIMIT 10001
    ) AS firing;

    rebuild_requirement := CASE
        WHEN parent_revision IS NULL OR NOT alarm.armed OR alarm.generation <> plan.generation THEN 'sourceReviewRequired'
        WHEN observed->>'classification' <> 'alarmPlanRequiresProof'
            THEN 'claimReviewRequired'
        WHEN firing_count > 10000 OR oversize_original THEN 'firingLimit'
        WHEN captured_count <> firing_count THEN 'missingFiringInventory'
        WHEN plan.dirty OR plan.status <> 'ready'
            OR coalesce(plan."timingDigest", '') !~ '^[0-9a-f]{64}$'
            OR plan."windowStart" IS NULL OR plan."windowEnd" IS NULL
            OR plan."windowStart" >= plan."windowEnd" THEN 'planRebuildRequired'
        ELSE 'candidatePlanProofRequired' END;

    RETURN (page - ARRAY['items', 'afterDelivery', 'nextAfter']) || jsonb_build_object(
        'deliveryId', requested_plan, 'alarmId', plan."alarmId", 'deliveryInputDigest', work_digest,
        'planInputDigest', encode(sha256(convert_to(jsonb_build_array(
            plan.id, plan."alarmId", plan.generation, plan."timingDigest", plan."windowStart", plan."windowEnd",
            plan.status, plan.dirty, plan."nextScanAt", plan."lastCompletedAt",
            plan."leaseFence", plan."leaseUntil", plan."leaseOwner"
        )::text, 'UTF8')), 'hex'),
        'alarmInputDigest', CASE WHEN alarm.id IS NOT NULL THEN
            encode(sha256(convert_to(jsonb_build_array(
                alarm.id, alarm."calendarId", alarm."scopeKey", alarm."parentKind", alarm."parentId",
                alarm."recipientNamespace", alarm."recipientKey", alarm.revision, alarm.generation, alarm.armed,
                alarm.definition, parent_revision
            )::text, 'UTF8')), 'hex') END,
        'rebuildRequirement', rebuild_requirement,
        'pendingFiringCount', CASE WHEN firing_count <= 10000 THEN firing_count END,
        'capturedFiringCount', CASE WHEN firing_count <= 10000 THEN captured_count END,
        'recordedFiringProofCount', CASE WHEN firing_count <= 10000 THEN proof_count END,
        'pendingFiringDigest', CASE WHEN firing_count <= 10000 AND NOT oversize_original THEN
            encode(sha256(convert_to(coalesce(firings, '[]'::jsonb)::text, 'UTF8')), 'hex') END
    );
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_alarm_plan_evidence(uuid, bigint, bigint, uuid)
FROM PUBLIC;

COMMIT;

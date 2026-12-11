-- Apply once as schema owner after timezone_delivery_checkpoint_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_read_timezone_alarm_firing_evidence(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_firing uuid
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    page jsonb;
    observed jsonb;
    work_digest text;
    firing public.serverpod_calendar_alarm_firing%ROWTYPE;
    alarm public.serverpod_calendar_alarm%ROWTYPE;
    plan public.serverpod_calendar_alarm_plan%ROWTYPE;
    action public.serverpod_calendar_alarm_action%ROWTYPE;
    history jsonb;
    history_count integer;
    accepted_count integer;
    handoff_count integer;
    timing_requirement text;
BEGIN
    IF requested_firing IS NULL THEN
        RAISE EXCEPTION 'Invalid alarm firing evidence identity';
    END IF;
    page := public.serverpod_calendar_read_timezone_delivery_inventory(
        requested_upgrade, admitted_generation, requested_scope, 'alarmFiring', NULL, 1, requested_firing
    );
    SELECT encode(work.input_digest, 'hex') INTO work_digest
    FROM public.serverpod_calendar_timezone_delivery_work AS work
    JOIN public.serverpod_calendar_timezone_delivery_checkpoint AS checkpoint
        USING (upgrade_id, scope_id, family)
    WHERE work.upgrade_id = requested_upgrade AND work.scope_id = requested_scope
        AND work.family = 'alarmFiring' AND work.delivery_id = requested_firing
        AND checkpoint.inventory_complete;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Alarm firing evidence requires captured unresolved work in a completed inventory';
    END IF;
    observed := page->'items'->0;
    IF observed->>'inputDigest' IS DISTINCT FROM work_digest THEN
        RAISE EXCEPTION 'Captured alarm firing observation changed';
    END IF;

    SELECT * INTO STRICT firing FROM public.serverpod_calendar_alarm_firing WHERE id = requested_firing;
    SELECT * INTO STRICT alarm FROM public.serverpod_calendar_alarm WHERE id = firing."alarmId";
    SELECT * INTO plan FROM public.serverpod_calendar_alarm_plan
    WHERE "alarmId" = alarm.id AND "scopeKey" = alarm."scopeKey";
    IF octet_length(firing."originalKey") > 512 OR octet_length(alarm.definition::text) > 16384
        OR octet_length(alarm."recipientNamespace") > 512 OR octet_length(alarm."recipientKey") > 512
    THEN
        RAISE EXCEPTION 'Alarm firing evidence exceeds its input limits';
    END IF;
    SELECT * INTO action FROM public.serverpod_calendar_alarm_action
    WHERE "alarmId" = alarm.id AND "originalKey" = firing."originalKey";

    timing_requirement := CASE
        WHEN firing.state <> 'pending' OR firing."terminalAt" IS NOT NULL OR firing."acceptedAt" IS NOT NULL
            OR firing."dueAt" >= firing."expiresAt" OR firing.kind NOT IN ('automatic', 'snooze')
            OR alarm."parentKind" NOT IN ('event', 'task') OR NOT alarm.armed
            OR alarm.generation <> firing.generation THEN 'sourceUnavailable'
        WHEN firing.kind = 'automatic' AND (
            action."acknowledgedAt" IS NOT NULL OR action."dismissedAt" IS NOT NULL
            OR firing."dueAt" <= action."resetAt"
        ) THEN 'personalActionReviewRequired'
        WHEN firing.kind = 'snooze' AND (
            action."snoozeRevision" IS DISTINCT FROM firing."snoozeRevision"
            OR action."pendingSnoozeAt" IS DISTINCT FROM firing."dueAt"
        ) THEN 'personalActionReviewRequired'
        WHEN plan.id IS NULL OR plan.dirty OR plan.status <> 'ready'
            OR plan.generation <> firing.generation OR coalesce(plan."timingDigest", '') !~ '^[0-9a-f]{64}$'
            THEN 'planReviewRequired'
        WHEN firing.kind = 'snooze' THEN 'fixedSnoozeProofRequired'
        WHEN json_typeof(alarm.definition->'absoluteUtc') = 'string'
            AND (alarm.definition->>'relativeDuration') IS NULL THEN 'absoluteTriggerProofRequired'
        WHEN json_typeof(alarm.definition->'relativeDuration') = 'object'
            AND (alarm.definition->>'absoluteUtc') IS NULL THEN 'relativeTriggerProofRequired'
        ELSE 'sourceUnavailable' END;

    -- Sibling history spans generations. The calendar module cannot infer
    -- external acceptance or provider state from its own attempt counters.
    SELECT count(*), count(*) FILTER (WHERE sibling.state = 'accepted' OR sibling.accepted_at IS NOT NULL),
        count(*) FILTER (WHERE sibling.attempts > 0 OR sibling.has_claim OR (
            sibling.state = 'pending' AND sibling.fence > 0
        )),
        jsonb_agg(jsonb_build_array(
            sibling.id, sibling.generation, sibling.kind, sibling.repeat_ordinal, sibling.snooze_revision,
            sibling.state, sibling.due_at, sibling.expires_at, sibling.accepted_at, sibling.terminal_at,
            sibling.attempts, sibling.has_claim, sibling.fence
        ) ORDER BY sibling.id)
    INTO history_count, accepted_count, handoff_count, history
    FROM (
        SELECT id, generation, kind, "repeatOrdinal" AS repeat_ordinal, "snoozeRevision" AS snooze_revision,
            state, "dueAt" AS due_at, "expiresAt" AS expires_at, "acceptedAt" AS accepted_at,
            "terminalAt" AS terminal_at, "attemptCount" AS attempts,
            ("leaseUntil" IS NOT NULL OR "leaseOwner" IS NOT NULL) AS has_claim, "leaseFence" AS fence
        FROM public.serverpod_calendar_alarm_firing
        WHERE "alarmId" = firing."alarmId" AND "originalKey" = firing."originalKey" AND id <> firing.id
        ORDER BY generation, kind, "repeatOrdinal", "snoozeRevision" LIMIT 257
    ) AS sibling;

    RETURN (page - ARRAY['items', 'afterDelivery', 'nextAfter']) || jsonb_build_object(
        'deliveryId', requested_firing, 'alarmId', alarm.id,
        'deliveryInputDigest', work_digest,
        'alarmInputDigest', encode(sha256(convert_to(jsonb_build_array(
            alarm.id, alarm."calendarId", alarm."scopeKey", alarm."parentKind", alarm."parentId",
            alarm."recipientNamespace", alarm."recipientKey", alarm.revision, alarm.generation, alarm.armed, alarm.definition
        )::text, 'UTF8')), 'hex'),
        'planInputDigest', CASE WHEN plan.id IS NOT NULL THEN
            encode(sha256(convert_to(jsonb_build_array(
                plan.id, plan.generation, plan."timingDigest", plan."windowStart", plan."windowEnd",
                plan.status, plan.dirty, plan."leaseFence", plan."leaseUntil", plan."leaseOwner"
            )::text, 'UTF8')), 'hex') END,
        'firingInputDigest', encode(sha256(convert_to(jsonb_build_array(
            firing.id, firing."alarmId", firing.generation, firing."originalKey", firing.kind,
            firing."repeatOrdinal", firing."snoozeRevision", firing."dueAt", firing."expiresAt",
            firing."nextAttemptAt", firing."leaseOwner", firing."leaseFence", firing."leaseUntil",
            firing."acceptedAt", firing."terminalAt"
        )::text, 'UTF8')), 'hex'),
        'actionInputDigest', CASE WHEN action.id IS NOT NULL THEN
            encode(sha256(convert_to(jsonb_build_array(
                action.id, action.revision, action."resetAt", action."acknowledgedAt", action."dismissedAt",
                action."pendingSnoozeAt", action."snoozeRevision"
            )::text, 'UTF8')), 'hex') END,
        'timingRequirement', timing_requirement,
        'transportRequirement', CASE WHEN history_count > 256 THEN 'historyLimit'
            WHEN observed->>'classification' <> 'pendingRequiresProof' OR firing."leaseFence" <> 0
                OR accepted_count > 0 OR handoff_count > 0 THEN 'requiresReview'
            ELSE 'noLocalHandoffEvidence' END,
        'siblingCount', CASE WHEN history_count <= 256 THEN history_count END,
        'acceptedSiblingCount', CASE WHEN history_count <= 256 THEN accepted_count END,
        'historyDigest', CASE WHEN history_count <= 256 THEN
            encode(sha256(convert_to(coalesce(history, '[]'::jsonb)::text, 'UTF8')), 'hex') END
    );
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_alarm_firing_evidence(uuid, bigint, bigint, uuid)
FROM PUBLIC;

COMMIT;

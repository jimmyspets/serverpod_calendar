-- Install after timezone_alarm_plan_results_v1.sql and the fixed and
-- relative alarm result recorders.
BEGIN;

DROP FUNCTION IF EXISTS public.serverpod_calendar_read_timezone_alarm_carry_forward(uuid, bigint, bigint, uuid, jsonb);

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_alarm_carry_forward(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_plan uuid, handoff_audits jsonb, rebuild_approval text DEFAULT NULL
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $read$
DECLARE
    plan_capture jsonb;
    plan_evidence jsonb;
    plan_facts jsonb;
    plan_proof jsonb;
    plan public.serverpod_calendar_alarm_plan%ROWTYPE;
    rebuild boolean := rebuild_approval IS NOT NULL;
    firing record;
    evidence jsonb;
    capture jsonb;
    facts jsonb;
    proof_digest text;
    proof_type text;
    audit text;
    reviewed_firings jsonb := '[]'::jsonb;
    bound jsonb;
BEGIN
    IF jsonb_typeof(handoff_audits) IS DISTINCT FROM 'object'
        OR octet_length(handoff_audits::text) > 2097152 THEN
        RAISE EXCEPTION 'Invalid alarm carry-forward audits';
    END IF;
    IF rebuild AND rebuild_approval !~ '^[0-9a-f]{64}$' THEN
        RAISE EXCEPTION 'Invalid alarm rebuild approval';
    END IF;
    plan_capture := public.serverpod_calendar_read_timezone_alarm_plan_inputs(
        requested_upgrade, admitted_generation, requested_scope, requested_plan
    );
    plan_evidence := (plan_capture->>'alarmPlanInputJson')::jsonb->'planEvidence';
    SELECT jsonb_object_agg(key, plan_evidence->key) INTO plan_facts
    FROM unnest(ARRAY[
        'upgradeId', 'generation', 'scopeId', 'scopeRevision', 'preparationRevision', 'deliveryId', 'alarmId',
        'currentArtifact', 'candidateArtifact', 'profile', 'deliveryInputDigest',
        'alarmInputDigest', 'planInputDigest', 'pendingFiringDigest'
    ]) AS fact(key);
    plan_facts := plan_facts || jsonb_build_object('alarmPlanInputDigest', plan_capture->'alarmPlanInputDigest');
    SELECT proof.evidence INTO plan_proof
    FROM public.serverpod_calendar_timezone_alarm_plan_projection AS proof
    WHERE proof.upgrade_id = requested_upgrade AND proof.scope_id = requested_scope
        AND proof.delivery_id = requested_plan AND proof.outcome = CASE WHEN rebuild THEN 'changed' ELSE 'unchanged' END
        AND proof.binding_digest = sha256(convert_to(plan_facts::text, 'UTF8'));
    IF NOT FOUND THEN
        IF rebuild THEN
            RAISE EXCEPTION 'Alarm rebuild requires current changed plan proof';
        END IF;
        RAISE EXCEPTION 'Alarm carry-forward requires current unchanged plan proof';
    END IF;

    IF rebuild THEN
        SELECT * INTO STRICT plan FROM public.serverpod_calendar_alarm_plan WHERE id = requested_plan;
        IF plan.generation >= 9007199254740991 OR plan."leaseFence" >= 9007199254740991
            OR EXISTS (
                SELECT FROM public.serverpod_calendar_alarm_firing AS retained
                WHERE retained."alarmId" = plan."alarmId" AND (
                    retained."acceptedAt" IS NOT NULL OR retained.state = 'accepted'
                    OR retained."attemptCount" > 0 OR retained."leaseOwner" IS NOT NULL
                    OR retained."leaseUntil" IS NOT NULL
                )
            ) THEN
            RAISE EXCEPTION 'Alarm rebuild has unresolved history or exhausted generation or fence';
        END IF;
        plan_facts := plan_facts || jsonb_build_object(
            'rebuildApprovalDigest', rebuild_approval, 'changedProjection', plan_proof,
            'alarmGeneration', plan.generation, 'planFence', plan."leaseFence"
        );
    END IF;

    FOR firing IN
        SELECT id, "expiresAt" AS expires_at, "nextAttemptAt" AS next_attempt_at
        FROM public.serverpod_calendar_alarm_firing
        WHERE "alarmId" = (plan_evidence->>'alarmId')::uuid AND state = 'pending'
        ORDER BY id LIMIT 10001
    LOOP
        audit := handoff_audits->>(firing.id::text);
        IF (audit ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
            RAISE EXCEPTION 'Alarm carry-forward requires an exact no-handoff audit';
        END IF;
        IF firing.expires_at <= clock_timestamp() AT TIME ZONE 'UTC'
            OR firing.next_attempt_at >= firing.expires_at THEN
            RAISE EXCEPTION 'Alarm carry-forward requires firing time remaining';
        END IF;
        evidence := public.serverpod_calendar_read_timezone_alarm_firing_evidence(
            requested_upgrade, admitted_generation, requested_scope, firing.id
        );
        IF evidence->>'transportRequirement' IS DISTINCT FROM 'noLocalHandoffEvidence' THEN
            RAISE EXCEPTION 'Alarm carry-forward has unresolved transport history';
        END IF;

        CASE evidence->>'timingRequirement'
            WHEN 'relativeTriggerProofRequired' THEN
                proof_type := 'relativeAlarmInput';
                capture := public.serverpod_calendar_read_timezone_relative_alarm_inputs(
                    requested_upgrade, admitted_generation, requested_scope, firing.id
                );
            WHEN 'absoluteTriggerProofRequired', 'fixedSnoozeProofRequired' THEN
                IF rebuild THEN
                    RAISE EXCEPTION 'Alarm rebuild cannot replace a pending fixed firing or snooze';
                END IF;
                proof_type := 'fixedAlarmInput';
                capture := public.serverpod_calendar_read_timezone_fixed_alarm_inputs(
                    requested_upgrade, admitted_generation, requested_scope, firing.id
                );
            ELSE RAISE EXCEPTION 'Alarm carry-forward has unresolved firing timing or personal action';
        END CASE;
        SELECT jsonb_object_agg(key, (capture->>(proof_type || 'Json'))::jsonb->'firingEvidence'->key)
        INTO facts FROM unnest(ARRAY[
            'upgradeId', 'generation', 'scopeId', 'scopeRevision', 'preparationRevision', 'deliveryId', 'alarmId',
            'currentArtifact', 'candidateArtifact', 'profile', 'deliveryInputDigest',
            'alarmInputDigest', 'planInputDigest', 'firingInputDigest'
        ]) AS fact(key);
        facts := facts || jsonb_build_object(proof_type || 'Digest', capture->(proof_type || 'Digest'));
        proof_digest := encode(sha256(convert_to(facts::text, 'UTF8')), 'hex');
        IF (proof_type = 'relativeAlarmInput' AND NOT EXISTS (
            SELECT FROM public.serverpod_calendar_timezone_relative_alarm_evidence AS proof
            WHERE proof.upgrade_id = requested_upgrade AND proof.scope_id = requested_scope
                AND proof.delivery_id = firing.id
                AND (proof.outcome = 'unchanged' OR (rebuild AND proof.outcome = 'changed'))
                AND proof.binding_digest = decode(proof_digest, 'hex')
        )) OR (proof_type = 'fixedAlarmInput' AND NOT EXISTS (
            SELECT FROM public.serverpod_calendar_timezone_fixed_alarm_evidence AS proof
            WHERE proof.upgrade_id = requested_upgrade AND proof.scope_id = requested_scope
                AND proof.delivery_id = firing.id AND proof.outcome = 'fixedTimingMatches'
                AND proof.binding_digest = decode(proof_digest, 'hex')
        )) THEN
            RAISE EXCEPTION 'Alarm carry-forward requires current eligible firing proof';
        END IF;
        reviewed_firings := reviewed_firings || jsonb_build_array(jsonb_build_object(
            'firingId', firing.id, 'proofDigest', proof_digest, 'handoffAuditDigest', audit,
            'actionInputDigest', evidence->'actionInputDigest', 'historyDigest', evidence->'historyDigest'
        ));
    END LOOP;
    IF jsonb_array_length(reviewed_firings) IS DISTINCT FROM (plan_evidence->>'pendingFiringCount')::integer
        OR jsonb_array_length(reviewed_firings) <> (SELECT count(*) FROM jsonb_object_keys(handoff_audits)) THEN
        RAISE EXCEPTION 'Alarm carry-forward requires exact pending firing coverage';
    END IF;
    bound := plan_facts || jsonb_build_object('firings', reviewed_firings);
    RETURN bound || jsonb_build_object('carryForwardDigest', encode(sha256(convert_to(bound::text, 'UTF8')), 'hex'));
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_alarm_carry_forward(uuid, bigint, bigint, uuid, jsonb, text)
FROM PUBLIC;


CREATE OR REPLACE FUNCTION public.serverpod_calendar_preflight_timezone_alarm_carry_forward(
    requested_upgrade uuid, admitted_generation bigint, expected_preparation_revision bigint,
    current_release text, current_digest text, current_profile bigint,
    candidate_release text, candidate_digest text, candidate_profile bigint,
    authorized_plans jsonb
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $preflight$
DECLARE
    scope_checkpoint record;
    checked record;
    authority jsonb;
    binding jsonb;
    checked_plans integer := 0;
    checked_firings integer := 0;
    write_rows integer := 0;
    rewrite_bytes bigint := 0;
    write_time timestamp without time zone;
    rebuilds jsonb := '[]'::jsonb;
    changed_scopes bigint[] := ARRAY[]::bigint[];
    rebuild_approval text;
    firing_writes integer;
    next_generation bigint;
    plan_bytes integer;
    firing_bytes integer;
BEGIN
    IF jsonb_typeof(authorized_plans) IS DISTINCT FROM 'object'
        OR octet_length(authorized_plans::text) > 33554432 THEN
        RAISE EXCEPTION 'Invalid alarm activation authority inputs';
    END IF;
    PERFORM public.serverpod_calendar_lock_timezone_activation_inputs(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile,
        candidate_release, candidate_digest, candidate_profile
    );

    write_time := clock_timestamp() AT TIME ZONE 'UTC';
    FOR scope_checkpoint IN
        SELECT prep.scope_id, family.name, checkpoint.inventory_complete, checkpoint.review_required
        FROM public.serverpod_calendar_timezone_scope_preparation AS prep
        CROSS JOIN (VALUES ('alarmPlan'), ('alarmFiring')) AS family(name)
        LEFT JOIN public.serverpod_calendar_timezone_delivery_checkpoint AS checkpoint
            ON checkpoint.upgrade_id = prep.upgrade_id AND checkpoint.scope_id = prep.scope_id
                AND checkpoint.family = family.name
        WHERE prep.upgrade_id = requested_upgrade ORDER BY prep.scope_id, family.name
    LOOP
        IF scope_checkpoint.inventory_complete IS NOT TRUE OR scope_checkpoint.review_required IS DISTINCT FROM (
            SELECT count(*) FROM public.serverpod_calendar_timezone_delivery_work AS work
            WHERE work.upgrade_id = requested_upgrade AND work.scope_id = scope_checkpoint.scope_id
                AND work.family = scope_checkpoint.name
        ) THEN
            RAISE EXCEPTION 'Alarm activation requires complete plan and firing inventories';
        END IF;
    END LOOP;

    FOR checked IN
        SELECT work.scope_id, work.delivery_id, work.classification
        FROM public.serverpod_calendar_timezone_delivery_work AS work
        WHERE work.upgrade_id = requested_upgrade AND work.family = 'alarmPlan'
        ORDER BY work.scope_id, work.delivery_id
    LOOP
        IF checked.classification <> 'alarmPlanRequiresProof' THEN
            RAISE EXCEPTION 'Alarm activation has unresolved plan claims';
        END IF;
        authority := authorized_plans->(checked.delivery_id::text);
        rebuild_approval := authority->>'rebuildApprovalDigest';
        IF (authority->>'hostAuthorityDigest' ~ '^[0-9a-f]{64}$') IS NOT TRUE
            OR authority IS DISTINCT FROM (jsonb_build_object(
                'hostAuthorityDigest', authority->>'hostAuthorityDigest',
                'carryForwardDigest', authority->>'carryForwardDigest',
                'handoffAudits', authority->'handoffAudits'
            ) || (CASE WHEN rebuild_approval IS NULL THEN '{}'::jsonb
                ELSE jsonb_build_object('rebuildApprovalDigest', rebuild_approval) END)) THEN
            RAISE EXCEPTION 'Alarm activation requires exact coordinated plan authority';
        END IF;
        binding := public.serverpod_calendar_read_timezone_alarm_carry_forward(
            requested_upgrade, admitted_generation, checked.scope_id, checked.delivery_id,
            authority->'handoffAudits', rebuild_approval
        );
        IF binding->>'carryForwardDigest' IS DISTINCT FROM authority->>'carryForwardDigest' THEN
            RAISE EXCEPTION 'Alarm activation requires current coordinated plan authority';
        END IF;
        checked_plans := checked_plans + 1;
        checked_firings := checked_firings + jsonb_array_length(binding->'firings');
        IF rebuild_approval IS NOT NULL THEN
            firing_writes := jsonb_array_length(binding->'firings');
            next_generation := (binding->>'alarmGeneration')::bigint + 1;
            plan_bytes := octet_length(jsonb_build_object(
                'generation', next_generation, 'dirty', true, 'nextScanAt', write_time,
                'leaseFence', (binding->>'planFence')::bigint + 1
            )::text);
            firing_bytes := octet_length(jsonb_build_object(
                'state', 'suppressed', 'reason', 'timezoneRebuild',
                'terminalAt', write_time, 'updatedAt', write_time, 'leaseFence', 1
            )::text);
            write_rows := write_rows + 2 + firing_writes;
            rewrite_bytes := rewrite_bytes + octet_length(next_generation::text) + plan_bytes + firing_bytes * firing_writes;
            PERFORM public.serverpod_calendar_check_timezone_activation_write_budget(2 + write_rows, rewrite_bytes);
            rebuilds := rebuilds || jsonb_build_array(binding);
            IF NOT (checked.scope_id = ANY(changed_scopes)) THEN
                changed_scopes := array_append(changed_scopes, checked.scope_id);
            END IF;
        END IF;
    END LOOP;
    IF checked_plans <> (SELECT count(*) FROM jsonb_object_keys(authorized_plans))
        OR checked_firings <> (
            SELECT count(*) FROM public.serverpod_calendar_timezone_delivery_work
            WHERE upgrade_id = requested_upgrade AND family = 'alarmFiring'
        ) THEN
        RAISE EXCEPTION 'Alarm activation requires exact plan and firing coverage';
    END IF;
    RETURN jsonb_build_object(
        'checkedPlans', checked_plans, 'checkedFirings', checked_firings,
        'writeRows', write_rows, 'rewriteBytes', rewrite_bytes
    ) || CASE WHEN write_rows > 0 THEN jsonb_build_object(
        'rebuilds', rebuilds, 'writeTime', write_time, 'changedScopes', changed_scopes
    ) ELSE '{}'::jsonb END;
END;
$preflight$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_preflight_timezone_alarm_carry_forward(
    uuid, bigint, bigint, text, text, bigint, text, text, bigint, jsonb
) FROM PUBLIC;

COMMIT;

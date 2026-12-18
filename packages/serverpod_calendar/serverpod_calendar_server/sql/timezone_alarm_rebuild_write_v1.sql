-- Install after timezone_alarm_carry_forward_v1.sql. Apply only the
-- checked alarm preflight plan in the final owner activation transaction.
BEGIN;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_apply_timezone_alarm_rebuilds(
    requested_upgrade uuid, admitted_generation bigint, plan jsonb
) RETURNS void
LANGUAGE plpgsql SET search_path = pg_catalog
AS $write$
DECLARE
    rebuild jsonb;
    alarm_id uuid;
    old_generation bigint;
    new_generation bigint;
    plan_fence bigint;
    firing_ids uuid[];
    write_time timestamp without time zone := (plan->>'writeTime')::timestamp;
    written integer;
    write_rows integer := 0;
    write_bytes bigint := 0;
BEGIN
    PERFORM id FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 AND mode = 'maintenance' AND "pendingUpgradeId" = requested_upgrade
        AND generation = admitted_generation AND NOT preparation_aborting
    FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Alarm rebuild writes require the pending locked activation';
    END IF;
    PERFORM public.serverpod_calendar_check_timezone_activation_write_budget(
        2 + (plan->>'writeRows')::integer, (plan->>'rewriteBytes')::bigint
    );
    FOR rebuild IN SELECT value FROM jsonb_array_elements(plan->'rebuilds')
    LOOP
        alarm_id := (rebuild->>'alarmId')::uuid;
        old_generation := (rebuild->>'alarmGeneration')::bigint;
        new_generation := old_generation + 1;
        plan_fence := (rebuild->>'planFence')::bigint;
        SELECT ARRAY(SELECT (value->>'firingId')::uuid FROM jsonb_array_elements(rebuild->'firings'))
        INTO firing_ids;

        UPDATE public.serverpod_calendar_alarm AS alarm SET generation = new_generation
        FROM public.serverpod_calendar_scope AS scope
        WHERE alarm.id = alarm_id AND alarm.generation = old_generation AND alarm.armed
            AND scope.id = (rebuild->>'scopeId')::bigint AND scope."scopeKey" = alarm."scopeKey"
            AND old_generation < 9007199254740991 AND write_time IS NOT NULL;
        GET DIAGNOSTICS written = ROW_COUNT;
        IF written <> 1 THEN
            RAISE EXCEPTION 'Alarm rebuild generation write did not match its plan';
        END IF;
        write_rows := write_rows + 1;
        write_bytes := write_bytes + octet_length(new_generation::text);

        UPDATE public.serverpod_calendar_alarm_plan AS alarm_plan
        SET generation = new_generation, dirty = true, "nextScanAt" = write_time, "leaseFence" = plan_fence + 1
        WHERE alarm_plan.id = (rebuild->>'deliveryId')::uuid AND alarm_plan."alarmId" = alarm_id
            AND alarm_plan.generation = old_generation AND alarm_plan."leaseFence" = plan_fence
            AND alarm_plan."leaseUntil" IS NULL AND alarm_plan."leaseOwner" IS NULL
            AND alarm_plan.status = 'ready' AND NOT alarm_plan.dirty AND plan_fence < 9007199254740991;
        GET DIAGNOSTICS written = ROW_COUNT;
        IF written <> 1 THEN
            RAISE EXCEPTION 'Alarm rebuild plan write did not match its plan';
        END IF;
        write_rows := write_rows + 1;
        write_bytes := write_bytes + octet_length(jsonb_build_object(
            'generation', new_generation, 'dirty', true, 'nextScanAt', write_time, 'leaseFence', plan_fence + 1
        )::text);

        UPDATE public.serverpod_calendar_alarm_firing AS firing
        SET state = 'suppressed', reason = 'timezoneRebuild', "terminalAt" = write_time,
            "updatedAt" = write_time, "leaseFence" = 1
        WHERE firing.id = ANY(firing_ids) AND firing."alarmId" = alarm_id
            AND firing.generation = old_generation AND firing.kind = 'automatic' AND firing.state = 'pending'
            AND firing."leaseFence" = 0 AND firing."attemptCount" = 0 AND firing."terminalAt" IS NULL
            AND firing."acceptedAt" IS NULL AND firing."leaseUntil" IS NULL AND firing."leaseOwner" IS NULL;
        GET DIAGNOSTICS written = ROW_COUNT;
        IF written <> cardinality(firing_ids) OR EXISTS (
            SELECT FROM public.serverpod_calendar_alarm_firing AS firing
            WHERE firing."alarmId" = alarm_id AND firing.state = 'pending'
        ) THEN
            RAISE EXCEPTION 'Alarm rebuild firing writes did not match their plan';
        END IF;
        write_rows := write_rows + written;
        write_bytes := write_bytes + written * octet_length(jsonb_build_object(
            'state', 'suppressed', 'reason', 'timezoneRebuild',
            'terminalAt', write_time, 'updatedAt', write_time, 'leaseFence', 1
        )::text);
    END LOOP;
    IF write_rows IS DISTINCT FROM (plan->>'writeRows')::integer
        OR write_bytes IS DISTINCT FROM (plan->>'rewriteBytes')::bigint THEN
        RAISE EXCEPTION 'Alarm rebuild writes differ from their activation plan';
    END IF;
END;
$write$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_apply_timezone_alarm_rebuilds(uuid, bigint, jsonb) FROM PUBLIC;

COMMIT;

-- Apply once as schema owner after timezone_alarm_plan_evidence_v1.sql
-- and timezone_relative_alarm_inputs_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_read_timezone_alarm_plan_inputs(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_plan uuid
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    evidence jsonb;
    plan public.serverpod_calendar_alarm_plan%ROWTYPE;
    alarm public.serverpod_calendar_alarm%ROWTYPE;
    captured jsonb;
BEGIN
    evidence := public.serverpod_calendar_read_timezone_alarm_plan_evidence(
        requested_upgrade, admitted_generation, requested_scope, requested_plan
    );
    IF evidence->>'rebuildRequirement' IS DISTINCT FROM 'candidatePlanProofRequired' THEN
        RAISE EXCEPTION 'Alarm plan timing proof requires a captured ready plan';
    END IF;
    SELECT * INTO STRICT plan FROM public.serverpod_calendar_alarm_plan WHERE id = requested_plan;
    SELECT * INTO STRICT alarm FROM public.serverpod_calendar_alarm WHERE id = plan."alarmId";
    captured := jsonb_build_object(
        'planEvidence', evidence, 'parentKind', alarm."parentKind", 'parentId', alarm."parentId",
        'parent', public.serverpod_calendar_timezone_alarm_parent_input(alarm),
        'definition', alarm.definition, 'planTimingDigest', plan."timingDigest",
        'windowStart', to_char(plan."windowStart", 'YYYY-MM-DD"T"HH24:MI:SS.US"Z"'),
        'windowEnd', to_char(plan."windowEnd", 'YYYY-MM-DD"T"HH24:MI:SS.US"Z"')
    );
    IF octet_length(captured::text) > 1048576 THEN
        RAISE EXCEPTION 'Alarm plan proof input exceeds its byte limit';
    END IF;
    RETURN jsonb_build_object(
        'alarmPlanInputJson', captured::text,
        'alarmPlanInputDigest', encode(sha256(convert_to(captured::text, 'UTF8')), 'hex')
    );
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_alarm_plan_inputs(uuid, bigint, bigint, uuid)
FROM PUBLIC;

COMMIT;

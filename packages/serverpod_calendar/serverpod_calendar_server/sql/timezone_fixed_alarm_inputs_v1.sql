-- Apply once as schema owner after timezone_alarm_firing_evidence_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_read_timezone_fixed_alarm_inputs(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_firing uuid
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    evidence jsonb;
    captured jsonb;
BEGIN
    evidence := public.serverpod_calendar_read_timezone_alarm_firing_evidence(
        requested_upgrade, admitted_generation, requested_scope, requested_firing
    );
    IF coalesce(evidence->>'timingRequirement', '') NOT IN ('fixedSnoozeProofRequired', 'absoluteTriggerProofRequired') THEN
        RAISE EXCEPTION 'Fixed alarm timing proof requires a captured absolute firing or current snooze';
    END IF;
    SELECT jsonb_build_object(
        'firingEvidence', evidence,
        'kind', firing.kind, 'originalKey', firing."originalKey",
        'definition', CASE WHEN firing.kind = 'automatic' THEN alarm.definition END,
        'repeatOrdinal', firing."repeatOrdinal", 'snoozeRevision', firing."snoozeRevision",
        'dueAt', to_char(firing."dueAt", 'YYYY-MM-DD"T"HH24:MI:SS.US"Z"'),
        'expiresAt', to_char(firing."expiresAt", 'YYYY-MM-DD"T"HH24:MI:SS.US"Z"'),
        'actionSnoozeRevision', action."snoozeRevision",
        'actionSnoozeAt', to_char(action."pendingSnoozeAt", 'YYYY-MM-DD"T"HH24:MI:SS.US"Z"')
    ) INTO STRICT captured
    FROM public.serverpod_calendar_alarm_firing AS firing
    JOIN public.serverpod_calendar_alarm AS alarm ON alarm.id = firing."alarmId"
    LEFT JOIN public.serverpod_calendar_alarm_action AS action
        ON action."alarmId" = alarm.id AND action."originalKey" = firing."originalKey"
    WHERE firing.id = requested_firing;
    RETURN jsonb_build_object(
        'fixedAlarmInputJson', captured::text,
        'fixedAlarmInputDigest', encode(sha256(convert_to(captured::text, 'UTF8')), 'hex')
    );
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_fixed_alarm_inputs(uuid, bigint, bigint, uuid)
FROM PUBLIC;

COMMIT;

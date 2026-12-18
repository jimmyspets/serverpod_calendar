-- Apply once as schema owner after timezone_alarm_firing_evidence_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_timezone_alarm_parent_input(
    alarm public.serverpod_calendar_alarm
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $parent$
DECLARE
    parent_input jsonb;
BEGIN
    IF alarm."parentKind" = 'event' THEN
        SELECT jsonb_build_object('revision', source.revision, 'content', data.content,
            'overrides', data."timingOverrides")
        INTO parent_input
        FROM public.serverpod_calendar_event AS source
        JOIN public.serverpod_calendar_event_data AS data
            ON data."eventId" = source.id AND data."calendarId" = source."calendarId"
        JOIN public.serverpod_calendar_identity AS calendar ON calendar.id = source."calendarId"
        WHERE source.id = alarm."parentId" AND source."calendarId" = alarm."calendarId"
            AND calendar."scopeKey" = alarm."scopeKey" AND calendar."deletedAt" IS NULL
            AND source."deletedAt" IS NULL;
    ELSE
        SELECT jsonb_build_object('revision', source.revision, 'content', data.content,
            'progress', data.progress, 'cancelledFrom', data."cancelledFrom",
            'sourceState', data."sourceState", 'protocolUid', data."protocolUid",
            'protocolVersion', CASE WHEN data."sourceState" IS NOT NULL THEN data."protocolVersion" END,
            'occurrences', (
                WITH rows AS MATERIALIZED (
                    SELECT occurrence."originalKey" AS original_key, to_jsonb(occurrence) AS value
                    FROM public.serverpod_calendar_task_occurrence AS occurrence
                    WHERE occurrence."taskId" = source.id
                    ORDER BY occurrence."originalKey" LIMIT 1001
                )
                SELECT CASE WHEN count(*) <= 1000 AND coalesce(sum(octet_length(value::text)), 0) <= 1048576
                    THEN (SELECT coalesce(jsonb_agg(value ORDER BY original_key), '[]'::jsonb) FROM rows)
                END FROM rows
            ))
        INTO parent_input
        FROM public.serverpod_calendar_task AS source
        JOIN public.serverpod_calendar_task_data AS data
            ON data."taskId" = source.id AND data."calendarId" = source."calendarId"
        JOIN public.serverpod_calendar_identity AS calendar ON calendar.id = source."calendarId"
        WHERE source.id = alarm."parentId" AND source."calendarId" = alarm."calendarId"
            AND calendar."scopeKey" = alarm."scopeKey" AND calendar."deletedAt" IS NULL
            AND source."deletedAt" IS NULL;
    END IF;
    RETURN parent_input;
END;
$parent$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_timezone_alarm_parent_input(public.serverpod_calendar_alarm) FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_read_timezone_relative_alarm_inputs(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_firing uuid
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    evidence jsonb;
    firing public.serverpod_calendar_alarm_firing%ROWTYPE;
    alarm public.serverpod_calendar_alarm%ROWTYPE;
    parent_input jsonb;
    captured jsonb;
BEGIN
    evidence := public.serverpod_calendar_read_timezone_alarm_firing_evidence(
        requested_upgrade, admitted_generation, requested_scope, requested_firing
    );
    IF evidence->>'timingRequirement' IS DISTINCT FROM 'relativeTriggerProofRequired' THEN
        RAISE EXCEPTION 'Relative timing proof requires a captured relative alarm firing';
    END IF;
    SELECT * INTO STRICT firing FROM public.serverpod_calendar_alarm_firing WHERE id = requested_firing;
    SELECT * INTO STRICT alarm FROM public.serverpod_calendar_alarm WHERE id = firing."alarmId";

    parent_input := public.serverpod_calendar_timezone_alarm_parent_input(alarm);
    captured := jsonb_build_object(
        'firingEvidence', evidence, 'parentKind', alarm."parentKind", 'parentId', alarm."parentId",
        'parent', parent_input, 'definition', alarm.definition,
        'planTimingDigest', (SELECT "timingDigest" FROM public.serverpod_calendar_alarm_plan
            WHERE "alarmId" = alarm.id AND "scopeKey" = alarm."scopeKey"),
        'originalKey', firing."originalKey", 'repeatOrdinal', firing."repeatOrdinal",
        'snoozeRevision', firing."snoozeRevision",
        'dueAt', to_char(firing."dueAt", 'YYYY-MM-DD"T"HH24:MI:SS.US"Z"')
    );
    IF octet_length(captured::text) > 1048576 THEN
        RAISE EXCEPTION 'Relative alarm proof input exceeds its byte limit';
    END IF;
    RETURN jsonb_build_object(
        'relativeAlarmInputJson', captured::text,
        'relativeAlarmInputDigest', encode(sha256(convert_to(captured::text, 'UTF8')), 'hex')
    );
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_relative_alarm_inputs(uuid, bigint, bigint, uuid)
FROM PUBLIC;

COMMIT;

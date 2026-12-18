-- Apply once as schema owner after timezone_task_rule_inventory_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_read_timezone_retained_source(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_family text, requested_source uuid
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    activation public.serverpod_calendar_timezone_activation%ROWTYPE;
    prep public.serverpod_calendar_timezone_scope_preparation%ROWTYPE;
    scope_key text;
    expected_revision bigint;
    captured_row jsonb;
    snapshot jsonb;
    capture jsonb;
BEGIN
    IF requested_upgrade IS NULL OR requested_source IS NULL OR requested_scope IS NULL
        OR requested_scope <= 0 OR requested_family IS NULL
        OR requested_family NOT IN ('event', 'task', 'availability')
    THEN
        RAISE EXCEPTION 'Invalid retained source proof parameters';
    END IF;
    SELECT * INTO activation
    FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR SHARE;
    IF NOT FOUND OR activation.mode <> 'maintenance' OR activation.preparation_aborting
        OR activation.generation IS DISTINCT FROM admitted_generation
        OR activation."pendingUpgradeId" IS DISTINCT FROM requested_upgrade
        OR activation."candidateCalculationProfile" IS DISTINCT FROM activation."activeCalculationProfile"
    THEN
        RAISE EXCEPTION 'Retained source proof requires the matching closed activation gate';
    END IF;
    SELECT * INTO prep FROM public.serverpod_calendar_timezone_scope_preparation
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope;
    IF NOT FOUND OR NOT prep.event_scan_complete OR (
        requested_family <> 'event' AND NOT EXISTS (
            SELECT FROM public.serverpod_calendar_timezone_source_checkpoint
            WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
                AND family = requested_family AND inventory_complete
        )
    ) THEN
        RAISE EXCEPTION 'Retained source proof requires a completed source inventory';
    END IF;
    SELECT "scopeKey" INTO scope_key FROM public.serverpod_calendar_scope
    WHERE id = requested_scope AND revision = prep.captured_revision FOR SHARE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Retained source proof scope revision changed';
    END IF;

    CASE requested_family
        WHEN 'event' THEN
            SELECT event_revision INTO expected_revision
            FROM public.serverpod_calendar_timezone_event_work
            WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
                AND event_id = requested_source AND 'retainedSource' = ANY(required_proofs);
        ELSE
            SELECT source_revision INTO expected_revision
            FROM public.serverpod_calendar_timezone_source_work
            WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
                AND family = requested_family AND source_id = requested_source
                AND 'retainedSource' = ANY(required_proofs);
    END CASE;
    IF expected_revision IS NULL THEN
        RAISE EXCEPTION 'Source does not belong to the retained source inventory';
    END IF;

    -- This capture contains private canonical input. It is returned only to
    -- the owner tool and is never copied into preparation tables.
    CASE requested_family
        WHEN 'event' THEN
            SELECT to_jsonb(data) INTO captured_row
            FROM public.serverpod_calendar_event AS source
            JOIN public.serverpod_calendar_event_data AS data
                ON data."eventId" = source.id AND data."calendarId" = source."calendarId"
            JOIN public.serverpod_calendar_identity AS calendar ON calendar.id = source."calendarId"
            WHERE source.id = requested_source AND source.revision = expected_revision
                AND source."deletedAt" IS NULL AND calendar."deletedAt" IS NULL
                AND calendar."scopeKey" = scope_key;
        WHEN 'task' THEN
            SELECT to_jsonb(data) INTO captured_row
            FROM public.serverpod_calendar_task AS source
            JOIN public.serverpod_calendar_task_data AS data
                ON data."taskId" = source.id AND data."calendarId" = source."calendarId"
            JOIN public.serverpod_calendar_identity AS calendar ON calendar.id = source."calendarId"
            WHERE source.id = requested_source AND source.revision = expected_revision
                AND source."deletedAt" IS NULL AND calendar."deletedAt" IS NULL
                AND calendar."scopeKey" = scope_key;
        ELSE
            SELECT to_jsonb(data) INTO captured_row
            FROM public.serverpod_calendar_availability AS source
            JOIN public.serverpod_calendar_availability_data AS data
                ON data."availabilityId" = source.id AND data."calendarId" = source."calendarId"
            JOIN public.serverpod_calendar_identity AS calendar ON calendar.id = source."calendarId"
            WHERE source.id = requested_source AND source.revision = expected_revision
                AND source."deletedAt" IS NULL AND calendar."deletedAt" IS NULL
                AND calendar."scopeKey" = scope_key;
    END CASE;
    IF captured_row IS NULL THEN
        RAISE EXCEPTION 'Retained source revision changed or could not be read';
    END IF;

    snapshot := jsonb_build_object(
        'family', requested_family, 'sourceId', requested_source,
        'sourceRevision', expected_revision, 'row', captured_row
    );
    IF requested_family = 'task' THEN
        snapshot := snapshot || jsonb_build_object('hasOccurrenceOrHistory',
            EXISTS (SELECT FROM public.serverpod_calendar_task_occurrence WHERE "taskId" = requested_source)
            OR EXISTS (SELECT FROM public.serverpod_calendar_task_history WHERE "taskId" = requested_source)
        );
    END IF;
    capture := jsonb_build_object(
        'upgradeId', requested_upgrade, 'generation', admitted_generation, 'scopeId', requested_scope,
        'scopeRevision', prep.captured_revision, 'preparationRevision', activation.preparation_revision,
        'currentArtifact', jsonb_build_object('iana', activation."activeIanaRelease",
                                             'sha256', activation."activeArtifactDigest"),
        'candidateArtifact', jsonb_build_object('iana', activation."candidateIanaRelease",
                                               'sha256', activation."candidateArtifactDigest"),
        'profile', activation."activeCalculationProfile",
        'snapshotJson', snapshot::text,
        'inputDigest', encode(sha256(convert_to(snapshot::text, 'UTF8')), 'hex')
    );
    IF octet_length(capture::text) > 8388608 THEN
        RAISE EXCEPTION 'Retained source capture exceeds its byte limit';
    END IF;
    RETURN capture;
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_retained_source(uuid, bigint, bigint, text, uuid)
FROM PUBLIC;

COMMIT;

-- Install after the timezone delivery inventory.
BEGIN;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_organizer_refresh(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid,
    interrupted boolean
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $read$
DECLARE
    page jsonb;
    transport jsonb;
    captured_digest text;
    source record;
    current_time_utc timestamp without time zone := clock_timestamp() AT TIME ZONE 'UTC';
    binding jsonb;
BEGIN
    IF interrupted THEN
        transport := public.serverpod_calendar_read_timezone_followup_attempts(
            requested_upgrade, admitted_generation, requested_scope, 'organizerRefresh', requested_delivery
        );
    END IF;
    page := public.serverpod_calendar_read_timezone_delivery_inventory(
        requested_upgrade, admitted_generation, requested_scope, 'organizerRefresh', NULL, 1, requested_delivery
    );
    SELECT encode(work.input_digest, 'hex') INTO STRICT captured_digest
    FROM public.serverpod_calendar_timezone_delivery_work AS work
    JOIN public.serverpod_calendar_timezone_delivery_checkpoint AS checkpoint USING (upgrade_id, scope_id, family)
    WHERE work.upgrade_id = requested_upgrade AND work.scope_id = requested_scope
        AND work.family = 'organizerRefresh' AND work.delivery_id = requested_delivery
        AND work.classification = CASE WHEN interrupted THEN 'claimRequiresReview' ELSE 'pendingRequiresProof' END AND checkpoint.inventory_complete;
    IF page #>> '{items,0,inputDigest}' IS DISTINCT FROM captured_digest THEN
        RAISE EXCEPTION 'Organizer REFRESH resend observation changed';
    END IF;
    SELECT
        resend."publicationId" AS publication_id,
        encode(sha256(convert_to(publication."protocolUid", 'UTF8')), 'hex') AS uid_digest,
        COALESCE(resend."instancePayload", publication.payload) AS wire,
        COALESCE(resend."instancePayloadDigest", publication."payloadDigest") AS wire_digest,
        request."originalStart" IS NOT NULL AS detached,
        publication.payload AS publication_wire,
        event.id AS event_id, event.revision AS event_revision,
        calendar.id AS calendar_id, calendar.revision AS calendar_revision,
        encode(sha256(convert_to(jsonb_build_array(
            to_jsonb(resend), to_jsonb(request), to_jsonb(publication), to_jsonb(meeting),
            to_jsonb(event), to_jsonb(data), to_jsonb(calendar)
        )::text, 'UTF8')), 'hex') AS source_digest
    INTO source
    FROM public.serverpod_calendar_refresh_resend AS resend
    JOIN public.serverpod_calendar_refresh_request AS request
        ON request.id = resend."requestId" AND request."scopeKey" = resend."scopeKey"
        AND request."meetingId" = resend."meetingId" AND request."attendeeAddress" = resend."recipientAddress"
    JOIN public.serverpod_calendar_scheduling_meeting AS meeting
        ON meeting.id = resend."meetingId" AND meeting."scopeKey" = resend."scopeKey"
        AND meeting.generation = resend.generation AND meeting."latestPublicationId" = resend."publicationId"
    JOIN public.serverpod_calendar_scheduling_publication AS publication
        ON publication.id = resend."publicationId" AND publication."meetingId" = meeting.id
        AND publication."scopeKey" = resend."scopeKey" AND publication.generation = resend.generation
        AND publication."payloadDigest" = resend."payloadDigest"
    JOIN public.serverpod_calendar_event AS event
        ON event.id = meeting."eventId" AND event."calendarId" = meeting."calendarId"
    JOIN public.serverpod_calendar_event_data AS data ON data."eventId" = event.id
    JOIN public.serverpod_calendar_identity AS calendar
        ON calendar.id = meeting."calendarId" AND calendar."scopeKey" = meeting."scopeKey"
    WHERE resend.id = requested_delivery AND resend."terminalAt" IS NULL
        AND (interrupted OR (resend.state = 'pending' AND resend."attemptCount" = 0
            AND resend."leaseToken" IS NULL AND resend."leaseUntil" IS NULL))
        AND resend."nextAttemptAt" < resend."expiresAt" AND resend."expiresAt" > current_time_utc
        AND meeting.purpose = 'invitation' AND publication.method = 'REQUEST'
        AND calendar."deletedAt" IS NULL AND event."deletedAt" IS NULL
        AND (
            request."originalStart" IS NULL AND resend."instancePayload" IS NULL AND resend."instancePayloadDigest" IS NULL
            OR request."originalStart" IS NOT NULL AND resend."instancePayload" IS NOT NULL
                AND resend."instancePayloadDigest" ~ '^[0-9a-f]{64}$'
        )
        AND octet_length(publication.payload) BETWEEN 1 AND 524288
        AND octet_length(publication.snapshot) <= 524288 AND octet_length(publication.projection) <= 524288
        AND coalesce(octet_length(resend."instancePayload"), 0) <= 524288
        AND (interrupted OR NOT EXISTS (
            SELECT FROM public.serverpod_calendar_refresh_attempt AS attempt WHERE attempt."resendId" = resend.id
        ));
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Organizer REFRESH requires a current never-attempted resend';
    END IF;
    IF source.wire_digest IS DISTINCT FROM encode(sha256(convert_to(source.wire, 'UTF8')), 'hex') THEN
        RAISE EXCEPTION 'Organizer REFRESH resend packet digest mismatch';
    END IF;
    binding := (page - ARRAY['items', 'afterDelivery', 'nextAfter']) || jsonb_build_object(
        'deliveryId', requested_delivery, 'inventoryDigest', captured_digest,
        'publicationId', source.publication_id, 'uidDigest', source.uid_digest, 'wireDigest', source.wire_digest,
        'eventId', source.event_id, 'eventRevision', source.event_revision,
        'calendarId', source.calendar_id, 'calendarRevision', source.calendar_revision,
        'detached', source.detached, 'sourceDigest', source.source_digest
    );
    IF interrupted THEN
        binding := binding || jsonb_build_object('transportInputDigest', transport->'inputDigest',
            'attemptCount', transport #> '{facts,attemptCount}', 'zones', '[]'::jsonb);
        RETURN jsonb_build_object(
            'facts', binding, 'inputDigest', encode(sha256(convert_to(binding::text, 'UTF8')), 'hex'),
            'payload', source.wire, 'wires', jsonb_build_array(source.publication_wire, source.wire)
        );
    END IF;
    RETURN jsonb_build_object(
        'factsJson', binding::text, 'inputDigest', encode(sha256(convert_to(binding::text, 'UTF8')), 'hex'), 'payload', source.wire
    );
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_organizer_refresh(uuid, bigint, bigint, uuid, boolean)
FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_organizer_refresh(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid
) RETURNS jsonb
LANGUAGE sql SET search_path = pg_catalog
AS $ordinary$
    SELECT public.serverpod_calendar_read_timezone_organizer_refresh(requested_upgrade, admitted_generation, requested_scope, requested_delivery, false);
$ordinary$;
REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_organizer_refresh(uuid, bigint, bigint, uuid)
FROM PUBLIC;

COMMIT;

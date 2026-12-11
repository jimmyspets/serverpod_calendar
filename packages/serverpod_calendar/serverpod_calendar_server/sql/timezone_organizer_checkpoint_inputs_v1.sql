-- Apply once as schema owner after timezone_organizer_delivery_evidence_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_read_timezone_organizer_checkpoint(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    evidence jsonb;
    captured jsonb;
BEGIN
    evidence := public.serverpod_calendar_read_timezone_organizer_delivery_evidence(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    IF evidence->>'sourceRequirement' IS DISTINCT FROM 'publicationProjectionRequired' THEN
        RAISE EXCEPTION 'Organizer checkpoint proof requires a captured current publication';
    END IF;
    SELECT jsonb_build_object(
        'deliveryEvidence', evidence,
        'purpose', meeting.purpose, 'eventId', meeting."eventId", 'calendarId', meeting."calendarId",
        'organizerAddress', meeting."organizerAddress",
        'publication', to_jsonb(publication) || jsonb_build_object(
            'stamp', to_char(publication.stamp, 'YYYY-MM-DD"T"HH24:MI:SS.US"Z"'),
            'createdAt', to_char(publication."createdAt", 'YYYY-MM-DD"T"HH24:MI:SS.US"Z"'),
            'expiresAt', to_char(publication."expiresAt", 'YYYY-MM-DD"T"HH24:MI:SS.US"Z"')
        )
    ) INTO STRICT captured
    FROM public.serverpod_calendar_scheduling_delivery AS delivery
    JOIN public.serverpod_calendar_scheduling_publication AS publication
        ON publication.id = delivery."publicationId" AND publication."scopeKey" = delivery."scopeKey"
    JOIN public.serverpod_calendar_scheduling_meeting AS meeting
        ON meeting.id = publication."meetingId" AND meeting."scopeKey" = delivery."scopeKey"
    WHERE delivery.id = requested_delivery;
    IF octet_length(captured::text) > 3145728 THEN
        RAISE EXCEPTION 'Organizer checkpoint input exceeds its byte limit';
    END IF;
    RETURN jsonb_build_object(
        'checkpointInputJson', captured::text,
        'checkpointInputDigest', encode(sha256(convert_to(captured::text, 'UTF8')), 'hex')
    );
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_organizer_checkpoint(uuid, bigint, bigint, uuid)
FROM PUBLIC;

COMMIT;

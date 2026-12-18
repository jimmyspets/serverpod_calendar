-- Apply once as schema owner after timezone_organizer_delivery_evidence_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_read_timezone_organizer_wire(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    evidence jsonb;
    publication public.serverpod_calendar_scheduling_publication%ROWTYPE;
    captured jsonb;
BEGIN
    evidence := public.serverpod_calendar_read_timezone_organizer_delivery_evidence(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    IF evidence->>'sourceRequirement' IS DISTINCT FROM 'publicationProjectionRequired' THEN
        RAISE EXCEPTION 'Organizer wire proof requires a captured current publication';
    END IF;
    SELECT publication_row.* INTO publication
    FROM public.serverpod_calendar_scheduling_delivery AS delivery
    JOIN public.serverpod_calendar_scheduling_publication AS publication_row
        ON publication_row.id = delivery."publicationId" AND publication_row."scopeKey" = delivery."scopeKey"
    WHERE delivery.id = requested_delivery;
    captured := jsonb_build_object(
        'deliveryEvidence', evidence, 'publicationId', publication.id,
        'method', publication.method, 'uid', publication."protocolUid",
        'payloadDigest', publication."payloadDigest", 'payload', publication.payload
    );
    IF octet_length(captured::text) > 1052672 THEN
        RAISE EXCEPTION 'Organizer wire proof input exceeds its byte limit';
    END IF;
    RETURN jsonb_build_object(
        'wireInputJson', captured::text,
        'wireInputDigest', encode(sha256(convert_to(captured::text, 'UTF8')), 'hex')
    );
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_organizer_wire(uuid, bigint, bigint, uuid)
FROM PUBLIC;

COMMIT;

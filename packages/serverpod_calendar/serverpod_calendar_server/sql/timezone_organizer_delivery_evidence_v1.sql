-- Apply once as schema owner after timezone_delivery_checkpoint_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_read_timezone_organizer_delivery_evidence(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    page jsonb;
    observed jsonb;
    work_digest text;
    delivery public.serverpod_calendar_scheduling_delivery%ROWTYPE;
    publication public.serverpod_calendar_scheduling_publication%ROWTYPE;
    meeting public.serverpod_calendar_scheduling_meeting%ROWTYPE;
    attempt_rows jsonb;
    observed_count integer;
    source_requirement text;
    command_digest text;
BEGIN
    IF requested_delivery IS NULL THEN
        RAISE EXCEPTION 'Invalid organizer delivery evidence identity';
    END IF;
    page := public.serverpod_calendar_read_timezone_delivery_inventory(
        requested_upgrade, admitted_generation, requested_scope, 'organizerScheduling', NULL, 1, requested_delivery
    );
    SELECT encode(work.input_digest, 'hex') INTO work_digest
    FROM public.serverpod_calendar_timezone_delivery_work AS work
    JOIN public.serverpod_calendar_timezone_delivery_checkpoint AS checkpoint
        USING (upgrade_id, scope_id, family)
    WHERE work.upgrade_id = requested_upgrade AND work.scope_id = requested_scope
        AND work.family = 'organizerScheduling' AND work.delivery_id = requested_delivery
        AND checkpoint.inventory_complete;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Organizer delivery evidence requires captured unresolved work in a completed inventory';
    END IF;
    observed := page->'items'->0;
    IF observed->>'inputDigest' IS DISTINCT FROM work_digest THEN
        RAISE EXCEPTION 'Captured organizer delivery observation changed';
    END IF;

    SELECT * INTO delivery FROM public.serverpod_calendar_scheduling_delivery WHERE id = requested_delivery;
    SELECT * INTO publication FROM public.serverpod_calendar_scheduling_publication
    WHERE id = delivery."publicationId" AND "scopeKey" = delivery."scopeKey";
    SELECT * INTO meeting FROM public.serverpod_calendar_scheduling_meeting
    WHERE id = publication."meetingId" AND "scopeKey" = delivery."scopeKey";
    source_requirement := CASE
        WHEN publication.id IS NULL OR meeting.id IS NULL
            OR publication."completedAt" IS NOT NULL
            OR meeting."latestPublicationId" IS DISTINCT FROM publication.id
            OR meeting.generation IS DISTINCT FROM publication.generation
            OR NOT (
                meeting.purpose = 'invitation' AND publication.method IN ('REQUEST', 'CANCEL')
                OR meeting.purpose = 'informationPublication' AND publication.method IN ('PUBLISH', 'CANCEL')
            )
            OR publication."payloadDigest" !~ '^[0-9a-f]{64}$' THEN 'publicationUnavailable'
        WHEN octet_length(publication.payload) > 524288 THEN 'payloadLimit'
        WHEN octet_length(publication.snapshot) > 524288
            OR octet_length(publication.projection) > 524288
            OR octet_length(publication.recipients::text) > 524288
            THEN 'checkpointLimit'
        WHEN encode(sha256(convert_to(publication.payload, 'UTF8')), 'hex') <> publication."payloadDigest"
            THEN 'publicationUnavailable'
        ELSE 'publicationProjectionRequired' END;

    IF source_requirement = 'publicationProjectionRequired' THEN
        command_digest := encode(sha256(convert_to(jsonb_build_array(
            publication.id, publication.generation, publication.method, publication."payloadDigest",
            publication."eventRevision", publication."expiresAt", publication."protocolUid",
            publication.sequence, publication.stamp, publication.snapshot, publication.projection,
            publication.recipients::jsonb,
            meeting.id, meeting.revision, meeting.purpose, meeting."calendarId", meeting."eventId",
            meeting."organizerAddress", meeting."authorityRef",
            delivery."deliveryKey", delivery."recipientAddress", delivery."routeRef"
        )::text, 'UTF8')), 'hex');
    END IF;

    SELECT count(*), jsonb_agg(jsonb_build_object(
        'number', attempt_number,
        'fence', fence,
        'outcome', CASE WHEN outcome IN (
            'started', 'uncertain', 'notSubmitted', 'accepted', 'transientFailure', 'permanentFailure'
        ) THEN outcome END,
        'finished', finished,
        'hasReceipt', has_receipt
    ) ORDER BY attempt_number)
    INTO observed_count, attempt_rows
    FROM (
        SELECT "attemptNumber" AS attempt_number, "leaseFence" AS fence, outcome,
            "finishedAt" IS NOT NULL AS finished, "adapterReceipt" IS NOT NULL AS has_receipt
        FROM public.serverpod_calendar_scheduling_attempt
        WHERE "deliveryId" = requested_delivery
        ORDER BY "attemptNumber" LIMIT 33
    ) AS bounded;

    RETURN (page - ARRAY['items', 'afterDelivery', 'nextAfter']) || jsonb_build_object(
        'deliveryId', requested_delivery,
        'deliveryInputDigest', work_digest,
        'commandInputDigest', command_digest,
        'sourceRequirement', source_requirement,
        'transportRequirement', CASE WHEN observed_count > 32 THEN 'attemptLimit'
            WHEN observed_count > 0 OR observed->>'classification' <> 'pendingRequiresProof' THEN 'requiresReview'
            ELSE 'unattempted' END,
        'observedAttempts', CASE WHEN observed_count <= 32 THEN observed_count END,
        'attemptDigest', CASE WHEN observed_count <= 32 THEN
            encode(sha256(convert_to(coalesce(attempt_rows, '[]'::jsonb)::text, 'UTF8')), 'hex') END
    );
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_organizer_delivery_evidence(uuid, bigint, bigint, uuid)
FROM PUBLIC;

COMMIT;

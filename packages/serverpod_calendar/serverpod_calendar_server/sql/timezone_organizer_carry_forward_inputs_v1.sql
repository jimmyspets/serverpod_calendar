-- Apply as schema owner after timezone_organizer_wire_results_v1.sql
-- and timezone_organizer_checkpoint_results_v1.sql.
BEGIN;

DROP FUNCTION IF EXISTS public.serverpod_calendar_read_timezone_organizer_carry_forward(uuid, bigint, bigint, uuid);

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_organizer_carry_forward(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_delivery uuid, retry_limit integer DEFAULT NULL, retry_audit text DEFAULT NULL
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    observed jsonb;
    wire_capture jsonb;
    checkpoint_capture jsonb;
    checkpoint jsonb;
    evidence jsonb;
    facts jsonb;
    current_source record;
    wire_proof public.serverpod_calendar_timezone_organizer_wire_evidence%ROWTYPE;
    checkpoint_proof public.serverpod_calendar_timezone_organizer_checkpoint_evidence%ROWTYPE;
    expected_wire_hash bytea;
    expected_checkpoint_hash bytea;
    binding jsonb;
    transport jsonb;
BEGIN
    IF (retry_limit IS NULL) <> (retry_audit IS NULL) THEN
        RAISE EXCEPTION 'Organizer carry-forward requires both retry audit and limit';
    END IF;
    IF retry_limit IS NOT NULL THEN
        transport := public.serverpod_calendar_check_timezone_organizer_transport(
            requested_upgrade, admitted_generation, requested_scope, requested_delivery, retry_audit, retry_limit
        );
    END IF;
    observed := public.serverpod_calendar_read_timezone_organizer_delivery_evidence(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    IF transport IS NULL AND (observed->>'transportRequirement' IS DISTINCT FROM 'unattempted'
        OR observed->'observedAttempts' IS DISTINCT FROM '0'::jsonb)
    THEN
        RAISE EXCEPTION 'Organizer carry-forward requires an unattempted delivery';
    END IF;
    IF observed->>'sourceRequirement' IS DISTINCT FROM 'publicationProjectionRequired' THEN
        RAISE EXCEPTION 'Organizer carry-forward requires a current publication';
    END IF;

    SELECT delivery.id AS delivery_id, delivery."nextAttemptAt" AS next_attempt,
        publication.id AS publication_id, publication."expiresAt" AS expires_at,
        publication."payloadDigest" AS payload_digest, publication.method,
        meeting.id AS meeting_id, meeting.purpose,
        event.id AS event_id, event.revision AS event_revision,
        calendar.id AS calendar_id, calendar.revision AS calendar_revision
    INTO current_source
    FROM public.serverpod_calendar_scheduling_delivery AS delivery
    JOIN public.serverpod_calendar_scheduling_publication AS publication
        ON publication.id = delivery."publicationId" AND publication."scopeKey" = delivery."scopeKey"
    JOIN public.serverpod_calendar_scheduling_meeting AS meeting
        ON meeting.id = publication."meetingId" AND meeting."scopeKey" = delivery."scopeKey"
        AND meeting."latestPublicationId" = publication.id AND meeting.generation = publication.generation
    JOIN public.serverpod_calendar_event AS event
        ON event.id = meeting."eventId" AND event."calendarId" = meeting."calendarId"
    JOIN public.serverpod_calendar_identity AS calendar
        ON calendar.id = meeting."calendarId" AND calendar."scopeKey" = meeting."scopeKey"
    WHERE delivery.id = requested_delivery AND (
        transport IS NOT NULL OR (
            delivery.state = 'pending' AND delivery."attemptCount" = 0 AND delivery."leaseFence" = 0
            AND delivery."leaseOwner" IS NULL AND delivery."leaseToken" IS NULL AND delivery."leaseUntil" IS NULL
        )
    ) AND delivery."terminalAt" IS NULL
        AND event."deletedAt" IS NULL AND calendar."deletedAt" IS NULL;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Organizer carry-forward requires an unclaimed delivery and current source';
    END IF;
    IF current_source.expires_at <= clock_timestamp() AT TIME ZONE 'UTC'
        OR current_source.next_attempt >= current_source.expires_at
    THEN
        RAISE EXCEPTION 'Organizer carry-forward requires a delivery with time remaining';
    END IF;

    wire_capture := public.serverpod_calendar_read_timezone_organizer_wire(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    checkpoint_capture := public.serverpod_calendar_read_timezone_organizer_checkpoint(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    checkpoint := (checkpoint_capture->>'checkpointInputJson')::jsonb;
    evidence := checkpoint->'deliveryEvidence';
    IF evidence IS DISTINCT FROM observed THEN
        RAISE EXCEPTION 'Organizer carry-forward delivery evidence changed';
    END IF;

    SELECT jsonb_object_agg(key, observed->key) INTO facts
    FROM unnest(ARRAY[
        'upgradeId', 'generation', 'scopeId', 'scopeRevision', 'preparationRevision', 'deliveryId',
        'currentArtifact', 'candidateArtifact', 'profile', 'deliveryInputDigest', 'commandInputDigest'
    ]) AS fact(key);
    facts := facts || jsonb_build_object(
        'publicationId', current_source.publication_id, 'payloadDigest', current_source.payload_digest
    );
    expected_wire_hash := sha256(convert_to((facts || jsonb_build_object(
        'wireInputDigest', wire_capture->'wireInputDigest'
    ))::text, 'UTF8'));
    expected_checkpoint_hash := sha256(convert_to((facts || jsonb_build_object(
        'checkpointInputDigest', checkpoint_capture->'checkpointInputDigest'
    ))::text, 'UTF8'));

    SELECT * INTO wire_proof FROM public.serverpod_calendar_timezone_organizer_wire_evidence
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope AND delivery_id = requested_delivery;
    SELECT * INTO checkpoint_proof FROM public.serverpod_calendar_timezone_organizer_checkpoint_evidence
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope AND delivery_id = requested_delivery;
    IF wire_proof.outcome IS DISTINCT FROM 'wireEquivalent'
        OR checkpoint_proof.outcome IS DISTINCT FROM 'pairedValid'
        OR wire_proof.binding_digest IS DISTINCT FROM expected_wire_hash
        OR checkpoint_proof.binding_digest IS DISTINCT FROM expected_checkpoint_hash
    THEN
        RAISE EXCEPTION 'Organizer carry-forward requires current equivalent wire and paired checkpoint proofs';
    END IF;

    binding := facts || jsonb_build_object(
        'attemptDigest', observed->'attemptDigest',
        'wireBindingDigest', encode(expected_wire_hash, 'hex'),
        'checkpointBindingDigest', encode(expected_checkpoint_hash, 'hex'),
        'wireResult', wire_proof.evidence, 'checkpointResult', checkpoint_proof.evidence,
        'meetingId', current_source.meeting_id, 'method', current_source.method,
        'purpose', current_source.purpose, 'eventId', current_source.event_id,
        'eventRevision', current_source.event_revision, 'calendarId', current_source.calendar_id,
        'calendarRevision', current_source.calendar_revision, 'nextAttemptAt', current_source.next_attempt
    );
    IF transport IS NOT NULL THEN
        binding := binding || jsonb_build_object('transport', transport, 'retryLimit', retry_limit);
    END IF;
    RETURN binding || jsonb_build_object('carryForwardDigest', encode(sha256(convert_to(binding::text, 'UTF8')), 'hex'));
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_organizer_carry_forward(uuid, bigint, bigint, uuid, integer, text)
FROM PUBLIC;

COMMIT;

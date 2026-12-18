-- Install after the organizer wire results and carry-forward stage.
BEGIN;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_organizer_withdrawal(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid, handoff_audit text
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $read$
DECLARE
    captured jsonb;
    inputs jsonb;
    observed jsonb;
    facts jsonb;
    source record;
    sibling public.serverpod_calendar_scheduling_delivery%ROWTYPE;
    roster text[];
    seen text[] := ARRAY[]::text[];
    sibling_digests jsonb := '[]'::jsonb;
    binding jsonb;
BEGIN
    IF (handoff_audit ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
        RAISE EXCEPTION 'Organizer withdrawal requires a verified no-handoff audit';
    END IF;
    captured := public.serverpod_calendar_read_timezone_organizer_wire(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    inputs := (captured->>'wireInputJson')::jsonb;
    observed := inputs->'deliveryEvidence';
    IF observed->>'transportRequirement' IS DISTINCT FROM 'unattempted'
        OR observed->'observedAttempts' IS DISTINCT FROM '0'::jsonb
    THEN
        RAISE EXCEPTION 'Organizer withdrawal requires a never-attempted delivery';
    END IF;
    SELECT publication.id AS publication_id, publication."scopeKey" AS scope_key,
        publication.recipients::jsonb AS recipients, meeting.id AS meeting_id,
        event.id AS event_id, event.revision AS event_revision,
        calendar.id AS calendar_id, calendar.revision AS calendar_revision
    INTO source
    FROM public.serverpod_calendar_scheduling_delivery AS delivery
    JOIN public.serverpod_calendar_scheduling_publication AS publication
        ON publication.id = delivery."publicationId" AND publication."scopeKey" = delivery."scopeKey"
    JOIN public.serverpod_calendar_scheduling_meeting AS meeting
        ON meeting.id = publication."meetingId" AND meeting."scopeKey" = publication."scopeKey"
        AND meeting."latestPublicationId" = publication.id AND meeting.generation = publication.generation
    JOIN public.serverpod_calendar_event AS event
        ON event.id = meeting."eventId" AND event."calendarId" = meeting."calendarId"
    JOIN public.serverpod_calendar_identity AS calendar
        ON calendar.id = meeting."calendarId" AND calendar."scopeKey" = meeting."scopeKey"
    WHERE delivery.id = requested_delivery AND delivery.state = 'pending'
        AND delivery."terminalAt" IS NULL AND delivery."attemptCount" = 0 AND delivery."leaseFence" = 0
        AND delivery."leaseOwner" IS NULL AND delivery."leaseToken" IS NULL AND delivery."leaseUntil" IS NULL
        AND publication."completedAt" IS NULL AND publication.outcome = 'pending'
        AND event."deletedAt" IS NULL AND calendar."deletedAt" IS NULL;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Organizer withdrawal requires a never-claimed delivery and current source';
    END IF;

    SELECT jsonb_object_agg(key, observed->key) INTO facts
    FROM unnest(ARRAY[
        'upgradeId', 'generation', 'scopeId', 'scopeRevision', 'preparationRevision', 'deliveryId',
        'currentArtifact', 'candidateArtifact', 'profile', 'deliveryInputDigest', 'commandInputDigest'
    ]) AS fact(key);
    facts := facts || jsonb_build_object(
        'publicationId', source.publication_id, 'payloadDigest', inputs->'payloadDigest',
        'wireInputDigest', captured->'wireInputDigest'
    );
    IF NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_organizer_wire_evidence AS wire
        WHERE wire.upgrade_id = requested_upgrade AND wire.scope_id = requested_scope
            AND wire.delivery_id = requested_delivery AND wire.outcome = 'wireChanged'
            AND wire.binding_digest = sha256(convert_to(facts::text, 'UTF8'))
    ) THEN
        RAISE EXCEPTION 'Organizer withdrawal requires current positive changed wire proof';
    END IF;
    IF jsonb_typeof(source.recipients) IS DISTINCT FROM 'array'
        OR jsonb_array_length(source.recipients) NOT BETWEEN 1 AND 64
    THEN
        RAISE EXCEPTION 'Organizer withdrawal requires the complete published roster';
    END IF;
    roster := ARRAY(SELECT value FROM jsonb_array_elements_text(source.recipients));
    FOR sibling IN
        SELECT * FROM public.serverpod_calendar_scheduling_delivery
        WHERE "publicationId" = source.publication_id ORDER BY id LIMIT 65
    LOOP
        IF sibling."scopeKey" IS DISTINCT FROM source.scope_key
            OR (sibling."recipientAddress" = ANY(roster)) IS NOT TRUE OR sibling."recipientAddress" = ANY(seen)
        THEN
            RAISE EXCEPTION 'Organizer withdrawal requires the complete published roster';
        END IF;
        seen := array_append(seen, sibling."recipientAddress");
        sibling_digests := sibling_digests || jsonb_build_array(
            encode(sha256(convert_to(to_jsonb(sibling)::text, 'UTF8')), 'hex')
        );
    END LOOP;
    IF cardinality(seen) <> cardinality(roster) THEN
        RAISE EXCEPTION 'Organizer withdrawal requires the complete published roster';
    END IF;
    binding := facts || jsonb_build_object(
        'disposition', 'withdrawChangedWire', 'meetingId', source.meeting_id,
        'eventId', source.event_id, 'eventRevision', source.event_revision,
        'calendarId', source.calendar_id, 'calendarRevision', source.calendar_revision,
        'rosterDigest', encode(sha256(convert_to(sibling_digests::text, 'UTF8')), 'hex'),
        'handoffAuditDigest', handoff_audit
    );
    RETURN binding || jsonb_build_object('inputDigest', encode(sha256(convert_to(binding::text, 'UTF8')), 'hex'));
END;
$read$;

-- Owner-only. Supply the coordinated host's explicit decision on the reviewed
-- digest and its positive no-handoff audit in the same locked transaction.
CREATE OR REPLACE FUNCTION public.serverpod_calendar_stage_timezone_organizer_withdrawal(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid, reviewed_digest text, host_authority text, handoff_audit text
) RETURNS integer
LANGUAGE plpgsql SET search_path = pg_catalog
AS $stage$
DECLARE
    evidence jsonb;
    inserted integer;
BEGIN
    IF (reviewed_digest ~ '^[0-9a-f]{64}$' AND host_authority ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid organizer withdrawal authority';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    evidence := public.serverpod_calendar_read_timezone_organizer_withdrawal(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery, handoff_audit
    );
    IF evidence->>'inputDigest' IS DISTINCT FROM reviewed_digest THEN
        RAISE EXCEPTION 'Organizer withdrawal reviewed evidence changed';
    END IF;
    INSERT INTO public.serverpod_calendar_timezone_organizer_carry_forward (
        upgrade_id, scope_id, delivery_id, carry_digest, authority_digest
    ) VALUES (
        requested_upgrade, requested_scope, requested_delivery,
        decode(reviewed_digest, 'hex'), decode(host_authority, 'hex')
    ) ON CONFLICT DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_organizer_carry_forward AS stage
        WHERE stage.upgrade_id = requested_upgrade AND stage.scope_id = requested_scope
            AND stage.delivery_id = requested_delivery AND stage.carry_digest = decode(reviewed_digest, 'hex')
            AND stage.authority_digest = decode(host_authority, 'hex')
    ) THEN
        RAISE EXCEPTION 'Organizer withdrawal conflicts with the recorded disposition';
    END IF;
    RETURN inserted;
END;
$stage$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_organizer_withdrawal(
    uuid, bigint, bigint, uuid, text
) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_stage_timezone_organizer_withdrawal(
    uuid, bigint, bigint, uuid, text, text, text
) FROM PUBLIC;
COMMIT;

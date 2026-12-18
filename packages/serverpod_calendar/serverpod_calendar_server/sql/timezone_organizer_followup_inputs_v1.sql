-- Install after the delivery inventories and before organizer follow-up proof staging.
BEGIN;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_organizer_followup(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_family text, requested_delivery uuid,
    interrupted boolean
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $read$
DECLARE
    inventory jsonb;
    transport jsonb;
    captured_digest text;
    source record;
    basis record;
    siblings jsonb;
    recipients jsonb;
    binding jsonb;
    wires jsonb;
    zones jsonb;
    now_utc timestamp without time zone := clock_timestamp() AT TIME ZONE 'UTC';
BEGIN
    IF requested_family IS NULL OR requested_family NOT IN ('organizerAdd', 'organizerCounterDecline') THEN
        RAISE EXCEPTION 'Invalid organizer follow-up family';
    END IF;
    IF interrupted THEN
        transport := public.serverpod_calendar_read_timezone_followup_attempts(
            requested_upgrade, admitted_generation, requested_scope, requested_family, requested_delivery
        );
    END IF;
    inventory := public.serverpod_calendar_read_timezone_delivery_inventory(
        requested_upgrade, admitted_generation, requested_scope, requested_family, NULL, 1, requested_delivery
    );
    SELECT encode(work.input_digest, 'hex') INTO captured_digest
    FROM public.serverpod_calendar_timezone_delivery_work AS work
    JOIN public.serverpod_calendar_timezone_delivery_checkpoint AS checkpoint USING (upgrade_id, scope_id, family)
    WHERE work.upgrade_id = requested_upgrade AND work.scope_id = requested_scope
        AND work.family = requested_family AND work.delivery_id = requested_delivery
        AND work.classification = CASE WHEN interrupted THEN 'claimRequiresReview' ELSE 'pendingRequiresProof' END AND checkpoint.inventory_complete;
    IF captured_digest IS NULL OR inventory #>> '{items,0,inputDigest}' IS DISTINCT FROM captured_digest THEN
        RAISE EXCEPTION 'Organizer follow-up requires the current never-attempted delivery observation';
    END IF;

    IF requested_family = 'organizerAdd' THEN
        SELECT delivery."scopeKey" AS scope_key, addition."meetingId" AS meeting_id,
            addition."basisId" AS basis_id, addition.generation, addition.id AS submission_id,
            addition.payload, addition."payloadDigest" AS payload_digest, addition.original::jsonb AS timing,
            to_jsonb(addition) AS command, to_jsonb(delivery) AS delivery,
            NULL::text AS incoming_wire
        INTO source
        FROM public.serverpod_calendar_organizer_add_delivery AS delivery
        JOIN public.serverpod_calendar_organizer_add AS addition
            ON addition.id = delivery."additionId" AND addition."scopeKey" = delivery."scopeKey"
        WHERE delivery.id = requested_delivery AND delivery."terminalAt" IS NULL
            AND (interrupted OR (delivery.state = 'pending' AND delivery."attemptCount" = 0
                AND delivery."leaseToken" IS NULL AND delivery."leaseUntil" IS NULL))
            AND delivery."expiresAt" = addition."expiresAt" AND delivery."expiresAt" > now_utc
            AND delivery."nextAttemptAt" < delivery."expiresAt"
            AND addition."absorbedAt" IS NULL AND addition."absorbedId" IS NULL
            AND (interrupted OR NOT EXISTS (
                SELECT FROM public.serverpod_calendar_organizer_add_attempt AS attempt WHERE attempt."deliveryId" = delivery.id
            ));
    ELSE
        SELECT delivery."scopeKey" AS scope_key, proposal."meetingId" AS meeting_id,
            delivery."publicationId" AS basis_id, delivery.generation, delivery."publicationId" AS submission_id,
            delivery.payload, delivery."payloadDigest" AS payload_digest,
            jsonb_build_array(proposal."originalStart", proposal.timing) AS timing,
            to_jsonb(proposal) AS command, to_jsonb(delivery) AS delivery,
            proposal.source AS incoming_wire
        INTO source
        FROM public.serverpod_calendar_counter_decline AS delivery
        JOIN public.serverpod_calendar_counter_proposal AS proposal
            ON proposal.id = delivery."proposalId" AND proposal."scopeKey" = delivery."scopeKey"
            AND proposal."declineId" = delivery.id AND proposal."publicationId" = delivery."publicationId"
            AND proposal."attendeeAddress" = delivery."attendeeAddress" AND proposal.generation = delivery.generation
        WHERE delivery.id = requested_delivery AND proposal.disposition = 'declined'
            AND delivery."terminalAt" IS NULL
            AND (interrupted OR (delivery.state = 'pending' AND delivery."attemptCount" = 0
                AND delivery."leaseToken" IS NULL AND delivery."leaseUntil" IS NULL))
            AND delivery."expiresAt" > now_utc AND delivery."nextAttemptAt" < delivery."expiresAt"
            AND (interrupted OR NOT EXISTS (
                SELECT FROM public.serverpod_calendar_counter_attempt AS attempt WHERE attempt."declineId" = delivery.id
            ));
    END IF;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Organizer follow-up requires an unchanged never-claimed packet and empty attempt history';
    END IF;
    SELECT to_jsonb(meeting) AS meeting, to_jsonb(publication) AS publication, publication.payload,
        publication.recipients::jsonb AS recipients, to_jsonb(event) AS event, to_jsonb(calendar) AS calendar,
        data.content::jsonb AS content, data."timingOverrides"::jsonb AS overrides,
        to_jsonb(data) AS data, event.id AS event_id, calendar.id AS calendar_id
    INTO basis
    FROM public.serverpod_calendar_scheduling_meeting AS meeting
    JOIN public.serverpod_calendar_scheduling_publication AS publication
        ON publication.id = meeting."latestPublicationId" AND publication."meetingId" = meeting.id
        AND publication."scopeKey" = meeting."scopeKey" AND publication.generation = meeting.generation
    JOIN public.serverpod_calendar_event AS event
        ON event.id = meeting."eventId" AND event."calendarId" = meeting."calendarId"
    JOIN public.serverpod_calendar_event_data AS data ON data."eventId" = event.id
    JOIN public.serverpod_calendar_identity AS calendar
        ON calendar.id = meeting."calendarId" AND calendar."scopeKey" = meeting."scopeKey"
    WHERE meeting.id = source.meeting_id AND meeting."scopeKey" = source.scope_key
        AND meeting.generation = source.generation AND meeting."latestPublicationId" = source.basis_id
        AND meeting.purpose = 'invitation' AND publication.method = 'REQUEST'
        AND calendar."deletedAt" IS NULL AND event."deletedAt" IS NULL
        AND publication."protocolUid" = data."protocolUid"
        AND octet_length(publication.payload) BETWEEN 1 AND 524288
        AND octet_length(publication.snapshot) <= 524288 AND octet_length(publication.projection) <= 524288;
    IF NOT FOUND OR octet_length(source.payload) NOT BETWEEN 1 AND 524288
        OR coalesce(octet_length(source.incoming_wire), 0) > 524288
        OR source.payload_digest IS DISTINCT FROM encode(sha256(convert_to(source.payload, 'UTF8')), 'hex')
    THEN
        RAISE EXCEPTION 'Organizer follow-up requires the exact current publication and wire';
    END IF;

    IF jsonb_typeof(basis.recipients) IS DISTINCT FROM 'array'
        OR jsonb_array_length(basis.recipients) NOT BETWEEN 1 AND 64
    THEN
        RAISE EXCEPTION 'Organizer follow-up requires a bounded published roster';
    END IF;
    IF requested_family = 'organizerAdd' THEN
        SELECT coalesce(jsonb_agg(row_digest ORDER BY id), '[]'::jsonb),
            coalesce(jsonb_agg(address ORDER BY address COLLATE "C"), '[]'::jsonb)
        INTO siblings, recipients
        FROM (
            SELECT row.id, row."recipientAddress" AS address,
                encode(sha256(convert_to(to_jsonb(row)::text, 'UTF8')), 'hex') AS row_digest
            FROM public.serverpod_calendar_organizer_add_delivery AS row
            WHERE row."additionId" = source.submission_id AND row."scopeKey" = source.scope_key
            ORDER BY row.id LIMIT 65
        ) AS roster;
        IF recipients IS DISTINCT FROM (
            SELECT jsonb_agg(value ORDER BY value COLLATE "C")
            FROM jsonb_array_elements_text(basis.recipients)
        ) OR EXISTS (
            SELECT FROM public.serverpod_calendar_organizer_add_delivery AS row
            WHERE row."additionId" = source.submission_id AND row."scopeKey" IS DISTINCT FROM source.scope_key
        ) THEN
            RAISE EXCEPTION 'Organizer ADD requires its complete pinned roster';
        END IF;
    ELSIF NOT (basis.recipients ? (source.delivery->>'attendeeAddress')) THEN
        RAISE EXCEPTION 'Organizer DECLINECOUNTER requires its exact published proposer';
    END IF;

    wires := jsonb_build_array(basis.payload, source.payload);
    IF source.incoming_wire IS NOT NULL THEN
        wires := wires || jsonb_build_array(source.incoming_wire);
    END IF;
    SELECT coalesce(jsonb_agg(value ORDER BY value), '[]'::jsonb) INTO zones
    FROM (
        SELECT DISTINCT value
        FROM jsonb_path_query(jsonb_build_array(basis.content, basis.overrides, source.timing), '$.**.zoneId') AS z(value)
        WHERE jsonb_typeof(value) = 'string'
    ) AS zone(value);
    IF jsonb_array_length(zones) > 64 THEN
        RAISE EXCEPTION 'Organizer follow-up exceeds its named zone limit';
    END IF;
    binding := (inventory - ARRAY['items', 'afterDelivery', 'nextAfter']) || jsonb_build_object(
        'deliveryId', requested_delivery, 'inventoryDigest', captured_digest, 'submissionId', source.submission_id,
        'basisId', source.basis_id, 'wireDigest', source.payload_digest, 'eventId', basis.event_id,
        'calendarId', basis.calendar_id, 'zones', zones,
        'sourceDigest', encode(sha256(convert_to(jsonb_build_array(
            source.command, source.delivery, basis.meeting, basis.publication, basis.event, basis.data,
            basis.calendar, siblings
        )::text, 'UTF8')), 'hex')
    );
    IF interrupted THEN
        binding := binding || jsonb_build_object('transportInputDigest', transport->'inputDigest',
            'attemptCount', transport #> '{facts,attemptCount}');
    END IF;
    RETURN jsonb_build_object(
        'facts', binding, 'inputDigest', encode(sha256(convert_to(binding::text, 'UTF8')), 'hex'),
        'payload', source.payload, 'wires', wires
    );
END;
$read$;
REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_organizer_followup(uuid, bigint, bigint, text, uuid, boolean)
FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_organizer_followup(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_family text, requested_delivery uuid
) RETURNS jsonb
LANGUAGE sql SET search_path = pg_catalog
AS $ordinary$
    SELECT public.serverpod_calendar_read_timezone_organizer_followup(requested_upgrade, admitted_generation, requested_scope, requested_family, requested_delivery, false);
$ordinary$;
REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_organizer_followup(uuid, bigint, bigint, text, uuid)
FROM PUBLIC;

COMMIT;

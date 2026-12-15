-- Install after delivery inventories and before the shared follow-up proof stage.
BEGIN;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_attendee_response(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_delivery uuid, finite_suffix boolean,
    interrupted boolean
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $read$
DECLARE
    inventory jsonb;
    transport jsonb;
    captured_digest text;
    source record;
    selection record;
    pin record;
    pin_digests jsonb := '[]'::jsonb;
    sources jsonb := '[]'::jsonb;
    original_timings jsonb;
    zones jsonb;
    pin_bytes integer := 0;
    now_utc timestamp without time zone := clock_timestamp() AT TIME ZONE 'UTC';
    binding jsonb;
    family_name text := CASE WHEN finite_suffix THEN 'attendeeSuffixResponse' ELSE 'attendeeResponse' END;
    personal_facts jsonb;
    expected_targets integer;
    matched_targets integer;
    basis_digest text;
BEGIN
    IF interrupted THEN
        transport := public.serverpod_calendar_read_timezone_followup_attempts(
            requested_upgrade, admitted_generation, requested_scope, family_name, requested_delivery
        );
    END IF;
    inventory := public.serverpod_calendar_read_timezone_delivery_inventory(
        requested_upgrade, admitted_generation, requested_scope, family_name, NULL, 1, requested_delivery
    );
    SELECT encode(work.input_digest, 'hex') INTO captured_digest
    FROM public.serverpod_calendar_timezone_delivery_work AS work
    JOIN public.serverpod_calendar_timezone_delivery_checkpoint AS checkpoint USING (upgrade_id, scope_id, family)
    WHERE work.upgrade_id = requested_upgrade AND work.scope_id = requested_scope
        AND work.family = family_name AND work.delivery_id = requested_delivery
        AND work.classification = CASE WHEN interrupted THEN 'claimRequiresReview' ELSE 'pendingRequiresProof' END AND checkpoint.inventory_complete;
    IF captured_digest IS NULL OR inventory #>> '{items,0,inputDigest}' IS DISTINCT FROM captured_digest THEN
        RAISE EXCEPTION 'Attendee response requires the current never-attempted delivery observation';
    END IF;
    IF finite_suffix THEN
        SELECT reply.payload, reply."payloadDigest" AS payload_digest, reply."evidenceId" AS selection_id,
            reply."scopeKey" AS scope_key, reply."recipientKey" AS recipient_key, invitation."correlationDigest" AS correlation,
            invitation.id AS entry_id, accepted.id AS source_id, accepted."normalizedSource" AS invitation_wire,
            jsonb_build_array(reply.request::jsonb->'firstOriginal', reply.request::jsonb->'lastOriginal',
                reply.receipt::jsonb->'targets') AS timings,
            to_jsonb(reply) AS response, NULL::jsonb AS personal,
            to_jsonb(invitation) AS invitation, to_jsonb(accepted) AS accepted
        INTO source
        FROM public.calendar_inv_suffix_response AS reply
        JOIN public.serverpod_calendar_invitation AS invitation
            ON invitation.id = reply."entryId" AND invitation."scopeKey" = reply."scopeKey"
            AND invitation."recipientKey" = reply."recipientKey" AND invitation."currentSourceId" = reply."sourceId"
            AND invitation.organizer = reply."organizerAddress" AND invitation.kind IN ('request', 'requestBundle')
            AND invitation.recurring AND invitation."targetKey" = 'master' AND invitation."originalStart" IS NULL
        JOIN public.serverpod_calendar_invitation_source AS accepted
            ON accepted.id = reply."sourceId" AND accepted."entryId" = invitation.id
        WHERE reply.id = requested_delivery AND reply."terminalAt" IS NULL
            AND (interrupted OR (reply.state = 'queued' AND reply."attemptCount" = 0 AND reply."leaseFence" = 0
                AND reply."leaseOwner" IS NULL AND reply."leaseToken" IS NULL AND reply."leaseUntil" IS NULL))
            AND reply."expiresAt" > now_utc AND reply."nextAttemptAt" < reply."expiresAt"
            AND accepted."byteCount" = octet_length(accepted."normalizedSource")
            AND accepted."byteCount" BETWEEN 1 AND 262144
            AND reply."byteCount" = octet_length(reply.payload) AND reply."byteCount" BETWEEN 1 AND 32768
            AND reply."payloadDigest" = encode(sha256(convert_to(reply.payload, 'UTF8')), 'hex')
            AND (interrupted OR NOT EXISTS (
                SELECT FROM public.calendar_inv_suffix_attempt AS attempt
                WHERE attempt."responseId" = reply.id
            ));
    ELSE
        SELECT reply.payload, reply."payloadDigest" AS payload_digest, reply."selectionEvidenceId" AS selection_id,
            reply."scopeKey" AS scope_key, reply."recipientKey" AS recipient_key, invitation."correlationDigest" AS correlation,
            invitation.id AS entry_id, accepted.id AS source_id, accepted."normalizedSource" AS invitation_wire,
            jsonb_build_array(reply."responseOriginalStart", invitation."originalStart") AS timings,
            to_jsonb(reply) AS response, to_jsonb(personal) AS personal,
            to_jsonb(invitation) AS invitation, to_jsonb(accepted) AS accepted
        INTO source
        FROM public.serverpod_calendar_invitation_response AS reply
        JOIN public.serverpod_calendar_invitation_response_state AS personal
            ON personal.id = reply."stateId" AND personal."entryId" = reply."entryId"
            AND personal."latestResponseId" = reply.id AND personal.revision = reply.generation
            AND personal.outcome = CASE WHEN interrupted THEN reply.state ELSE 'queued' END
            AND personal."scopeKey" = reply."scopeKey" AND personal."recipientKey" = reply."recipientKey"
            AND personal."recipientAddress" = reply."recipientAddress" AND personal."targetKey" = reply."targetKey"
            AND personal."sourceId" = reply."sourceId" AND personal."sourceDigest" = reply."sourceDigest"
        JOIN public.serverpod_calendar_invitation AS invitation
            ON invitation.id = reply."entryId" AND invitation."scopeKey" = reply."scopeKey"
            AND invitation."recipientKey" = reply."recipientKey" AND invitation."currentSourceId" = reply."sourceId"
            AND invitation.organizer = reply."organizerAddress" AND invitation.kind IN ('request', 'requestBundle')
        JOIN public.serverpod_calendar_invitation_source AS accepted
            ON accepted.id = reply."sourceId" AND accepted."entryId" = invitation.id
            AND accepted.digest = reply."sourceDigest"
        WHERE reply.id = requested_delivery AND reply."terminalAt" IS NULL
            AND (interrupted OR (reply.state = 'queued' AND reply."attemptCount" = 0 AND reply."leaseFence" = 0
                AND reply."leaseOwner" IS NULL AND reply."leaseToken" IS NULL AND reply."leaseUntil" IS NULL))
            AND reply."expiresAt" > now_utc AND reply."nextAttemptAt" < reply."expiresAt"
            AND accepted."byteCount" = octet_length(accepted."normalizedSource")
            AND accepted."byteCount" BETWEEN 1 AND 262144
            AND reply."byteCount" = octet_length(reply.payload) AND reply."byteCount" BETWEEN 1 AND 32768
            AND reply."payloadDigest" = encode(sha256(convert_to(reply.payload, 'UTF8')), 'hex')
            AND (interrupted OR NOT EXISTS (
                SELECT FROM public.serverpod_calendar_invitation_response_attempt AS attempt
                WHERE attempt."responseId" = reply.id
            ));
    END IF;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Attendee response requires the current personal state, pinned source and empty attempt history';
    END IF;
    original_timings := source.timings;
    IF source.selection_id IS NOT NULL THEN
        SELECT to_jsonb(evidence) AS evidence, to_jsonb(head) AS head
        INTO selection
        FROM public.calendar_inv_response_selection_evidence AS evidence
        JOIN public.calendar_inv_response_selection_head AS head
            ON head.id = evidence."headId" AND head."currentEvidenceId" = evidence.id
            AND head."masterEntryId" = source.entry_id AND head."scopeKey" = source.scope_key
            AND head."recipientKey" = source.recipient_key AND head."correlationDigest" = source.correlation
        WHERE evidence.id = source.selection_id AND head.state = 'active'
            AND evidence."byteCount" = octet_length(evidence."evidenceJson")
            AND evidence."byteCount" BETWEEN 1 AND 4194304;
        IF NOT FOUND THEN
            RAISE EXCEPTION 'Attendee response requires the active exact recurring selection';
        END IF;
        FOR pin IN
            SELECT p."sourceId" AS id, to_jsonb(p) AS pin_data, to_jsonb(saved) AS source_data,
                to_jsonb(invitation) AS entry_data, saved."normalizedSource" AS wire,
                invitation."originalStart"::jsonb AS original
            FROM public.calendar_inv_response_selection_pin AS p
            JOIN public.serverpod_calendar_invitation_source AS saved ON saved.id = p."sourceId"
            JOIN public.serverpod_calendar_invitation AS invitation ON invitation.id = saved."entryId"
            WHERE p."evidenceId" = source.selection_id ORDER BY p."sourceId" LIMIT 66
        LOOP
            IF pin.entry_data->>'scopeKey' IS DISTINCT FROM source.scope_key
                OR pin.entry_data->>'recipientKey' IS DISTINCT FROM source.recipient_key
                OR pin.entry_data->>'correlationDigest' IS DISTINCT FROM source.correlation
                OR jsonb_array_length(pin_digests) >= 65
            THEN
                RAISE EXCEPTION 'Attendee response recurring pins cross a source boundary or exceed their limit';
            END IF;
            pin_bytes := pin_bytes + octet_length(pin.wire);
            IF pin_bytes > 262144 THEN
                RAISE EXCEPTION 'Attendee response pinned wire exceeds its byte limit';
            END IF;
            pin_digests := pin_digests || jsonb_build_array(jsonb_build_object(
                'sourceId', pin.id, 'digest', encode(sha256(convert_to(
                    jsonb_build_array(pin.pin_data, pin.source_data, pin.entry_data)::text, 'UTF8'
                )), 'hex')
            ));
            sources := sources || jsonb_build_array(pin.wire);
            original_timings := original_timings || jsonb_build_array(pin.original);
        END LOOP;
        IF NOT (pin_digests @> jsonb_build_array(jsonb_build_object('sourceId', source.source_id))) THEN
            RAISE EXCEPTION 'Attendee response selection lost its membership source pin';
        END IF;
    ELSE
        sources := jsonb_build_array(source.invitation_wire);
        SELECT NULL::jsonb AS evidence, NULL::jsonb AS head INTO selection;
    END IF;

    personal_facts := source.personal;
    IF finite_suffix THEN
        IF jsonb_typeof(source.response #> '{receipt,targets}') IS DISTINCT FROM 'array' THEN
            RAISE EXCEPTION 'Finite-suffix response requires its complete ordered targets';
        END IF;
        expected_targets := jsonb_array_length(source.response #> '{receipt,targets}');
        IF expected_targets NOT BETWEEN 2 AND 64 THEN
            RAISE EXCEPTION 'Finite-suffix response exceeds its ordered target limit';
        END IF;
        basis_digest := coalesce(selection.evidence->>'digest', source.accepted->>'digest');
        SELECT jsonb_agg(to_jsonb(state) ORDER BY target.ordinal), count(DISTINCT state.id)
        INTO personal_facts, matched_targets
        FROM jsonb_array_elements(source.response #> '{receipt,targets}') WITH ORDINALITY AS target(value, ordinal)
        JOIN public.serverpod_calendar_invitation_response_state AS state
            ON state."scopeKey" = source.scope_key AND state."recipientKey" = source.recipient_key
            AND state."entryId" = source.entry_id AND state."latestResponseId" = requested_delivery
            AND state."recipientAddress" = source.response->>'recipientAddress'
            AND (state."responseOriginalStart"::jsonb - '__className__') = (target.value->'originalStart') - '__className__'
            AND state."sourceId" = source.source_id AND state."sourceDigest" = basis_digest
            AND to_jsonb(state.revision) = target.value->'revision' AND state.choice = target.value->>'choice'
            AND state."lastStamp" = (target.value->>'stamp')::timestamp AND state.outcome = CASE WHEN interrupted THEN source.response->>'state' ELSE 'queued' END;
        IF matched_targets <> expected_targets OR jsonb_array_length(personal_facts) <> expected_targets THEN
            RAISE EXCEPTION 'Finite-suffix response requires every exact current target revision';
        END IF;
    END IF;

    SELECT coalesce(jsonb_agg(value ORDER BY value), '[]'::jsonb) INTO zones
    FROM (
        SELECT DISTINCT value FROM jsonb_path_query(original_timings, '$.**.zoneId') AS z(value)
        WHERE jsonb_typeof(value) = 'string'
    ) AS zone(value);
    IF jsonb_array_length(zones) > 64 THEN
        RAISE EXCEPTION 'Attendee response exceeds its named zone limit';
    END IF;
    binding := (inventory - ARRAY['items', 'afterDelivery', 'nextAfter']) || jsonb_build_object(
        'deliveryId', requested_delivery, 'inventoryDigest', captured_digest, 'wireDigest', source.payload_digest,
        'entryId', source.entry_id, 'sourceId', source.source_id, 'zones', zones,
        'responseStateIds', CASE WHEN finite_suffix THEN (
            SELECT jsonb_agg(state->'id') FROM jsonb_array_elements(personal_facts) AS state
        ) ELSE jsonb_build_array(personal_facts->'id') END,
        'sourceDigest', encode(sha256(convert_to(jsonb_build_array(
            source.response, personal_facts, source.invitation, source.accepted,
            selection.evidence, selection.head, pin_digests
        )::text, 'UTF8')), 'hex')
    );
    IF interrupted THEN
        binding := binding || jsonb_build_object('transportInputDigest', transport->'inputDigest',
            'attemptCount', transport #> '{facts,attemptCount}');
    END IF;
    RETURN jsonb_build_object(
        'facts', binding, 'inputDigest', encode(sha256(convert_to(binding::text, 'UTF8')), 'hex'),
        'payload', source.payload, 'wires', sources || jsonb_build_array(source.payload)
    );
END;
$read$;
REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_attendee_response(uuid, bigint, bigint, uuid, boolean, boolean)
FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_attendee_response(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_delivery uuid, finite_suffix boolean DEFAULT false
) RETURNS jsonb
LANGUAGE sql SET search_path = pg_catalog
AS $ordinary$
    SELECT public.serverpod_calendar_read_timezone_attendee_response(requested_upgrade, admitted_generation, requested_scope, requested_delivery, finite_suffix, false);
$ordinary$;
REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_attendee_response(uuid, bigint, bigint, uuid, boolean)
FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_attendee_followup(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid, requested_family text,
    interrupted boolean
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $read$
DECLARE
    inventory jsonb;
    transport jsonb;
    captured_digest text;
    delivery jsonb;
    source record;
    zones jsonb;
    binding jsonb;
    now_utc timestamp without time zone := clock_timestamp() AT TIME ZONE 'UTC';
BEGIN
    IF (requested_family IN ('attendeeRefresh', 'attendeeCounter')) IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid attendee follow-up family';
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
        RAISE EXCEPTION 'Attendee follow-up requires the current never-attempted delivery observation';
    END IF;

    IF requested_family = 'attendeeRefresh' THEN
        SELECT to_jsonb(row) INTO delivery
        FROM public.serverpod_calendar_attendee_refresh AS row
        WHERE row.id = requested_delivery AND (interrupted OR NOT EXISTS (
            SELECT FROM public.serverpod_calendar_attendee_refresh_attempt AS attempt
            WHERE attempt."deliveryId" = row.id
        ));
    ELSE
        SELECT to_jsonb(row) INTO delivery
        FROM public.serverpod_calendar_attendee_counter AS row
        WHERE row.id = requested_delivery AND row."declinedAt" IS NULL AND (interrupted OR NOT EXISTS (
            SELECT FROM public.serverpod_calendar_attendee_counter_attempt AS attempt
            WHERE attempt."deliveryId" = row.id
        )) AND NOT EXISTS (
            SELECT FROM public.serverpod_calendar_attendee_counter_decline AS decline
            WHERE decline."proposalId" = row.id
        );
    END IF;
    IF delivery IS NULL
        OR (NOT interrupted AND (
            delivery->>'state' IS DISTINCT FROM 'queued'
            OR delivery->'attemptCount' IS DISTINCT FROM '0'::jsonb
            OR delivery->>'leaseToken' IS NOT NULL OR delivery->>'leaseUntil' IS NOT NULL
            OR delivery->>'resultCode' IS NOT NULL
        ))
        OR delivery->>'terminalAt' IS NOT NULL
        OR ((delivery->>'expiresAt')::timestamp > now_utc
            AND (delivery->>'nextAttemptAt')::timestamp < (delivery->>'expiresAt')::timestamp
            AND octet_length(delivery->>'payload') BETWEEN 1 AND 32768
            AND delivery->>'payloadDigest' = encode(sha256(convert_to(delivery->>'payload', 'UTF8')), 'hex')) IS NOT TRUE
    THEN
        RAISE EXCEPTION 'Attendee follow-up requires an exact pending packet and empty attempt history';
    END IF;
    SELECT invitation.id AS entry_id, accepted.id AS source_id, accepted."normalizedSource" AS wire,
        invitation."originalStart"::jsonb AS original, to_jsonb(invitation) AS invitation, to_jsonb(accepted) AS accepted
    INTO source
    FROM public.serverpod_calendar_invitation AS invitation
    JOIN public.serverpod_calendar_invitation_source AS accepted
        ON accepted.id = invitation."currentSourceId" AND accepted."entryId" = invitation.id
    WHERE invitation.id = (delivery->>'entryId')::uuid
        AND invitation."scopeKey" = delivery->>'scopeKey'
        AND invitation."recipientKey" = delivery->>'recipientKey'
        AND invitation.organizer = delivery->>'organizerAddress'
        AND invitation.kind = 'request'
        AND (delivery->>'sourceRevision')::bigint BETWEEN 1 AND invitation.revision
        AND accepted.id = (delivery->>'sourceId')::uuid
        AND accepted.digest = delivery->>'sourceDigest'
        AND accepted.sequence IS NOT DISTINCT FROM (delivery->>'sourceSequence')::bigint
        AND accepted.stamp = (delivery->>'sourceStamp')::timestamp
        AND accepted."byteCount" = octet_length(accepted."normalizedSource")
        AND accepted."byteCount" BETWEEN 1 AND 262144;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Attendee follow-up requires its exact current pinned invitation source';
    END IF;

    SELECT coalesce(jsonb_agg(value ORDER BY value), '[]'::jsonb) INTO zones
    FROM (
        SELECT DISTINCT value FROM jsonb_path_query(
            jsonb_build_array(source.original, delivery->'timing'), '$.**.zoneId'
        ) AS z(value)
        WHERE jsonb_typeof(value) = 'string'
    ) AS zone(value);
    binding := (inventory - ARRAY['items', 'afterDelivery', 'nextAfter']) || jsonb_build_object(
        'deliveryId', requested_delivery, 'inventoryDigest', captured_digest,
        'wireDigest', delivery->>'payloadDigest', 'entryId', source.entry_id,
        'sourceId', source.source_id, 'zones', zones,
        'sourceDigest', encode(sha256(convert_to(jsonb_build_array(
            delivery, source.invitation, source.accepted
        )::text, 'UTF8')), 'hex')
    );
    IF interrupted THEN
        binding := binding || jsonb_build_object('transportInputDigest', transport->'inputDigest',
            'attemptCount', transport #> '{facts,attemptCount}');
    END IF;
    RETURN jsonb_build_object(
        'facts', binding, 'inputDigest', encode(sha256(convert_to(binding::text, 'UTF8')), 'hex'),
        'payload', delivery->>'payload', 'wires', jsonb_build_array(source.wire, delivery->>'payload')
    );
END;
$read$;
REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_attendee_followup(uuid, bigint, bigint, uuid, text, boolean)
FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_attendee_followup(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid, requested_family text
) RETURNS jsonb
LANGUAGE sql SET search_path = pg_catalog
AS $ordinary$
    SELECT public.serverpod_calendar_read_timezone_attendee_followup(requested_upgrade, admitted_generation, requested_scope, requested_delivery, requested_family, false);
$ordinary$;
REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_attendee_followup(uuid, bigint, bigint, uuid, text)
FROM PUBLIC;


COMMIT;

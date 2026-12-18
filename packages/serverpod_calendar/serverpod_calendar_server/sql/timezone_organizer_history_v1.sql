-- Install after organizer checkpoint inputs and before organizer activation.
BEGIN;

CREATE TABLE IF NOT EXISTS public.serverpod_calendar_timezone_organizer_history (
    publication_id uuid NOT NULL REFERENCES public.serverpod_calendar_scheduling_publication (id) ON DELETE CASCADE,
    candidate_digest text NOT NULL CHECK (candidate_digest ~ '^[0-9a-f]{64}$'),
    evidence jsonb NOT NULL CHECK (octet_length(evidence::text) <= 532480),
    PRIMARY KEY (publication_id, candidate_digest)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_organizer_history FROM PUBLIC;

-- Terminal counterpart to the organizer checkpoint capture. The selected delivery
-- locates the publication. Its complete terminal roster is checked and bound.
CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_terminal_organizer_checkpoint(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_delivery uuid
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $read$
DECLARE
    inventory jsonb;
    delivery public.serverpod_calendar_scheduling_delivery%ROWTYPE;
    publication public.serverpod_calendar_scheduling_publication%ROWTYPE;
    meeting public.serverpod_calendar_scheduling_meeting%ROWTYPE;
    sibling public.serverpod_calendar_scheduling_delivery%ROWTYPE;
    recipients text[];
    seen text[] := ARRAY[]::text[];
    roster jsonb := '[]'::jsonb;
    source_revision bigint;
    capture jsonb;
BEGIN
    inventory := public.serverpod_calendar_read_timezone_delivery_inventory(
        requested_upgrade, admitted_generation, requested_scope, 'organizerScheduling', NULL, 1, requested_delivery
    );
    IF inventory #>> '{items,0,classification}' IS DISTINCT FROM 'terminal' OR NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_delivery_checkpoint AS checkpoint
        WHERE checkpoint.upgrade_id = requested_upgrade AND checkpoint.scope_id = requested_scope
            AND checkpoint.family = 'organizerScheduling' AND checkpoint.inventory_complete
    ) THEN
        RAISE EXCEPTION 'Terminal organizer checkpoint requires a complete delivery inventory and terminal delivery';
    END IF;
    SELECT * INTO STRICT delivery FROM public.serverpod_calendar_scheduling_delivery WHERE id = requested_delivery;
    SELECT * INTO STRICT publication FROM public.serverpod_calendar_scheduling_publication
    WHERE id = delivery."publicationId" AND "scopeKey" = delivery."scopeKey";
    SELECT * INTO STRICT meeting FROM public.serverpod_calendar_scheduling_meeting
    WHERE id = publication."meetingId" AND "scopeKey" = publication."scopeKey"
        AND "latestPublicationId" = publication.id AND generation = publication.generation;
    IF meeting.purpose <> 'invitation' OR publication.method NOT IN ('REQUEST', 'CANCEL')
        OR publication."completedAt" IS NULL OR publication.outcome NOT IN ('accepted', 'partial', 'notAccepted')
        OR octet_length(publication.snapshot) > 524288 OR octet_length(publication.projection) > 524288
        OR octet_length(publication.payload) > 524288
        OR publication."payloadDigest" IS DISTINCT FROM encode(sha256(convert_to(publication.payload, 'UTF8')), 'hex')
        OR jsonb_typeof(publication.recipients::jsonb) IS DISTINCT FROM 'array'
        OR jsonb_array_length(publication.recipients::jsonb) NOT BETWEEN 1 AND 64
    THEN
        RAISE EXCEPTION 'Terminal organizer checkpoint requires a current retained invitation';
    END IF;
    SELECT event.revision INTO STRICT source_revision
    FROM public.serverpod_calendar_event AS event
    JOIN public.serverpod_calendar_event_data AS data ON data."eventId" = event.id
    JOIN public.serverpod_calendar_identity AS calendar ON calendar.id = event."calendarId"
    WHERE event.id = meeting."eventId" AND calendar.id = meeting."calendarId"
        AND calendar."scopeKey" = meeting."scopeKey" AND event."deletedAt" IS NULL AND calendar."deletedAt" IS NULL
        AND data."protocolUid" = publication."protocolUid";
    recipients := ARRAY(SELECT value FROM jsonb_array_elements_text(publication.recipients::jsonb));
    FOR sibling IN
        SELECT * FROM public.serverpod_calendar_scheduling_delivery
        WHERE "publicationId" = publication.id ORDER BY id LIMIT 65
    LOOP
        IF sibling."scopeKey" IS DISTINCT FROM publication."scopeKey"
            OR (sibling."recipientAddress" = ANY(recipients)) IS NOT TRUE OR sibling."recipientAddress" = ANY(seen)
            OR sibling.state NOT IN ('accepted', 'failed', 'expired', 'superseded', 'blocked')
            OR sibling."terminalAt" IS NULL
            OR sibling."leaseOwner" IS NOT NULL OR sibling."leaseToken" IS NOT NULL OR sibling."leaseUntil" IS NOT NULL
        THEN
            RAISE EXCEPTION 'Terminal organizer checkpoint requires the exact complete terminal roster';
        END IF;
        seen := array_append(seen, sibling."recipientAddress");
        roster := roster || jsonb_build_array(encode(sha256(convert_to(to_jsonb(sibling)::text, 'UTF8')), 'hex'));
    END LOOP;
    IF cardinality(seen) <> cardinality(recipients) THEN
        RAISE EXCEPTION 'Terminal organizer checkpoint requires the exact complete terminal roster';
    END IF;
    capture := jsonb_build_object(
        'deliveryEvidence', (inventory - ARRAY['items', 'afterDelivery', 'nextAfter']) || jsonb_build_object(
            'deliveryId', requested_delivery, 'sourceRequirement', 'publicationProjectionRequired',
            'deliveryInputDigest', inventory #> '{items,0,inputDigest}',
            'commandInputDigest', encode(sha256(convert_to(jsonb_build_array(
                to_jsonb(publication), to_jsonb(meeting), source_revision, roster
            )::text, 'UTF8')), 'hex')
        ),
        'purpose', meeting.purpose, 'eventId', meeting."eventId", 'calendarId', meeting."calendarId",
        'organizerAddress', meeting."organizerAddress",
        'publication', to_jsonb(publication) || jsonb_build_object(
            'stamp', to_char(publication.stamp, 'YYYY-MM-DD"T"HH24:MI:SS.US"Z"'),
            'createdAt', to_char(publication."createdAt", 'YYYY-MM-DD"T"HH24:MI:SS.US"Z"'),
            'expiresAt', to_char(publication."expiresAt", 'YYYY-MM-DD"T"HH24:MI:SS.US"Z"'),
            'completedAt', to_char(publication."completedAt", 'YYYY-MM-DD"T"HH24:MI:SS.US"Z"')
        )
    );
    IF octet_length(capture::text) > 3145728 THEN
        RAISE EXCEPTION 'Terminal organizer checkpoint input exceeds its byte limit';
    END IF;
    RETURN jsonb_build_object(
        'checkpointInputJson', capture::text,
        'checkpointInputDigest', encode(sha256(convert_to(capture::text, 'UTF8')), 'hex')
    );
END;
$read$;
REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_terminal_organizer_checkpoint(uuid, bigint, bigint, uuid)
FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_check_timezone_organizer_history(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid, report jsonb, terminal_checkpoint boolean
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $check$
DECLARE
    captured jsonb;
    inputs jsonb;
    facts jsonb;
    verified jsonb;
BEGIN
    IF jsonb_typeof(report) IS DISTINCT FROM 'object' OR octet_length(report::text) > 8192 THEN
        RAISE EXCEPTION 'Invalid historical organizer checkpoint report';
    END IF;
    IF terminal_checkpoint THEN
        captured := public.serverpod_calendar_read_timezone_terminal_organizer_checkpoint(
            requested_upgrade, admitted_generation, requested_scope, requested_delivery
        );
    ELSE
        captured := public.serverpod_calendar_read_timezone_organizer_checkpoint(
            requested_upgrade, admitted_generation, requested_scope, requested_delivery
        );
    END IF;
    inputs := (captured->>'checkpointInputJson')::jsonb;
    SELECT jsonb_object_agg(key, inputs->'deliveryEvidence'->key) INTO facts
    FROM unnest(ARRAY[
        'upgradeId', 'generation', 'scopeId', 'scopeRevision', 'preparationRevision', 'deliveryId',
        'currentArtifact', 'candidateArtifact', 'profile', 'deliveryInputDigest', 'commandInputDigest'
    ]) AS fact(key);
    facts := facts || jsonb_build_object(
        'publicationId', inputs #> '{publication,id}', 'payloadDigest', inputs #> '{publication,payloadDigest}',
        'checkpointInputDigest', captured->'checkpointInputDigest',
        'validatedArtifact', 'current', 'outcome', 'historicalCheckpointValid'
    );
    verified := report->'historical';
    IF report - 'historical' IS DISTINCT FROM facts OR inputs->>'purpose' <> 'invitation'
        OR jsonb_typeof(verified) IS DISTINCT FROM 'object'
        OR (verified->>'canonicalDigest' ~ '^[0-9a-f]{64}$') IS NOT TRUE
        OR verified->>'snapshotDigest' IS DISTINCT FROM
            encode(sha256(convert_to(inputs #>> '{publication,snapshot}', 'UTF8')), 'hex')
        OR verified->>'projectionDigest' IS DISTINCT FROM
            encode(sha256(convert_to(inputs #>> '{publication,projection}', 'UTF8')), 'hex')
        OR (verified->>'sequenceFloor' ~ '^(0|[1-9][0-9]{0,9})$') IS NOT TRUE
        OR (verified->>'stampFloor' ~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}(\.[0-9]{3,6})?Z$') IS NOT TRUE
        OR jsonb_typeof(verified->'replaceable') IS DISTINCT FROM 'boolean'
        OR (verified->'replaceable' = 'true'::jsonb AND (
            verified->>'kind' IS DISTINCT FROM 'request'
            OR inputs #>> '{publication,method}' IS DISTINCT FROM 'REQUEST'
            OR verified->'target' IS DISTINCT FROM 'null'::jsonb
            OR verified->'usesPublicationExclusions' IS DISTINCT FROM 'false'::jsonb
            OR verified->'hasOccurrenceCancellations' IS DISTINCT FROM 'false'::jsonb
            OR verified->'hasPublishedRangeCancellation' IS DISTINCT FROM 'false'::jsonb
        ))
    THEN
        RAISE EXCEPTION 'Historical organizer checkpoint does not match the retained source';
    END IF;
    IF (verified->>'sequenceFloor')::bigint < (inputs #>> '{publication,sequence}')::bigint
        OR (verified->>'sequenceFloor')::bigint > 2147483647
        OR (verified->>'stampFloor')::timestamp < (inputs #>> '{publication,stamp}')::timestamp
    THEN
        RAISE EXCEPTION 'Historical organizer checkpoint version floor is invalid';
    END IF;
    RETURN facts || jsonb_build_object(
        'historical', verified, 'eventId', inputs->'eventId', 'calendarId', inputs->'calendarId',
        'meetingId', inputs #> '{publication,meetingId}', 'publicationGeneration', inputs #> '{publication,generation}',
        'recipients', inputs #> '{publication,recipients}', 'method', inputs #> '{publication,method}',
        'sequence', inputs #> '{publication,sequence}', 'stamp', inputs #> '{publication,stamp}',
        'terminalOriginal', terminal_checkpoint, 'completedAt', inputs #> '{publication,completedAt}'
    );
END;
$check$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_check_timezone_organizer_history(uuid, bigint, bigint, uuid, jsonb, boolean) FROM PUBLIC;

COMMIT;

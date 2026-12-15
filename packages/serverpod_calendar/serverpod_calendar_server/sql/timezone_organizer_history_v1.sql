-- Install after organizer checkpoint inputs and before organizer activation.
BEGIN;

CREATE TABLE IF NOT EXISTS public.serverpod_calendar_timezone_organizer_history (
    publication_id uuid NOT NULL REFERENCES public.serverpod_calendar_scheduling_publication (id) ON DELETE CASCADE,
    candidate_digest text NOT NULL CHECK (candidate_digest ~ '^[0-9a-f]{64}$'),
    evidence jsonb NOT NULL CHECK (octet_length(evidence::text) <= 532480),
    PRIMARY KEY (publication_id, candidate_digest)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_organizer_history FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_check_timezone_organizer_history(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid, report jsonb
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
    captured := public.serverpod_calendar_read_timezone_organizer_checkpoint(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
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
        'sequence', inputs #> '{publication,sequence}', 'stamp', inputs #> '{publication,stamp}'
    );
END;
$check$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_check_timezone_organizer_history(uuid, bigint, bigint, uuid, jsonb) FROM PUBLIC;

COMMIT;

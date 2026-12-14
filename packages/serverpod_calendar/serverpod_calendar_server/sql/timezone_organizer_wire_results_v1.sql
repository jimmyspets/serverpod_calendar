-- Apply once as schema owner after timezone_organizer_wire_inputs_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_organizer_wire_evidence (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    delivery_id uuid NOT NULL,
    family text NOT NULL DEFAULT 'organizerScheduling' CHECK (family = 'organizerScheduling'),
    binding_digest bytea NOT NULL CHECK (octet_length(binding_digest) = 32),
    outcome text NOT NULL CHECK (outcome IN ('wireEquivalent', 'wireChanged', 'blocked')),
    evidence jsonb NOT NULL,
    PRIMARY KEY (upgrade_id, scope_id, delivery_id),
    FOREIGN KEY (upgrade_id, scope_id, family, delivery_id)
        REFERENCES public.serverpod_calendar_timezone_delivery_work (upgrade_id, scope_id, family, delivery_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_organizer_wire_evidence FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_record_timezone_organizer_wire(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid, report jsonb
) RETURNS integer
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $record$
DECLARE
    captured jsonb;
    inputs jsonb;
    facts jsonb;
    proof jsonb;
    result text;
    blocker text;
    binding bytea;
    inserted integer;
BEGIN
    IF report IS NULL OR jsonb_typeof(report) IS DISTINCT FROM 'object' OR octet_length(report::text) > 8192 THEN
        RAISE EXCEPTION 'Invalid organizer wire proof report';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    captured := public.serverpod_calendar_read_timezone_organizer_wire(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    inputs := (captured->>'wireInputJson')::jsonb;
    facts := (
        SELECT jsonb_object_agg(key, inputs->'deliveryEvidence'->key)
        FROM unnest(ARRAY[
            'upgradeId', 'generation', 'scopeId', 'scopeRevision', 'preparationRevision', 'deliveryId',
            'currentArtifact', 'candidateArtifact', 'profile', 'deliveryInputDigest', 'commandInputDigest'
        ]) AS fact(key)
    ) || jsonb_build_object(
        'publicationId', inputs->'publicationId', 'payloadDigest', inputs->'payloadDigest',
        'wireInputDigest', captured->'wireInputDigest'
    );
    proof := report - ARRAY(SELECT jsonb_object_keys(facts));
    IF report IS DISTINCT FROM facts || proof THEN
        RAISE EXCEPTION 'Organizer wire proof report does not match the current capture';
    END IF;

    result := proof->>'outcome';
    IF result IN ('wireEquivalent', 'wireChanged') THEN
        IF jsonb_typeof(proof->'zoneCount') IS DISTINCT FROM 'number'
            OR coalesce(proof->>'zoneCount', '') !~ '^(0|[1-9][0-9]?)$'
            OR proof IS DISTINCT FROM jsonb_build_object('outcome', result, 'zoneCount', proof->'zoneCount')
        THEN
            RAISE EXCEPTION 'Invalid organizer wire zone count';
        END IF;
        IF result = 'wireChanged' AND (proof->>'zoneCount')::integer = 0 THEN
            RAISE EXCEPTION 'Organizer changed wire proof requires a named zone';
        END IF;
        IF (proof->>'zoneCount')::integer > 64 THEN
            RAISE EXCEPTION 'Organizer wire zone count exceeds its bound';
        END IF;
    ELSIF result = 'blocked' THEN
        blocker := proof->>'reason';
        IF blocker IS NULL OR blocker NOT IN (
            'payloadLimit', 'payloadDigestMismatch', 'publicationIdentityMismatch', 'wireZoneLimit',
            'sourceZoneMissing', 'sourceZoneUnknown', 'sourceZoneChanged', 'wireWorkLimit', 'invalidPublicationWire'
        ) OR proof IS DISTINCT FROM jsonb_build_object('outcome', result, 'reason', blocker)
        THEN
            RAISE EXCEPTION 'Invalid organizer wire proof blocker';
        END IF;
    ELSE
        RAISE EXCEPTION 'Invalid organizer wire proof outcome';
    END IF;

    binding := sha256(convert_to(facts::text, 'UTF8'));
    INSERT INTO public.serverpod_calendar_timezone_organizer_wire_evidence
        (upgrade_id, scope_id, delivery_id, binding_digest, outcome, evidence)
    VALUES (requested_upgrade, requested_scope, requested_delivery, binding, result, proof - 'outcome')
    ON CONFLICT (upgrade_id, scope_id, delivery_id) DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_organizer_wire_evidence AS stored
        WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
            AND stored.delivery_id = requested_delivery AND stored.binding_digest = binding
            AND stored.outcome = result AND stored.evidence = proof - 'outcome'
    ) THEN
        RAISE EXCEPTION 'Organizer wire proof conflicts with its recorded result';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_organizer_wire(uuid, bigint, bigint, uuid, jsonb)
FROM PUBLIC;

COMMIT;

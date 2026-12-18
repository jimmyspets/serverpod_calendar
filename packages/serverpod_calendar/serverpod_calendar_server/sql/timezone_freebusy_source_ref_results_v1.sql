-- Apply once as schema owner after timezone_freebusy_source_refs_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_freebusy_source_ref_evidence (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    delivery_id uuid NOT NULL,
    family text NOT NULL DEFAULT 'freeBusy' CHECK (family = 'freeBusy'),
    binding_digest bytea NOT NULL CHECK (octet_length(binding_digest) = 32),
    outcome text NOT NULL CHECK (outcome IN ('matched', 'blocked')),
    evidence jsonb NOT NULL,
    PRIMARY KEY (upgrade_id, scope_id, delivery_id),
    FOREIGN KEY (upgrade_id, scope_id, family, delivery_id)
        REFERENCES public.serverpod_calendar_timezone_delivery_work (upgrade_id, scope_id, family, delivery_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_freebusy_source_ref_evidence FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_record_timezone_freebusy_source_refs(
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
    input_blocker text;
    source_blocker text;
    result text;
    binding bytea;
    inserted integer;
BEGIN
    IF report IS NULL OR jsonb_typeof(report) IS DISTINCT FROM 'object' OR octet_length(report::text) > 8192 THEN
        RAISE EXCEPTION 'Invalid free/busy source reference proof report';
    END IF;

    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    captured := public.serverpod_calendar_read_timezone_freebusy_source_refs(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    inputs := (captured->>'sourceInputJson')::jsonb;
    facts := (
        SELECT jsonb_object_agg(key, inputs->'deliveryEvidence'->key)
        FROM unnest(ARRAY[
            'upgradeId', 'generation', 'scopeId', 'scopeRevision', 'preparationRevision', 'deliveryId',
            'currentArtifact', 'candidateArtifact', 'profile', 'deliveryInputDigest', 'commandInputDigest'
        ]) AS fact(key)
    ) || (inputs - ARRAY['deliveryEvidence', 'inputBlocker', 'sources'])
        || jsonb_build_object('sourceInputDigest', captured->'sourceInputDigest');
    proof := report - ARRAY(SELECT jsonb_object_keys(facts));
    IF report IS DISTINCT FROM facts || proof THEN
        RAISE EXCEPTION 'Free/busy source reference proof report does not match the current capture';
    END IF;

    input_blocker := inputs->>'inputBlocker';
    source_blocker := proof->>'reason';
    result := proof->>'outcome';
    IF input_blocker IS NOT NULL THEN
        IF proof IS DISTINCT FROM jsonb_build_object('outcome', 'blocked', 'reason', input_blocker) THEN
            RAISE EXCEPTION 'Invalid free/busy source reference input blocker';
        END IF;
    ELSIF result = 'matched' THEN
        IF proof IS DISTINCT FROM jsonb_build_object(
            'outcome', 'matched', 'verifiedSources', jsonb_array_length(inputs->'sources')
        ) THEN
            RAISE EXCEPTION 'Invalid free/busy source reference match';
        END IF;
    ELSIF result = 'blocked' AND source_blocker IN ('sourceWorkLimit', 'invalidCurrentSource', 'sourceContentChanged')
        AND proof IS NOT DISTINCT FROM jsonb_build_object(
            'outcome', 'blocked', 'reason', source_blocker,
            'blockedFamily', proof->'blockedFamily', 'blockedSource', proof->'blockedSource'
        ) AND EXISTS (
            SELECT FROM jsonb_array_elements(inputs->'sources') AS source(value)
            WHERE value->'family' = proof->'blockedFamily' AND value->'id' = proof->'blockedSource'
        )
    THEN
        NULL;
    ELSE
        RAISE EXCEPTION 'Invalid free/busy source reference blocker';
    END IF;

    binding := sha256(convert_to(facts::text, 'UTF8'));
    INSERT INTO public.serverpod_calendar_timezone_freebusy_source_ref_evidence
        (upgrade_id, scope_id, delivery_id, binding_digest, outcome, evidence)
    VALUES (requested_upgrade, requested_scope, requested_delivery, binding, result, proof - 'outcome')
    ON CONFLICT (upgrade_id, scope_id, delivery_id) DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_freebusy_source_ref_evidence AS stored
        WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
            AND stored.delivery_id = requested_delivery AND stored.binding_digest = binding
            AND stored.outcome = result AND stored.evidence = proof - 'outcome'
    ) THEN
        RAISE EXCEPTION 'Free/busy source reference proof conflicts with its recorded result';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_freebusy_source_refs(uuid, bigint, bigint, uuid, jsonb)
FROM PUBLIC;

COMMIT;

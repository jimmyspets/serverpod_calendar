-- Apply once as schema owner after timezone_organizer_checkpoint_inputs_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_organizer_checkpoint_evidence (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    delivery_id uuid NOT NULL,
    family text NOT NULL DEFAULT 'organizerScheduling' CHECK (family = 'organizerScheduling'),
    binding_digest bytea NOT NULL CHECK (octet_length(binding_digest) = 32),
    outcome text NOT NULL CHECK (outcome IN ('pairedValid', 'blocked')),
    evidence jsonb NOT NULL,
    PRIMARY KEY (upgrade_id, scope_id, delivery_id),
    FOREIGN KEY (upgrade_id, scope_id, family, delivery_id)
        REFERENCES public.serverpod_calendar_timezone_delivery_work (upgrade_id, scope_id, family, delivery_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_organizer_checkpoint_evidence FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_record_timezone_organizer_checkpoints(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid, current_report jsonb, candidate_report jsonb
) RETURNS integer
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $record$
DECLARE
    captured jsonb;
    inputs jsonb;
    facts jsonb;
    report jsonb;
    proof jsonb;
    phase text;
    publication_kind text;
    current_kind text;
    proofs jsonb := '{}'::jsonb;
    result text;
    binding bytea;
    inserted integer;
BEGIN
    IF jsonb_typeof(current_report) IS DISTINCT FROM 'object'
        OR jsonb_typeof(candidate_report) IS DISTINCT FROM 'object'
        OR octet_length(current_report::text) > 8192
        OR octet_length(candidate_report::text) > 8192
    THEN
        RAISE EXCEPTION 'Invalid organizer checkpoint proof reports';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    captured := public.serverpod_calendar_read_timezone_organizer_checkpoint(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    inputs := (captured->>'checkpointInputJson')::jsonb;
    facts := (
        SELECT jsonb_object_agg(key, inputs->'deliveryEvidence'->key)
        FROM unnest(ARRAY[
            'upgradeId', 'generation', 'scopeId', 'scopeRevision', 'preparationRevision', 'deliveryId',
            'currentArtifact', 'candidateArtifact', 'profile', 'deliveryInputDigest', 'commandInputDigest'
        ]) AS fact(key)
    ) || jsonb_build_object(
        'publicationId', inputs #> '{publication,id}', 'payloadDigest', inputs #> '{publication,payloadDigest}',
        'checkpointInputDigest', captured->'checkpointInputDigest'
    );

    FOREACH phase IN ARRAY ARRAY['current', 'candidate'] LOOP
        report := CASE phase WHEN 'current' THEN current_report ELSE candidate_report END;
        proof := report - ARRAY(SELECT jsonb_object_keys(facts)) - 'validatedArtifact';
        IF report IS DISTINCT FROM facts || jsonb_build_object('validatedArtifact', phase) || proof THEN
            RAISE EXCEPTION 'Organizer checkpoint proof does not match the capture and artifact side';
        END IF;
        IF proof->>'outcome' = 'checkpointValid' THEN
            publication_kind := proof->>'publicationKind';
            IF publication_kind IS NULL OR publication_kind NOT IN (
                'request', 'seriesCancel', 'occurrenceCancel', 'occurrenceRestore', 'seriesReopen',
                'occurrenceRestoreWithMaster', 'rangeCancel', 'rangeRestore', 'informationPublish',
                'informationCancel', 'informationReopen', 'occurrenceAdd', 'occurrenceTimingUpdate'
            ) OR proof IS DISTINCT FROM jsonb_build_object('outcome', 'checkpointValid', 'publicationKind', publication_kind)
            THEN
                RAISE EXCEPTION 'Invalid organizer checkpoint publication kind';
            END IF;
            IF phase = 'current' THEN
                current_kind := publication_kind;
            ELSIF current_kind IS NOT NULL AND publication_kind <> current_kind THEN
                RAISE EXCEPTION 'Organizer checkpoint publication kind differs between artifacts';
            END IF;
        ELSIF proof IS DISTINCT FROM jsonb_build_object('outcome', 'blocked', 'reason', 'invalidRetainedCheckpoint') THEN
            RAISE EXCEPTION 'Invalid organizer checkpoint proof outcome';
        END IF;
        proofs := proofs || jsonb_build_object(phase, proof);
    END LOOP;

    result := CASE WHEN proofs #>> '{current,outcome}' = 'checkpointValid'
        AND proofs #>> '{candidate,outcome}' = 'checkpointValid' THEN 'pairedValid' ELSE 'blocked' END;
    binding := sha256(convert_to(facts::text, 'UTF8'));
    INSERT INTO public.serverpod_calendar_timezone_organizer_checkpoint_evidence
        (upgrade_id, scope_id, delivery_id, binding_digest, outcome, evidence)
    VALUES (requested_upgrade, requested_scope, requested_delivery, binding, result, proofs)
    ON CONFLICT (upgrade_id, scope_id, delivery_id) DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_organizer_checkpoint_evidence AS stored
        WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
            AND stored.delivery_id = requested_delivery AND stored.binding_digest = binding
            AND stored.outcome = result AND stored.evidence = proofs
    ) THEN
        RAISE EXCEPTION 'Organizer checkpoint proof conflicts with its recorded result';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_organizer_checkpoints(uuid, bigint, bigint, uuid, jsonb, jsonb)
FROM PUBLIC;

COMMIT;

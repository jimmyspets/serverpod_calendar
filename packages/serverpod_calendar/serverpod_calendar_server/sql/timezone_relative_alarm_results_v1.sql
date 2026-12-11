-- Apply once as schema owner after timezone_relative_alarm_inputs_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_relative_alarm_evidence (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    delivery_id uuid NOT NULL,
    family text NOT NULL DEFAULT 'alarmFiring' CHECK (family = 'alarmFiring'),
    binding_digest bytea NOT NULL CHECK (octet_length(binding_digest) = 32),
    outcome text NOT NULL CHECK (outcome IN ('unchanged', 'changed', 'blocked')),
    evidence jsonb NOT NULL,
    PRIMARY KEY (upgrade_id, scope_id, delivery_id),
    FOREIGN KEY (upgrade_id, scope_id, family, delivery_id)
        REFERENCES public.serverpod_calendar_timezone_delivery_work (upgrade_id, scope_id, family, delivery_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_relative_alarm_evidence FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_record_timezone_relative_alarm(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_firing uuid, current_report jsonb, candidate_report jsonb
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
    phase_result text;
    reason text;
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
        RAISE EXCEPTION 'Invalid relative alarm proof reports';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    captured := public.serverpod_calendar_read_timezone_relative_alarm_inputs(
        requested_upgrade, admitted_generation, requested_scope, requested_firing
    );
    inputs := (captured->>'relativeAlarmInputJson')::jsonb;
    facts := (
        SELECT jsonb_object_agg(key, inputs->'firingEvidence'->key)
        FROM unnest(ARRAY[
            'upgradeId', 'generation', 'scopeId', 'scopeRevision', 'preparationRevision', 'deliveryId', 'alarmId',
            'currentArtifact', 'candidateArtifact', 'profile', 'deliveryInputDigest',
            'alarmInputDigest', 'planInputDigest', 'firingInputDigest'
        ]) AS fact(key)
    ) || jsonb_build_object('relativeAlarmInputDigest', captured->'relativeAlarmInputDigest');

    FOREACH phase IN ARRAY ARRAY['current', 'candidate'] LOOP
        report := CASE phase WHEN 'current' THEN current_report ELSE candidate_report END;
        proof := report - ARRAY(SELECT jsonb_object_keys(facts)) - 'validatedArtifact';
        IF report IS DISTINCT FROM facts || jsonb_build_object('validatedArtifact', phase) || proof THEN
            RAISE EXCEPTION 'Relative alarm proof does not match the capture and artifact side';
        END IF;
        phase_result := proof->>'outcome';
        IF phase_result = 'blocked' THEN
            reason := proof->>'reason';
            IF reason IS NULL OR reason NOT IN (
                'parentUnavailable', 'invalidFiringIdentity', 'invalidRelativeAlarm',
                'unsupportedRelativeParent', 'parentInactive', 'planTimingChanged',
                'retainedFiringNotProjected', 'retainedDueMismatch', 'relativeWorkLimit'
            ) OR proof IS DISTINCT FROM jsonb_build_object('outcome', phase_result, 'reason', reason)
            THEN
                RAISE EXCEPTION 'Invalid relative alarm proof blocker';
            END IF;
        ELSIF phase_result IS NULL
            OR (phase_result <> 'timingMatches' AND NOT (phase = 'candidate' AND phase_result = 'timingChanged'))
            OR proof IS DISTINCT FROM jsonb_build_object('outcome', phase_result)
        THEN
            RAISE EXCEPTION 'Invalid relative alarm proof outcome';
        END IF;
        proofs := proofs || jsonb_build_object(phase, proof);
    END LOOP;

    result := CASE
        WHEN proofs #>> '{current,outcome}' <> 'timingMatches'
            OR proofs #>> '{candidate,outcome}' = 'blocked' THEN 'blocked'
        WHEN proofs #>> '{candidate,outcome}' = 'timingChanged' THEN 'changed'
        ELSE 'unchanged' END;
    binding := sha256(convert_to(facts::text, 'UTF8'));
    INSERT INTO public.serverpod_calendar_timezone_relative_alarm_evidence
        (upgrade_id, scope_id, delivery_id, binding_digest, outcome, evidence)
    VALUES (requested_upgrade, requested_scope, requested_firing, binding, result, proofs)
    ON CONFLICT (upgrade_id, scope_id, delivery_id) DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_relative_alarm_evidence AS stored
        WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
            AND stored.delivery_id = requested_firing AND stored.binding_digest = binding
            AND stored.outcome = result AND stored.evidence = proofs
    ) THEN
        RAISE EXCEPTION 'Relative alarm proof conflicts with its recorded result';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_relative_alarm(uuid, bigint, bigint, uuid, jsonb, jsonb)
FROM PUBLIC;

COMMIT;

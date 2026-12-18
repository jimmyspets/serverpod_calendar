-- Apply once as schema owner after timezone_fixed_alarm_inputs_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_fixed_alarm_evidence (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    delivery_id uuid NOT NULL,
    family text NOT NULL DEFAULT 'alarmFiring' CHECK (family = 'alarmFiring'),
    binding_digest bytea NOT NULL CHECK (octet_length(binding_digest) = 32),
    outcome text NOT NULL CHECK (outcome IN ('fixedTimingMatches', 'blocked')),
    reason text CHECK (reason IN (
        'invalidFiringWindow', 'invalidFiringIdentity', 'absoluteTriggerMismatch',
        'snoozeActionMismatch', 'unsupportedFixedAlarm', 'invalidFixedAlarm'
    )),
    CHECK ((outcome = 'blocked') = (reason IS NOT NULL)),
    PRIMARY KEY (upgrade_id, scope_id, delivery_id),
    FOREIGN KEY (upgrade_id, scope_id, family, delivery_id)
        REFERENCES public.serverpod_calendar_timezone_delivery_work (upgrade_id, scope_id, family, delivery_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_fixed_alarm_evidence FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_record_timezone_fixed_alarm(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_firing uuid, report jsonb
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
    IF jsonb_typeof(report) IS DISTINCT FROM 'object' OR octet_length(report::text) > 8192 THEN
        RAISE EXCEPTION 'Invalid fixed alarm proof report';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    captured := public.serverpod_calendar_read_timezone_fixed_alarm_inputs(
        requested_upgrade, admitted_generation, requested_scope, requested_firing
    );
    inputs := (captured->>'fixedAlarmInputJson')::jsonb;
    facts := (
        SELECT jsonb_object_agg(key, inputs->'firingEvidence'->key)
        FROM unnest(ARRAY[
            'upgradeId', 'generation', 'scopeId', 'scopeRevision', 'preparationRevision', 'deliveryId', 'alarmId',
            'currentArtifact', 'candidateArtifact', 'profile', 'deliveryInputDigest',
            'alarmInputDigest', 'planInputDigest', 'firingInputDigest'
        ]) AS fact(key)
    ) || jsonb_build_object('fixedAlarmInputDigest', captured->'fixedAlarmInputDigest');
    proof := report - ARRAY(SELECT jsonb_object_keys(facts));
    IF report IS DISTINCT FROM facts || proof THEN
        RAISE EXCEPTION 'Fixed alarm proof does not match the current capture';
    END IF;

    result := proof->>'outcome';
    blocker := proof->>'reason';
    IF result = 'fixedTimingMatches' THEN
        IF proof IS DISTINCT FROM jsonb_build_object('outcome', result) THEN
            RAISE EXCEPTION 'Invalid fixed alarm match';
        END IF;
    ELSIF result = 'blocked' THEN
        IF blocker IS NULL OR blocker NOT IN (
            'invalidFiringWindow', 'invalidFiringIdentity', 'absoluteTriggerMismatch',
            'snoozeActionMismatch', 'unsupportedFixedAlarm', 'invalidFixedAlarm'
        ) OR proof IS DISTINCT FROM jsonb_build_object('outcome', result, 'reason', blocker)
        THEN
            RAISE EXCEPTION 'Invalid fixed alarm proof blocker';
        END IF;
    ELSE
        RAISE EXCEPTION 'Invalid fixed alarm proof outcome';
    END IF;

    binding := sha256(convert_to(facts::text, 'UTF8'));
    INSERT INTO public.serverpod_calendar_timezone_fixed_alarm_evidence
        (upgrade_id, scope_id, delivery_id, binding_digest, outcome, reason)
    VALUES (requested_upgrade, requested_scope, requested_firing, binding, result, blocker)
    ON CONFLICT (upgrade_id, scope_id, delivery_id) DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_fixed_alarm_evidence AS stored
        WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
            AND stored.delivery_id = requested_firing AND stored.binding_digest = binding
            AND stored.outcome = result AND stored.reason IS NOT DISTINCT FROM blocker
    ) THEN
        RAISE EXCEPTION 'Fixed alarm proof conflicts with its recorded result';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_fixed_alarm(uuid, bigint, bigint, uuid, jsonb)
FROM PUBLIC;

COMMIT;

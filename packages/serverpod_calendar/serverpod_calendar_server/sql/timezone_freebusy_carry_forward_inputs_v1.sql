-- Apply as schema owner after timezone_freebusy_snapshot_results_v1.sql
-- and timezone_freebusy_source_ref_results_v1.sql.
BEGIN;

DROP FUNCTION IF EXISTS public.serverpod_calendar_read_timezone_freebusy_carry_forward(uuid, bigint, bigint, uuid);

DROP FUNCTION IF EXISTS public.serverpod_calendar_read_timezone_freebusy_carry_forward(uuid, bigint, bigint, uuid, integer, text);

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_freebusy_carry_forward(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_delivery uuid,
    retry_limit integer DEFAULT NULL, retry_audit_digest text DEFAULT NULL,
    withdrawal_audit_digest text DEFAULT NULL
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    observed jsonb;
    snapshot_capture jsonb;
    reference_capture jsonb;
    reference_input jsonb;
    snapshot_facts jsonb;
    reference_facts jsonb;
    snapshot_hash bytea;
    reference_hash bytea;
    snapshot_proof public.serverpod_calendar_timezone_freebusy_snapshot_evidence%ROWTYPE;
    reference_proof public.serverpod_calendar_timezone_freebusy_source_ref_evidence%ROWTYPE;
    current_command record;
    now_utc timestamp without time zone;
    binding jsonb;
    reviewed_retry jsonb;
BEGIN
    IF (retry_limit IS NULL) <> (retry_audit_digest IS NULL) THEN
        RAISE EXCEPTION 'Free/busy snapshot retry requires a complete transport audit reference';
    END IF;
    IF withdrawal_audit_digest IS NOT NULL
        AND (withdrawal_audit_digest !~ '^[0-9a-f]{64}$' OR retry_limit IS NOT NULL)
    THEN
        RAISE EXCEPTION 'Invalid free/busy withdrawal audit';
    END IF;
    IF retry_limit IS NOT NULL THEN
        reviewed_retry := public.serverpod_calendar_check_timezone_freebusy_nonacceptance(
            requested_upgrade, admitted_generation, requested_scope, requested_delivery, retry_limit, retry_audit_digest
        );
    END IF;
    observed := public.serverpod_calendar_read_timezone_freebusy_delivery_evidence(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    IF reviewed_retry IS NULL AND (observed->>'transportRequirement' IS DISTINCT FROM 'unattempted'
        OR observed->'observedAttempts' IS DISTINCT FROM '0'::jsonb)
    THEN
        RAISE EXCEPTION 'Free/busy carry-forward requires an unattempted delivery';
    END IF;
    IF observed->>'sourceRequirement' IS DISTINCT FROM 'snapshotProofRequired' THEN
        RAISE EXCEPTION 'Free/busy carry-forward requires a current publish or share snapshot';
    END IF;

    SELECT command.id AS command_id, command.action, command."timezoneIdentity" AS timezone_identity,
        command."calculationProfile" AS calculation_profile, command."expiresAt" AS command_expires,
        delivery."expiresAt" AS delivery_expires, delivery."nextAttemptAt" AS next_attempt,
        retained."expiresAt" AS retained_expires,
        sha256(convert_to(jsonb_build_array(
            command.arguments, command.stamp, delivery."recipientAddress", delivery."routeRef",
            delivery."authorityRef", command."expiresAt", delivery."expiresAt", delivery."nextAttemptAt",
            retained."payloadDigest", retained."headId", retained."expiresAt"
        )::text, 'UTF8')) AS routing_hash
    INTO current_command
    FROM public.serverpod_calendar_fb_delivery AS delivery
    JOIN public.serverpod_calendar_fb_command AS command
        ON command.id = delivery."commandId" AND command."scopeKey" = delivery."scopeKey"
        AND command."ownerKey" = delivery."ownerKey" AND command.generation = delivery.generation
    LEFT JOIN public.serverpod_calendar_fb_source AS retained
        ON retained.id = command."sourceId" AND retained."scopeKey" = command."scopeKey"
        AND retained."ownerKey" = command."ownerKey"
    WHERE delivery.id = requested_delivery AND (
        reviewed_retry IS NOT NULL OR (
            delivery.state = 'queued' AND delivery."attemptCount" = 0 AND delivery."leaseFence" = 0
            AND delivery."leaseOwner" IS NULL AND delivery."leaseToken" IS NULL AND delivery."leaseUntil" IS NULL
        )
    )
        AND delivery."terminalAt" IS NULL AND delivery."providerReceipt" IS NULL
        AND delivery."recipientAddress" IS NOT NULL AND delivery."routeRef" IS NOT NULL
        AND delivery."authorityRef" IS NOT NULL AND command.arguments IS NOT NULL
        AND command."terminalAt" IS NULL AND command."scrubbedAt" IS NULL
        AND command."calculationProfile" = 1 AND command."timezoneIdentity" ~ '^[0-9a-f]{64}$'
        AND (command.action = 'publish' AND command.method = 'publish' AND command."sourceId" IS NULL
            OR command.action = 'share' AND command.method = 'reply'
                AND retained.id IS NOT NULL AND retained.method = 'request'
                AND retained."purgedAt" IS NULL AND retained.payload IS NOT NULL
                AND octet_length(retained.payload) <= 262144
                AND retained."payloadDigest" = encode(sha256(convert_to(retained.payload, 'UTF8')), 'hex'));
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Free/busy carry-forward requires a queued delivery with a bound command and route';
    END IF;
    now_utc := clock_timestamp() AT TIME ZONE 'UTC';
    IF least(current_command.command_expires, current_command.delivery_expires, current_command.retained_expires)
        <= greatest(now_utc, current_command.next_attempt)
    THEN
        RAISE EXCEPTION 'Free/busy carry-forward requires time remaining on the delivery and command';
    END IF;

    snapshot_capture := public.serverpod_calendar_read_timezone_freebusy_snapshot_inputs(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    reference_capture := public.serverpod_calendar_read_timezone_freebusy_source_refs(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    reference_input := (reference_capture->>'sourceInputJson')::jsonb;
    IF snapshot_capture->'deliveryEvidence' IS DISTINCT FROM observed
        OR reference_input->'deliveryEvidence' IS DISTINCT FROM observed
        OR reference_input->>'inputBlocker' IS NOT NULL
    THEN
        RAISE EXCEPTION 'Free/busy carry-forward requires complete current snapshot and source inputs';
    END IF;
    snapshot_facts := (observed - ARRAY['family', 'sourceRequirement', 'observedAttempts', 'matchingAttempts'])
        || jsonb_build_object(
            'calendarId', snapshot_capture->'calendarId', 'calendarRevision', reference_input->'calendarRevision',
            'payloadDigest', snapshot_capture->'payloadDigest',
            'bookingInputDigest', snapshot_capture #> '{coverage,bookings,inputDigest}',
            'availabilityInputDigest', snapshot_capture #> '{coverage,availability,inputDigest}'
        );
    SELECT jsonb_object_agg(key, observed->key) INTO reference_facts
    FROM unnest(ARRAY[
        'upgradeId', 'generation', 'scopeId', 'scopeRevision', 'preparationRevision', 'deliveryId',
        'currentArtifact', 'candidateArtifact', 'profile', 'deliveryInputDigest', 'commandInputDigest'
    ]) AS fact(key);
    reference_facts := reference_facts || (reference_input - ARRAY['deliveryEvidence', 'inputBlocker', 'sources'])
        || jsonb_build_object('sourceInputDigest', reference_capture->'sourceInputDigest');
    snapshot_hash := sha256(convert_to(snapshot_facts::text, 'UTF8'));
    reference_hash := sha256(convert_to(reference_facts::text, 'UTF8'));

    SELECT * INTO snapshot_proof FROM public.serverpod_calendar_timezone_freebusy_snapshot_evidence
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope AND delivery_id = requested_delivery;
    SELECT * INTO reference_proof FROM public.serverpod_calendar_timezone_freebusy_source_ref_evidence
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope AND delivery_id = requested_delivery;
    IF snapshot_proof.outcome IS DISTINCT FROM
        (CASE WHEN withdrawal_audit_digest IS NULL THEN 'unchanged' ELSE 'changed' END)
        OR reference_proof.outcome IS DISTINCT FROM 'matched'
        OR snapshot_proof.binding_digest IS DISTINCT FROM snapshot_hash
        OR reference_proof.binding_digest IS DISTINCT FROM reference_hash
    THEN
        IF withdrawal_audit_digest IS NOT NULL THEN
            RAISE EXCEPTION 'Free/busy withdrawal requires changed snapshot and matched source proofs';
        END IF;
        RAISE EXCEPTION 'Free/busy carry-forward requires equivalent snapshot and matched source proofs';
    END IF;

    binding := snapshot_facts || jsonb_build_object(
        'commandId', current_command.command_id, 'action', current_command.action,
        'savedTimezoneIdentity', current_command.timezone_identity,
        'calculationProfile', current_command.calculation_profile,
        'routeBindingDigest', encode(current_command.routing_hash, 'hex'),
        'snapshotBindingDigest', encode(snapshot_hash, 'hex'),
        'sourceReferenceBindingDigest', encode(reference_hash, 'hex'),
        'snapshotResult', snapshot_proof.evidence, 'sourceReferenceResult', reference_proof.evidence
    );
    IF reviewed_retry IS NOT NULL THEN
        binding := binding || jsonb_build_object('retryInputDigest', reviewed_retry->'inputDigest');
    END IF;
    IF withdrawal_audit_digest IS NOT NULL THEN
        binding := binding || jsonb_build_object('withdrawalAuditDigest', withdrawal_audit_digest);
    END IF;
    RETURN binding || jsonb_build_object('carryForwardDigest', encode(sha256(convert_to(binding::text, 'UTF8')), 'hex'));
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_freebusy_carry_forward(uuid, bigint, bigint, uuid, integer, text, text)
FROM PUBLIC;

COMMIT;

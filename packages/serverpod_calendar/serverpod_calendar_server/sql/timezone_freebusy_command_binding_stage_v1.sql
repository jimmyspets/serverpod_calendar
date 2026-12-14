-- Apply as schema owner after timezone_freebusy_carry_forward_inputs_v1.sql.
BEGIN;

CREATE TABLE IF NOT EXISTS public.serverpod_calendar_timezone_freebusy_command_binding (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    command_id uuid NOT NULL,
    source_digest bytea NOT NULL CHECK (octet_length(source_digest) = 32),
    old_identity text NOT NULL CHECK (old_identity ~ '^[0-9a-f]{64}$'),
    target_identity text NOT NULL CHECK (target_identity ~ '^[0-9a-f]{64}$'),
    PRIMARY KEY (upgrade_id, scope_id, command_id),
    FOREIGN KEY (upgrade_id, scope_id)
        REFERENCES public.serverpod_calendar_timezone_scope_preparation (upgrade_id, scope_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_freebusy_command_binding FROM PUBLIC;

-- The owner supplies the reviewed output from both exact builds and the
-- exact delivery evidence and authority obtained in the same transaction.
CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_freebusy_command_binding(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_command uuid,
    old_build jsonb, candidate_build jsonb, authorized_deliveries jsonb
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    activation public.serverpod_calendar_timezone_activation%ROWTYPE;
    command public.serverpod_calendar_fb_command%ROWTYPE;
    delivery public.serverpod_calendar_fb_delivery%ROWTYPE;
    delivery_evidence jsonb;
    authority jsonb;
    retry_limit integer;
    retry_audit text;
    withdrawal_audit text;
    withdrawals jsonb := '[]'::jsonb;
    acceptance jsonb;
    covered_count integer := 0;
    expected_authority jsonb;
    bindings jsonb := '[]'::jsonb;
    sibling_count integer := 0;
    pending_count integer := 0;
    scope_key text;
    old_identity text;
    target_identity text;
    binding jsonb;
BEGIN
    IF jsonb_typeof(old_build) IS DISTINCT FROM 'object' OR octet_length(old_build::text) > 1024
        OR jsonb_typeof(candidate_build) IS DISTINCT FROM 'object' OR octet_length(candidate_build::text) > 1024
        OR jsonb_typeof(authorized_deliveries) IS DISTINCT FROM 'object'
        OR octet_length(authorized_deliveries::text) > 32768
    THEN
        RAISE EXCEPTION 'Invalid free/busy command binding inputs';
    END IF;
    old_identity := old_build->>'occurrenceIdentity';
    target_identity := candidate_build->>'occurrenceIdentity';
    IF (old_identity ~ '^[0-9a-f]{64}$' AND target_identity ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid free/busy occurrence identity';
    END IF;

    SELECT * INTO activation FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR SHARE;
    IF NOT FOUND OR activation.mode <> 'maintenance' OR activation.preparation_aborting
        OR activation."pendingUpgradeId" IS DISTINCT FROM requested_upgrade OR requested_upgrade IS NULL
        OR activation.generation IS DISTINCT FROM admitted_generation
        OR activation."activeCalculationProfile" IS DISTINCT FROM activation."candidateCalculationProfile"
        OR old_build IS DISTINCT FROM jsonb_build_object(
            'iana', activation."activeIanaRelease", 'sha256', activation."activeArtifactDigest",
            'profile', activation."activeCalculationProfile", 'occurrenceIdentity', old_identity
        )
        OR candidate_build IS DISTINCT FROM jsonb_build_object(
            'iana', activation."candidateIanaRelease", 'sha256', activation."candidateArtifactDigest",
            'profile', activation."candidateCalculationProfile", 'occurrenceIdentity', target_identity
        )
    THEN
        RAISE EXCEPTION 'Free/busy command binding requires the exact pending artifacts';
    END IF;
    SELECT scope."scopeKey" INTO scope_key
    FROM public.serverpod_calendar_timezone_scope_preparation AS prep
    JOIN public.serverpod_calendar_scope AS scope
        ON scope.id = prep.scope_id AND scope.revision = prep.captured_revision
    WHERE prep.upgrade_id = requested_upgrade AND prep.scope_id = requested_scope
    FOR SHARE OF scope;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Free/busy command binding requires the current captured scope';
    END IF;
    SELECT * INTO command FROM public.serverpod_calendar_fb_command
    WHERE id = requested_command AND "scopeKey" = scope_key;
    IF NOT FOUND OR command."timezoneIdentity" IS DISTINCT FROM old_identity
        OR command."calculationProfile" IS DISTINCT FROM 1
        OR command."terminalAt" IS NOT NULL OR command."scrubbedAt" IS NOT NULL
        OR command.action NOT IN ('publish', 'share')
    THEN
        RAISE EXCEPTION 'Free/busy command binding requires the current command and saved identity';
    END IF;

    FOR delivery IN
        SELECT * FROM public.serverpod_calendar_fb_delivery
        WHERE "commandId" = requested_command ORDER BY id LIMIT 65
    LOOP
        sibling_count := sibling_count + 1;
        IF sibling_count > 64 OR delivery."scopeKey" IS DISTINCT FROM scope_key
            OR delivery."ownerKey" IS DISTINCT FROM command."ownerKey"
            OR delivery.generation IS DISTINCT FROM command.generation
        THEN
            RAISE EXCEPTION 'Free/busy command binding has invalid sibling coverage';
        END IF;
        IF delivery."terminalAt" IS NOT NULL THEN
            IF delivery.state NOT IN ('accepted', 'failed', 'expired', 'superseded', 'withdrawn')
                OR delivery."leaseOwner" IS NOT NULL OR delivery."leaseToken" IS NOT NULL
                OR delivery."leaseUntil" IS NOT NULL
            THEN
                RAISE EXCEPTION 'Free/busy command binding has unresolved terminal sibling state';
            END IF;
            bindings := bindings || jsonb_build_array(jsonb_build_object(
                'deliveryId', delivery.id, 'state', delivery.state, 'terminalAt', delivery."terminalAt"
            ));
            CONTINUE;
        END IF;

        covered_count := covered_count + 1;
        authority := authorized_deliveries->(delivery.id::text);
        IF authority ? 'acceptanceAuditDigest' THEN
            IF authority IS DISTINCT FROM jsonb_build_object(
                'acceptanceAuditDigest', authority->>'acceptanceAuditDigest'
            ) THEN
                RAISE EXCEPTION 'Free/busy command sibling has conflicting outcomes';
            END IF;
            acceptance := public.serverpod_calendar_check_timezone_freebusy_acceptance(
                requested_upgrade, admitted_generation, requested_scope, delivery.id,
                authority->>'acceptanceAuditDigest'
            );
            bindings := bindings || jsonb_build_array(authority || acceptance);
            CONTINUE;
        END IF;

        pending_count := pending_count + 1;
        IF (authority->>'hostAuthorityDigest' ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
            RAISE EXCEPTION 'Free/busy command binding requires authority for every pending sibling';
        END IF;
        withdrawal_audit := authority->>'withdrawalAuditDigest';
        retry_limit := NULL;
        retry_audit := NULL;
        IF authority ?| ARRAY['retryLimit', 'retryAuditDigest'] THEN
            IF (jsonb_typeof(authority->'retryLimit') = 'number' AND (authority->>'retryLimit') ~ '^[1-8]$'
                AND jsonb_typeof(authority->'retryAuditDigest') = 'string'
                AND (authority->>'retryAuditDigest') ~ '^[0-9a-f]{64}$') IS NOT TRUE
            THEN
                RAISE EXCEPTION 'Invalid free/busy command sibling retry audit';
            END IF;
            retry_limit := (authority->>'retryLimit')::integer;
            retry_audit := authority->>'retryAuditDigest';
        END IF;
        delivery_evidence := public.serverpod_calendar_read_timezone_freebusy_carry_forward(
            requested_upgrade, admitted_generation, requested_scope, delivery.id, retry_limit, retry_audit,
            withdrawal_audit
        );
        expected_authority := jsonb_build_object(
            'carryForwardDigest', delivery_evidence->'carryForwardDigest',
            'hostAuthorityDigest', authority->>'hostAuthorityDigest'
        );
        IF retry_limit IS NOT NULL THEN
            expected_authority := expected_authority || jsonb_build_object(
                'retryLimit', retry_limit, 'retryAuditDigest', retry_audit
            );
        END IF;
        IF withdrawal_audit IS NOT NULL THEN
            expected_authority := expected_authority || jsonb_build_object('withdrawalAuditDigest', withdrawal_audit);
            withdrawals := withdrawals || jsonb_build_array(
                expected_authority || jsonb_build_object('deliveryId', delivery.id)
            );
        END IF;
        IF authority IS DISTINCT FROM expected_authority THEN
            RAISE EXCEPTION 'Free/busy command binding sibling evidence changed';
        END IF;
        bindings := bindings || jsonb_build_array(authority || jsonb_build_object('deliveryId', delivery.id));
    END LOOP;
    IF pending_count = 0 OR covered_count <> (SELECT count(*) FROM jsonb_object_keys(authorized_deliveries)) THEN
        RAISE EXCEPTION 'Free/busy command binding requires exact pending sibling coverage';
    END IF;

    IF jsonb_array_length(withdrawals) NOT IN (0, pending_count) THEN
        RAISE EXCEPTION 'Free/busy withdrawal requires one disposition for the whole pending snapshot';
    END IF;

    binding := jsonb_build_object(
        'upgradeId', requested_upgrade, 'generation', admitted_generation, 'scopeId', requested_scope,
        'preparationRevision', activation.preparation_revision, 'commandId', requested_command,
        'oldBuild', old_build, 'candidateBuild', candidate_build, 'siblings', bindings
    );
    RETURN jsonb_build_object('inputDigest', encode(sha256(convert_to(binding::text, 'UTF8')), 'hex'),
        'oldIdentity', old_identity, 'targetIdentity', target_identity, 'pendingCount', pending_count,
        'writeRows', CASE WHEN old_identity = target_identity OR jsonb_array_length(withdrawals) > 0 THEN 0 ELSE 1 END,
        'rewriteBytes', CASE WHEN old_identity = target_identity OR jsonb_array_length(withdrawals) > 0
            THEN 0 ELSE octet_length(target_identity) END)
        || CASE WHEN jsonb_array_length(withdrawals) > 0
            THEN jsonb_build_object('withdrawals', withdrawals) ELSE '{}'::jsonb END;
END;
$read$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_stage_timezone_freebusy_command_binding(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_command uuid,
    old_build jsonb, candidate_build jsonb, authorized_deliveries jsonb
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $stage$
DECLARE
    binding jsonb;
    inserted integer;
BEGIN
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    binding := public.serverpod_calendar_read_timezone_freebusy_command_binding(
        requested_upgrade, admitted_generation, requested_scope, requested_command,
        old_build, candidate_build, authorized_deliveries
    );
    INSERT INTO public.serverpod_calendar_timezone_freebusy_command_binding (
        upgrade_id, scope_id, command_id, source_digest, old_identity, target_identity
    ) VALUES (
        requested_upgrade, requested_scope, requested_command, decode(binding->>'inputDigest', 'hex'),
        binding->>'oldIdentity', binding->>'targetIdentity'
    ) ON CONFLICT DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_freebusy_command_binding
        WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope AND command_id = requested_command
            AND source_digest = decode(binding->>'inputDigest', 'hex')
            AND old_identity = binding->>'oldIdentity' AND target_identity = binding->>'targetIdentity'
    ) THEN
        RAISE EXCEPTION 'Free/busy command binding conflicts with the recorded stage';
    END IF;
    RETURN binding;
END;
$stage$;

-- Called by the final writer after its complete scope lock and a fresh
-- coordinated authorization of every pending delivery in this command.
CREATE OR REPLACE FUNCTION public.serverpod_calendar_check_timezone_freebusy_command_binding(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_command uuid,
    old_build jsonb, candidate_build jsonb, authorized_deliveries jsonb
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $check$
DECLARE
    binding jsonb;
BEGIN
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    binding := public.serverpod_calendar_read_timezone_freebusy_command_binding(
        requested_upgrade, admitted_generation, requested_scope, requested_command,
        old_build, candidate_build, authorized_deliveries
    );
    IF NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_freebusy_command_binding
        WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope AND command_id = requested_command
            AND source_digest = decode(binding->>'inputDigest', 'hex')
            AND old_identity = binding->>'oldIdentity' AND target_identity = binding->>'targetIdentity'
    ) THEN
        RAISE EXCEPTION 'Free/busy command binding requires an exact current stage';
    END IF;
    RETURN binding;
END;
$check$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_check_timezone_freebusy_command_binding(
    uuid, bigint, bigint, uuid, jsonb, jsonb, jsonb
) FROM PUBLIC;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_freebusy_command_binding(
    uuid, bigint, bigint, uuid, jsonb, jsonb, jsonb
) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_stage_timezone_freebusy_command_binding(
    uuid, bigint, bigint, uuid, jsonb, jsonb, jsonb
) FROM PUBLIC;

COMMIT;

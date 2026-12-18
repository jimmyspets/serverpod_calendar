-- Apply as schema owner after timezone_freebusy_delivery_evidence_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_freebusy_acceptance (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    delivery_id uuid NOT NULL,
    family text NOT NULL DEFAULT 'freeBusy' CHECK (family = 'freeBusy'),
    input_digest bytea NOT NULL CHECK (octet_length(input_digest) = 32),
    audit_digest bytea NOT NULL CHECK (octet_length(audit_digest) = 32),
    provider_receipt text NOT NULL CHECK (octet_length(provider_receipt) BETWEEN 1 AND 512),
    PRIMARY KEY (upgrade_id, scope_id, delivery_id),
    FOREIGN KEY (upgrade_id, scope_id, family, delivery_id)
        REFERENCES public.serverpod_calendar_timezone_delivery_work (upgrade_id, scope_id, family, delivery_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_freebusy_acceptance FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_read_timezone_freebusy_acceptance(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_delivery uuid
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $read$
DECLARE
    observed jsonb;
    delivery public.serverpod_calendar_fb_delivery%ROWTYPE;
    command public.serverpod_calendar_fb_command%ROWTYPE;
    attempt public.serverpod_calendar_fb_attempt%ROWTYPE;
    latest public.serverpod_calendar_fb_attempt%ROWTYPE;
    ledger jsonb := '[]'::jsonb;
    ordinal integer := 0;
    binding jsonb;
BEGIN
    observed := public.serverpod_calendar_read_timezone_freebusy_delivery_evidence(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    IF observed->>'transportRequirement' IS DISTINCT FROM 'requiresReview'
        OR observed->>'sourceRequirement' NOT IN ('snapshotProofRequired', 'sourceAndRouteProofRequired')
    THEN
        RAISE EXCEPTION 'Free/busy acceptance requires a current interrupted submission';
    END IF;
    SELECT * INTO STRICT delivery FROM public.serverpod_calendar_fb_delivery WHERE id = requested_delivery;
    SELECT * INTO STRICT command FROM public.serverpod_calendar_fb_command WHERE id = delivery."commandId";
    IF octet_length(command.arguments) > 16384 THEN
        RAISE EXCEPTION 'Free/busy acceptance command arguments exceed their bound';
    END IF;

    IF delivery."leaseUntil" > clock_timestamp() AT TIME ZONE 'UTC' THEN
        RAISE EXCEPTION 'Free/busy acceptance requires a drained claim';
    END IF;
    IF delivery."terminalAt" IS NOT NULL OR delivery."providerReceipt" IS NOT NULL
        OR delivery."recipientAddress" IS NULL OR delivery."routeRef" IS NULL OR delivery."authorityRef" IS NULL
        OR delivery."attemptCount" NOT BETWEEN 1 AND 64 OR delivery."leaseFence" <> delivery."attemptCount"
        OR NOT (
            delivery.state = 'submitting' AND delivery."leaseOwner" IS NOT NULL
                AND delivery."leaseToken" IS NOT NULL AND delivery."leaseUntil" IS NOT NULL
            OR delivery.state = 'queued' AND delivery."leaseOwner" IS NULL
                AND delivery."leaseToken" IS NULL AND delivery."leaseUntil" IS NULL
        )
    THEN
        RAISE EXCEPTION 'Free/busy acceptance requires an exact nonterminal attempt and lease state';
    END IF;

    FOR attempt IN
        SELECT row.* FROM public.serverpod_calendar_fb_attempt AS row
        WHERE row."deliveryId" = requested_delivery ORDER BY row.generation, row.ordinal LIMIT 65
    LOOP
        ordinal := ordinal + 1;
        IF ordinal > delivery."attemptCount" OR attempt.ordinal <> ordinal
            OR attempt.generation <> delivery.generation OR attempt."scopeKey" <> delivery."scopeKey"
            OR attempt."ownerKey" <> delivery."ownerKey" OR attempt."payloadDigest" <> command."payloadDigest"
            OR (ordinal < delivery."attemptCount" AND (
                attempt."finishedAt" IS NULL OR attempt.outcome NOT IN ('uncertain', 'transientFailure')
                OR attempt.outcome IS NULL
            ))
        THEN
            RAISE EXCEPTION 'Free/busy acceptance has an incomplete or conflicting attempt ledger';
        END IF;
        ledger := ledger || jsonb_build_array(to_jsonb(attempt));
        latest := attempt;
    END LOOP;
    IF ordinal <> delivery."attemptCount" OR latest.id IS NULL
        OR (delivery.state = 'submitting' AND latest."leaseOwner" IS DISTINCT FROM delivery."leaseOwner")
        OR (delivery.state = 'queued' AND latest."finishedAt" IS NULL)
        OR (latest."finishedAt" IS NULL AND latest.outcome IS NOT NULL)
        OR (latest."finishedAt" IS NOT NULL AND latest.outcome IS DISTINCT FROM 'uncertain')
    THEN
        RAISE EXCEPTION 'Free/busy acceptance requires the exact interrupted latest attempt';
    END IF;

    binding := observed || jsonb_build_object(
        'commandId', command.id, 'attemptId', latest.id, 'attemptOrdinal', latest.ordinal,
        'leaseFence', delivery."leaseFence", 'payloadDigest', command."payloadDigest",
        'commandStateDigest', encode(sha256(convert_to(jsonb_build_array(
            command."commandId", command."criteriaDigest", command.method, command.stamp,
            command.arguments, command."expiresAt", command."byteCount"
        )::text, 'UTF8')), 'hex'),
        'ledgerDigest', encode(sha256(convert_to(ledger::text, 'UTF8')), 'hex'),
        'routeDigest', encode(sha256(convert_to(jsonb_build_array(
            delivery."recipientAddress", delivery."routeRef", delivery."authorityRef"
        )::text, 'UTF8')), 'hex'),
        'deliveryStateDigest', encode(sha256(convert_to(to_jsonb(delivery)::text, 'UTF8')), 'hex')
    );
    RETURN binding || jsonb_build_object('inputDigest', encode(sha256(convert_to(binding::text, 'UTF8')), 'hex'));
END;
$read$;

-- The schema owner calls this after verifying the exact attempt against the
-- host transport audit and authorizing its route in the coordinated transaction.
CREATE FUNCTION public.serverpod_calendar_stage_timezone_freebusy_acceptance(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_delivery uuid,
    verified_acceptance jsonb, host_audit_digest text, exact_receipt text
) RETURNS text
LANGUAGE plpgsql SET search_path = pg_catalog
AS $stage$
DECLARE
    captured jsonb;
    captured_digest bytea;
    inserted integer;
BEGIN
    IF (host_audit_digest ~ '^[0-9a-f]{64}$' AND octet_length(exact_receipt) BETWEEN 1 AND 512) IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid free/busy transport audit or receipt';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    captured := public.serverpod_calendar_read_timezone_freebusy_acceptance(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    IF verified_acceptance IS DISTINCT FROM jsonb_build_object(
        'outcome', 'accepted', 'inputDigest', captured->'inputDigest', 'attemptId', captured->'attemptId',
        'leaseFence', captured->'leaseFence', 'payloadDigest', captured->'payloadDigest', 'routeDigest', captured->'routeDigest'
    ) THEN
        RAISE EXCEPTION 'Free/busy transport audit does not match the captured attempt';
    END IF;
    captured_digest := decode(captured->>'inputDigest', 'hex');
    INSERT INTO public.serverpod_calendar_timezone_freebusy_acceptance (
        upgrade_id, scope_id, delivery_id, input_digest, audit_digest, provider_receipt
    ) VALUES (
        requested_upgrade, requested_scope, requested_delivery, captured_digest,
        decode(host_audit_digest, 'hex'), exact_receipt
    ) ON CONFLICT DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_freebusy_acceptance AS saved
        WHERE saved.upgrade_id = requested_upgrade AND saved.scope_id = requested_scope
            AND saved.delivery_id = requested_delivery AND saved.input_digest = captured_digest
            AND saved.audit_digest = decode(host_audit_digest, 'hex') AND saved.provider_receipt = exact_receipt
    ) THEN
        RAISE EXCEPTION 'Free/busy acceptance conflicts with the recorded disposition';
    END IF;
    RETURN captured->>'inputDigest';
END;
$stage$;

CREATE FUNCTION public.serverpod_calendar_check_timezone_freebusy_acceptance(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_delivery uuid,
    host_audit_digest text
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $check$
DECLARE
    captured jsonb;
    saved_receipt text;
BEGIN
    IF (host_audit_digest ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid free/busy transport audit digest';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    captured := public.serverpod_calendar_read_timezone_freebusy_acceptance(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    SELECT saved.provider_receipt INTO saved_receipt
    FROM public.serverpod_calendar_timezone_freebusy_acceptance AS saved
    WHERE saved.upgrade_id = requested_upgrade AND saved.scope_id = requested_scope
        AND saved.delivery_id = requested_delivery AND saved.input_digest = decode(captured->>'inputDigest', 'hex')
        AND saved.audit_digest = decode(host_audit_digest, 'hex');
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Free/busy acceptance requires a current disposition and transport audit';
    END IF;
    RETURN jsonb_build_object(
        'commandId', captured->'commandId', 'deliveryId', captured->'deliveryId',
        'leaseFence', captured->'leaseFence', 'inputDigest', captured->'inputDigest',
        'receiptBytes', octet_length(saved_receipt)
    );
END;
$check$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_freebusy_acceptance(uuid, bigint, bigint, uuid)
    FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_stage_timezone_freebusy_acceptance(uuid, bigint, bigint, uuid, jsonb, text, text)
    FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_check_timezone_freebusy_acceptance(uuid, bigint, bigint, uuid, text)
    FROM PUBLIC;

COMMIT;

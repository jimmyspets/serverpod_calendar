-- Install after timezone_organizer_delivery_evidence_v1.sql.
BEGIN;

CREATE TABLE IF NOT EXISTS public.serverpod_calendar_timezone_organizer_transport (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    delivery_id uuid NOT NULL,
    family text NOT NULL DEFAULT 'organizerScheduling' CHECK (family = 'organizerScheduling'),
    input_digest text NOT NULL CHECK (input_digest ~ '^[0-9a-f]{64}$'),
    audit_digest text NOT NULL CHECK (audit_digest ~ '^[0-9a-f]{64}$'),
    disposition text NOT NULL CHECK (disposition IN ('accepted', 'retry')),
    retry_limit integer CHECK (retry_limit BETWEEN 1 AND 32),
    provider_receipt text CHECK (octet_length(provider_receipt) BETWEEN 1 AND 512 AND provider_receipt !~ '[[:cntrl:]]'),
    PRIMARY KEY (upgrade_id, scope_id, delivery_id),
    FOREIGN KEY (upgrade_id, scope_id, family, delivery_id)
        REFERENCES public.serverpod_calendar_timezone_delivery_work (upgrade_id, scope_id, family, delivery_id),
    CHECK ((disposition = 'accepted' AND provider_receipt IS NOT NULL AND retry_limit IS NULL)
        OR (disposition = 'retry' AND provider_receipt IS NULL AND retry_limit IS NOT NULL))
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_organizer_transport FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_organizer_transport(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_delivery uuid
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $read$
DECLARE
    observed jsonb;
    delivery public.serverpod_calendar_scheduling_delivery%ROWTYPE;
    publication public.serverpod_calendar_scheduling_publication%ROWTYPE;
    attempt public.serverpod_calendar_scheduling_attempt%ROWTYPE;
    latest public.serverpod_calendar_scheduling_attempt%ROWTYPE;
    prior_fence bigint := 0;
    ordinal integer := 0;
    ledger jsonb := '[]'::jsonb;
    not_accepted jsonb := '{}'::jsonb;
    binding jsonb;
BEGIN
    observed := public.serverpod_calendar_read_timezone_organizer_delivery_evidence(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    IF observed->>'sourceRequirement' IS DISTINCT FROM 'publicationProjectionRequired'
        OR observed->>'transportRequirement' IS DISTINCT FROM 'requiresReview' THEN
        RAISE EXCEPTION 'Organizer transport requires a current interrupted publication delivery';
    END IF;
    SELECT * INTO STRICT delivery FROM public.serverpod_calendar_scheduling_delivery WHERE id = requested_delivery;
    SELECT * INTO STRICT publication FROM public.serverpod_calendar_scheduling_publication
    WHERE id = delivery."publicationId";
    IF delivery."terminalAt" IS NOT NULL OR delivery."attemptCount" NOT BETWEEN 1 AND 32
        OR (
            delivery.state = 'claimed' AND delivery."leaseOwner" IS NOT NULL
                AND delivery."leaseToken" IS NOT NULL
                AND delivery."leaseUntil" <= clock_timestamp() AT TIME ZONE 'UTC'
            OR delivery.state = 'pending' AND delivery."leaseOwner" IS NULL
                AND delivery."leaseToken" IS NULL AND delivery."leaseUntil" IS NULL
        ) IS NOT TRUE THEN
        RAISE EXCEPTION 'Organizer transport requires a drained and nonterminal delivery';
    END IF;
    FOR attempt IN
        SELECT * FROM public.serverpod_calendar_scheduling_attempt
        WHERE "deliveryId" = requested_delivery ORDER BY "attemptNumber" LIMIT 33
    LOOP
        ordinal := ordinal + 1;
        IF ordinal > delivery."attemptCount" OR attempt."attemptNumber" <> ordinal
            OR attempt."leaseFence" <= prior_fence
            OR (ordinal < delivery."attemptCount" AND (
                attempt."finishedAt" IS NULL OR attempt.outcome NOT IN ('uncertain', 'notSubmitted', 'transientFailure')
            ))
            OR (attempt."adapterReceipt" IS NOT NULL AND octet_length(attempt."adapterReceipt") > 512)
            OR (attempt."resultCode" IS NOT NULL AND octet_length(attempt."resultCode") > 256)
        THEN
            RAISE EXCEPTION 'Organizer transport has an incomplete or conflicting attempt ledger';
        END IF;
        ledger := ledger || jsonb_build_array(to_jsonb(attempt));
        not_accepted := not_accepted || jsonb_build_object(attempt.id::text, 'notAccepted');
        latest := attempt;
        prior_fence := attempt."leaseFence";
    END LOOP;
    IF ordinal <> delivery."attemptCount" OR latest.id IS NULL
        OR latest."leaseFence" <> delivery."leaseFence"
        OR (delivery.state = 'claimed' AND latest."leaseToken" IS DISTINCT FROM delivery."leaseToken")
        OR (
            latest."finishedAt" IS NULL AND latest.outcome = 'started' AND delivery.state = 'claimed'
            OR latest."finishedAt" IS NOT NULL AND latest.outcome = 'uncertain'
        ) IS NOT TRUE THEN
        RAISE EXCEPTION 'Organizer transport requires the exact interrupted latest attempt';
    END IF;

    binding := observed || jsonb_build_object(
        'publicationId', publication.id, 'deliveryKey', delivery."deliveryKey", 'attemptId', latest.id,
        'leaseFence', delivery."leaseFence", 'attemptCount', delivery."attemptCount",
        'payloadDigest', publication."payloadDigest",
        'ledgerDigest', encode(sha256(convert_to(ledger::text, 'UTF8')), 'hex'),
        'deliveryDigest', encode(sha256(convert_to(to_jsonb(delivery)::text, 'UTF8')), 'hex'),
        'attemptIds', ARRAY(SELECT key FROM jsonb_object_keys(not_accepted) AS ids(key) ORDER BY key),
        'requiresLeaseReset', delivery.state = 'claimed'
    );
    RETURN binding || jsonb_build_object('inputDigest', encode(sha256(convert_to(binding::text, 'UTF8')), 'hex'));
END;
$read$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_check_timezone_organizer_retry_limit(
    requested_delivery uuid, retry_limit integer
) RETURNS void
LANGUAGE plpgsql SET search_path = pg_catalog
AS $limit$
BEGIN
    IF (retry_limit BETWEEN 1 AND 32) IS NOT TRUE OR NOT EXISTS (
        SELECT FROM public.serverpod_calendar_scheduling_delivery AS delivery
        JOIN public.serverpod_calendar_scheduling_publication AS publication ON publication.id = delivery."publicationId"
        WHERE delivery.id = requested_delivery AND delivery."attemptCount" < retry_limit
            AND delivery."leaseFence" < 9007199254740991
            AND publication."expiresAt" > greatest(delivery."nextAttemptAt", clock_timestamp() AT TIME ZONE 'UTC')
    ) THEN
        RAISE EXCEPTION 'Organizer retry requires remaining attempts and time';
    END IF;
END;
$limit$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_stage_timezone_organizer_transport(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_delivery uuid,
    verified_report jsonb, host_audit text, receipt text DEFAULT NULL, configured_retry_limit integer DEFAULT NULL
) RETURNS text
LANGUAGE plpgsql SET search_path = pg_catalog
AS $stage$
DECLARE
    captured jsonb;
    expected jsonb;
    action text := verified_report->>'disposition';
    inserted integer;
BEGIN
    IF jsonb_typeof(verified_report) IS DISTINCT FROM 'object' OR octet_length(verified_report::text) > 16384
        OR (host_audit ~ '^[0-9a-f]{64}$') IS NOT TRUE
        OR (action IN ('accepted', 'retry')) IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid organizer transport audit';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    captured := public.serverpod_calendar_read_timezone_organizer_transport(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    expected := jsonb_build_object('disposition', action, 'inputDigest', captured->'inputDigest');
    IF action = 'accepted' THEN
        IF (octet_length(receipt) BETWEEN 1 AND 512 AND receipt !~ '[[:cntrl:]]') IS NOT TRUE
            OR configured_retry_limit IS NOT NULL THEN
            RAISE EXCEPTION 'Organizer acceptance requires a verified provider receipt';
        END IF;
        expected := expected || jsonb_build_object('attemptId', captured->'attemptId');
    ELSE
        IF receipt IS NOT NULL THEN
            RAISE EXCEPTION 'Organizer retry cannot record a provider acceptance receipt';
        END IF;
        PERFORM public.serverpod_calendar_check_timezone_organizer_retry_limit(requested_delivery, configured_retry_limit);
        expected := expected || jsonb_build_object('outcomes', (
            SELECT jsonb_object_agg(value, 'notAccepted'::text)
            FROM jsonb_array_elements_text(captured->'attemptIds')
        ));
    END IF;
    IF verified_report IS DISTINCT FROM expected THEN
        RAISE EXCEPTION 'Organizer transport audit does not match the captured attempts';
    END IF;
    INSERT INTO public.serverpod_calendar_timezone_organizer_transport (
        upgrade_id, scope_id, delivery_id, input_digest, audit_digest, disposition, provider_receipt, retry_limit
    ) VALUES (requested_upgrade, requested_scope, requested_delivery, captured->>'inputDigest',
        host_audit, action, receipt, configured_retry_limit)
    ON CONFLICT DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_organizer_transport AS saved
        WHERE saved.upgrade_id = requested_upgrade AND saved.scope_id = requested_scope
            AND saved.delivery_id = requested_delivery AND saved.input_digest = captured->>'inputDigest'
            AND saved.audit_digest = host_audit AND saved.disposition = action
            AND saved.provider_receipt IS NOT DISTINCT FROM receipt
            AND saved.retry_limit IS NOT DISTINCT FROM configured_retry_limit
    ) THEN
        RAISE EXCEPTION 'Organizer transport audit conflicts with the recorded disposition';
    END IF;
    RETURN captured->>'inputDigest';
END;
$stage$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_check_timezone_organizer_transport(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_delivery uuid,
    host_audit text, configured_retry_limit integer DEFAULT NULL
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $check$
DECLARE
    captured jsonb;
    saved public.serverpod_calendar_timezone_organizer_transport%ROWTYPE;
BEGIN
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    captured := public.serverpod_calendar_read_timezone_organizer_transport(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    SELECT * INTO saved FROM public.serverpod_calendar_timezone_organizer_transport AS stage
    WHERE stage.upgrade_id = requested_upgrade AND stage.scope_id = requested_scope
        AND stage.delivery_id = requested_delivery AND stage.input_digest = captured->>'inputDigest'
        AND stage.audit_digest = host_audit AND stage.retry_limit IS NOT DISTINCT FROM configured_retry_limit;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Organizer transport requires an exact current audited disposition';
    END IF;
    IF saved.disposition = 'retry' THEN
        PERFORM public.serverpod_calendar_check_timezone_organizer_retry_limit(requested_delivery, configured_retry_limit);
    END IF;
    RETURN jsonb_build_object(
        'scopeId', requested_scope, 'deliveryId', requested_delivery, 'publicationId', captured->'publicationId',
        'inputDigest', captured->'inputDigest', 'disposition', saved.disposition,
        'attemptId', captured->'attemptId', 'leaseFence', captured->'leaseFence',
        'requiresLeaseReset', captured->'requiresLeaseReset', 'auditDigest', saved.audit_digest
    );
END;
$check$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_organizer_transport(uuid, bigint, bigint, uuid) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_check_timezone_organizer_retry_limit(uuid, integer) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_stage_timezone_organizer_transport(uuid, bigint, bigint, uuid, jsonb, text, text, integer) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_check_timezone_organizer_transport(uuid, bigint, bigint, uuid, text, integer) FROM PUBLIC;

COMMIT;

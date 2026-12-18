-- Apply as schema owner after timezone_freebusy_delivery_evidence_v1.sql.
BEGIN;

CREATE TABLE IF NOT EXISTS public.serverpod_calendar_timezone_freebusy_data_free (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    delivery_id uuid NOT NULL,
    family text NOT NULL DEFAULT 'freeBusy' CHECK (family = 'freeBusy'),
    input_digest bytea NOT NULL CHECK (octet_length(input_digest) = 32),
    authority_digest bytea NOT NULL CHECK (octet_length(authority_digest) = 32),
    PRIMARY KEY (upgrade_id, scope_id, delivery_id),
    FOREIGN KEY (upgrade_id, scope_id, family, delivery_id)
        REFERENCES public.serverpod_calendar_timezone_delivery_work (upgrade_id, scope_id, family, delivery_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_freebusy_data_free FROM PUBLIC;

-- Replace the earlier signatures on an existing maintenance installation.
DROP FUNCTION IF EXISTS public.serverpod_calendar_check_timezone_freebusy_data_free(uuid, bigint, bigint, uuid, text);
DROP FUNCTION IF EXISTS public.serverpod_calendar_stage_timezone_freebusy_data_free(uuid, bigint, bigint, uuid, jsonb, jsonb, text);
DROP FUNCTION IF EXISTS public.serverpod_calendar_read_timezone_freebusy_data_free(uuid, bigint, bigint, uuid);

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_freebusy_data_free(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_delivery uuid,
    retry_limit integer DEFAULT NULL, retry_audit_digest text DEFAULT NULL
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $read$
DECLARE
    observed jsonb;
    delivery public.serverpod_calendar_fb_delivery%ROWTYPE;
    command public.serverpod_calendar_fb_command%ROWTYPE;
    source public.serverpod_calendar_fb_source%ROWTYPE;
    head public.serverpod_calendar_fb_request_head%ROWTYPE;
    binding jsonb;
    reviewed_retry jsonb;
BEGIN
    IF (retry_limit IS NULL) <> (retry_audit_digest IS NULL) THEN
        RAISE EXCEPTION 'Data-free retry requires a complete transport audit reference';
    END IF;
    IF retry_limit IS NOT NULL THEN
        reviewed_retry := public.serverpod_calendar_check_timezone_freebusy_nonacceptance(
            requested_upgrade, admitted_generation, requested_scope, requested_delivery, retry_limit, retry_audit_digest
        );
    END IF;
    observed := public.serverpod_calendar_read_timezone_freebusy_delivery_evidence(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    IF reviewed_retry IS NULL AND observed->>'transportRequirement' IS DISTINCT FROM 'unattempted' THEN
        RAISE EXCEPTION 'Data-free carry-forward requires an unattempted delivery';
    END IF;
    IF observed->>'sourceRequirement' IS DISTINCT FROM 'sourceAndRouteProofRequired' THEN
        RAISE EXCEPTION 'Data-free carry-forward requires a current request or refusal';
    END IF;
    SELECT * INTO STRICT delivery FROM public.serverpod_calendar_fb_delivery WHERE id = requested_delivery;
    SELECT * INTO STRICT command FROM public.serverpod_calendar_fb_command WHERE id = delivery."commandId";
    IF (reviewed_retry IS NULL AND (
            delivery.state <> 'queued' OR delivery."attemptCount" <> 0 OR delivery."leaseFence" <> 0
            OR delivery."leaseOwner" IS NOT NULL OR delivery."leaseToken" IS NOT NULL OR delivery."leaseUntil" IS NOT NULL
        ))
        OR delivery."terminalAt" IS NOT NULL OR delivery."providerReceipt" IS NOT NULL
        OR delivery."recipientAddress" IS NULL OR delivery."routeRef" IS NULL OR delivery."authorityRef" IS NULL
        OR command.arguments IS NULL OR octet_length(command.arguments) > 16384
        OR command."calendarId" IS NULL OR command."timezoneIdentity" IS NOT NULL
        OR command."calculationProfile" IS NOT NULL OR command."parentSettingsDigest" IS NOT NULL
        OR EXISTS (SELECT FROM public.serverpod_calendar_fb_source_ref WHERE "commandId" = command.id)
        OR NOT (command.action = 'request' AND command.method = 'request' AND command."sourceId" IS NULL
            OR command.action = 'refuse' AND command.method = 'reply' AND command."sourceId" IS NOT NULL)
    THEN
        RAISE EXCEPTION 'Data-free carry-forward requires a queued command without snapshot state';
    END IF;

    IF command.action = 'refuse' THEN
        SELECT * INTO source FROM public.serverpod_calendar_fb_source WHERE id = command."sourceId";
        IF NOT FOUND OR source."scopeKey" <> command."scopeKey" OR source."ownerKey" <> command."ownerKey"
            OR source.method <> 'request' OR source."purgedAt" IS NOT NULL OR source.payload IS NULL
            OR octet_length(source.payload) > 262144
            OR source."payloadDigest" IS DISTINCT FROM encode(sha256(convert_to(source.payload, 'UTF8')), 'hex')
        THEN
            RAISE EXCEPTION 'Data-free refusal requires the exact retained request';
        END IF;
        SELECT * INTO head FROM public.serverpod_calendar_fb_request_head WHERE id = source."headId";
        IF NOT FOUND OR head."scopeKey" <> command."scopeKey" OR head."ownerKey" <> command."ownerKey"
            OR head."purgedAt" IS NOT NULL OR head.conflicted
            OR head."currentSourceId" IS DISTINCT FROM source.id OR head."latestCommandId" IS DISTINCT FROM command.id
            OR head."calendarId" IS DISTINCT FROM command."calendarId"
            OR head."bindingRef" IS DISTINCT FROM delivery."authorityRef"
            OR head."requesterAddress" IS DISTINCT FROM delivery."recipientAddress"
        THEN
            RAISE EXCEPTION 'Data-free refusal requires the current request head';
        END IF;
    END IF;
    IF least(command."expiresAt", delivery."expiresAt", source."expiresAt", head."expiresAt")
        <= greatest(clock_timestamp() AT TIME ZONE 'UTC', delivery."nextAttemptAt")
    THEN
        RAISE EXCEPTION 'Data-free carry-forward requires time remaining';
    END IF;

    binding := observed || jsonb_build_object(
        'commandId', command.id, 'action', command.action,
        'rowDigest', encode(sha256(convert_to(jsonb_build_array(
            to_jsonb(command) - ARRAY['payload', 'receipt'], to_jsonb(delivery),
            to_jsonb(source) - ARRAY['payload', 'header'], to_jsonb(head)
        )::text, 'UTF8')), 'hex')
    );
    IF reviewed_retry IS NOT NULL THEN
        binding := binding || jsonb_build_object('retryInputDigest', reviewed_retry->'inputDigest');
    END IF;
    RETURN binding || jsonb_build_object('inputDigest', encode(sha256(convert_to(binding::text, 'UTF8')), 'hex'));
END;
$read$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_stage_timezone_freebusy_data_free(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_delivery uuid,
    current_report jsonb, candidate_report jsonb, host_authority_digest text,
    retry_limit integer DEFAULT NULL, retry_audit_digest text DEFAULT NULL
) RETURNS text
LANGUAGE plpgsql SET search_path = pg_catalog
AS $stage$
DECLARE
    captured jsonb;
    review_digest text;
    inserted integer;
BEGIN
    IF (host_authority_digest ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid data-free authority digest';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    captured := public.serverpod_calendar_read_timezone_freebusy_data_free(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery, retry_limit, retry_audit_digest
    );
    review_digest := captured->>'inputDigest';
    IF current_report IS DISTINCT FROM jsonb_build_object(
        'artifact', captured->'currentArtifact', 'profile', captured->'profile', 'inputDigest', review_digest
    ) OR candidate_report IS DISTINCT FROM jsonb_build_object(
        'artifact', captured->'candidateArtifact', 'profile', captured->'profile', 'inputDigest', review_digest
    ) THEN
        RAISE EXCEPTION 'Data-free carry-forward requires both exact artifact reports';
    END IF;
    INSERT INTO public.serverpod_calendar_timezone_freebusy_data_free (
        upgrade_id, scope_id, delivery_id, input_digest, authority_digest
    ) VALUES (
        requested_upgrade, requested_scope, requested_delivery,
        decode(review_digest, 'hex'), decode(host_authority_digest, 'hex')
    ) ON CONFLICT DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_freebusy_data_free AS saved
        WHERE saved.upgrade_id = requested_upgrade AND saved.scope_id = requested_scope
            AND saved.delivery_id = requested_delivery AND saved.input_digest = decode(review_digest, 'hex')
            AND saved.authority_digest = decode(host_authority_digest, 'hex')
    ) THEN
        RAISE EXCEPTION 'Data-free carry-forward conflicts with the recorded disposition';
    END IF;
    RETURN review_digest;
END;
$stage$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_check_timezone_freebusy_data_free(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_delivery uuid,
    host_authority_digest text,
    retry_limit integer DEFAULT NULL, retry_audit_digest text DEFAULT NULL
) RETURNS void
LANGUAGE plpgsql SET search_path = pg_catalog
AS $check$
DECLARE
    captured jsonb;
BEGIN
    IF (host_authority_digest ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid data-free authority digest';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    captured := public.serverpod_calendar_read_timezone_freebusy_data_free(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery, retry_limit, retry_audit_digest
    );
    IF NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_freebusy_data_free AS saved
        WHERE saved.upgrade_id = requested_upgrade AND saved.scope_id = requested_scope
            AND saved.delivery_id = requested_delivery AND saved.input_digest = decode(captured->>'inputDigest', 'hex')
            AND saved.authority_digest = decode(host_authority_digest, 'hex')
    ) THEN
        RAISE EXCEPTION 'Data-free carry-forward requires a current disposition and authority';
    END IF;
END;
$check$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_freebusy_data_free(uuid, bigint, bigint, uuid, integer, text)
    FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_stage_timezone_freebusy_data_free(uuid, bigint, bigint, uuid, jsonb, jsonb, text, integer, text)
    FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_check_timezone_freebusy_data_free(uuid, bigint, bigint, uuid, text, integer, text)
    FROM PUBLIC;

COMMIT;

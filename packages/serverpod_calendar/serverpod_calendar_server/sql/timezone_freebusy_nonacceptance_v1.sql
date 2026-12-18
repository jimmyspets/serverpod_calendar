-- Apply as schema owner after timezone_freebusy_acceptance_stage_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_freebusy_nonacceptance (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    delivery_id uuid NOT NULL,
    family text NOT NULL DEFAULT 'freeBusy' CHECK (family = 'freeBusy'),
    input_digest bytea NOT NULL CHECK (octet_length(input_digest) = 32),
    audit_digest bytea NOT NULL CHECK (octet_length(audit_digest) = 32),
    retry_limit integer NOT NULL CHECK (retry_limit BETWEEN 1 AND 8),
    PRIMARY KEY (upgrade_id, scope_id, delivery_id),
    FOREIGN KEY (upgrade_id, scope_id, family, delivery_id)
        REFERENCES public.serverpod_calendar_timezone_delivery_work (upgrade_id, scope_id, family, delivery_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_freebusy_nonacceptance FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_read_timezone_freebusy_nonacceptance(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_delivery uuid,
    configured_max_attempts integer
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $read$
DECLARE
    basis jsonb;
    delivery public.serverpod_calendar_fb_delivery%ROWTYPE;
    command public.serverpod_calendar_fb_command%ROWTYPE;
    attempts jsonb;
    binding jsonb;
BEGIN
    IF (configured_max_attempts BETWEEN 1 AND 8) IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid free/busy retry limit';
    END IF;
    basis := public.serverpod_calendar_read_timezone_freebusy_acceptance(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    SELECT * INTO STRICT delivery FROM public.serverpod_calendar_fb_delivery WHERE id = requested_delivery;
    SELECT * INTO STRICT command FROM public.serverpod_calendar_fb_command WHERE id = delivery."commandId";
    IF EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_freebusy_acceptance AS accepted
        WHERE accepted.upgrade_id = requested_upgrade AND accepted.scope_id = requested_scope
            AND accepted.delivery_id = requested_delivery
    ) THEN
        RAISE EXCEPTION 'Free/busy non-acceptance conflicts with a staged acceptance';
    END IF;
    IF delivery."attemptCount" >= configured_max_attempts OR delivery."leaseFence" >= 9007199254740991 THEN
        RAISE EXCEPTION 'Free/busy non-acceptance requires remaining retry attempts';
    END IF;
    IF least(command."expiresAt", delivery."expiresAt")
        <= greatest(clock_timestamp() AT TIME ZONE 'UTC', delivery."nextAttemptAt")
    THEN
        RAISE EXCEPTION 'Free/busy non-acceptance requires an eligible retry window';
    END IF;


    SELECT jsonb_agg(attempt.id ORDER BY attempt.ordinal) INTO attempts
    FROM (
        SELECT id, ordinal FROM public.serverpod_calendar_fb_attempt
        WHERE "deliveryId" = requested_delivery ORDER BY generation, ordinal LIMIT 65
    ) AS attempt;
    IF jsonb_array_length(attempts) IS DISTINCT FROM delivery."attemptCount" THEN
        RAISE EXCEPTION 'Free/busy non-acceptance requires an exact attempt set';
    END IF;
    binding := jsonb_build_object(
        'attemptBasisDigest', basis->'inputDigest', 'attemptIds', attempts,
        'routeDigest', basis->'routeDigest', 'payloadDigest', basis->'payloadDigest',
        'leaseFence', basis->'leaseFence', 'commandId', command.id, 'deliveryId', delivery.id,
        'retryLimit', configured_max_attempts, 'resetLease', delivery.state = 'submitting'
    );
    RETURN binding || jsonb_build_object('inputDigest', encode(sha256(convert_to(binding::text, 'UTF8')), 'hex'));
END;
$read$;

-- The trusted owner submits independently verified evidence for every
-- attempt, together with the retry limit from the intended host runtime.
CREATE FUNCTION public.serverpod_calendar_stage_timezone_freebusy_nonacceptance(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_delivery uuid,
    configured_max_attempts integer, verified_audit jsonb, host_audit_digest text
) RETURNS text
LANGUAGE plpgsql SET search_path = pg_catalog
AS $stage$
DECLARE
    captured jsonb;
    expected_outcomes jsonb;
    captured_digest bytea;
    inserted integer;
BEGIN
    IF (host_audit_digest ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid free/busy non-acceptance audit digest';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    captured := public.serverpod_calendar_read_timezone_freebusy_nonacceptance(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery, configured_max_attempts
    );
    SELECT jsonb_object_agg(value, 'notAccepted'::text) INTO expected_outcomes
    FROM jsonb_array_elements_text(captured->'attemptIds');
    IF verified_audit IS DISTINCT FROM jsonb_build_object(
        'inputDigest', captured->'inputDigest', 'outcomes', expected_outcomes
    ) THEN
        RAISE EXCEPTION 'Free/busy non-acceptance audit must cover every exact attempt';
    END IF;
    captured_digest := decode(captured->>'inputDigest', 'hex');
    INSERT INTO public.serverpod_calendar_timezone_freebusy_nonacceptance (
        upgrade_id, scope_id, delivery_id, input_digest, audit_digest, retry_limit
    ) VALUES (
        requested_upgrade, requested_scope, requested_delivery, captured_digest,
        decode(host_audit_digest, 'hex'), configured_max_attempts
    ) ON CONFLICT DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_freebusy_nonacceptance AS saved
        WHERE saved.upgrade_id = requested_upgrade AND saved.scope_id = requested_scope
            AND saved.delivery_id = requested_delivery AND saved.input_digest = captured_digest
            AND saved.audit_digest = decode(host_audit_digest, 'hex') AND saved.retry_limit = configured_max_attempts
    ) THEN
        RAISE EXCEPTION 'Free/busy non-acceptance conflicts with the recorded audit';
    END IF;
    RETURN captured->>'inputDigest';
END;
$stage$;

CREATE FUNCTION public.serverpod_calendar_check_timezone_freebusy_nonacceptance(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_delivery uuid,
    configured_max_attempts integer, host_audit_digest text
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $check$
DECLARE
    captured jsonb;
    queued_values jsonb := jsonb_build_object(
        'state', 'queued', 'leaseOwner', NULL, 'leaseToken', NULL, 'leaseUntil', NULL
    );
BEGIN
    IF (host_audit_digest ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid free/busy non-acceptance audit digest';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    captured := public.serverpod_calendar_read_timezone_freebusy_nonacceptance(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery, configured_max_attempts
    );
    IF NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_freebusy_nonacceptance AS saved
        WHERE saved.upgrade_id = requested_upgrade AND saved.scope_id = requested_scope
            AND saved.delivery_id = requested_delivery AND saved.input_digest = decode(captured->>'inputDigest', 'hex')
            AND saved.audit_digest = decode(host_audit_digest, 'hex') AND saved.retry_limit = configured_max_attempts
    ) THEN
        RAISE EXCEPTION 'Free/busy non-acceptance requires a current transport audit';
    END IF;
    RETURN jsonb_build_object(
        'commandId', captured->'commandId', 'deliveryId', captured->'deliveryId',
        'leaseFence', captured->'leaseFence', 'inputDigest', captured->'inputDigest',
        'writeRows', CASE WHEN captured->'resetLease' = 'true'::jsonb THEN 1 ELSE 0 END,
        'rewriteBytes', CASE WHEN captured->'resetLease' = 'true'::jsonb THEN octet_length(queued_values::text) ELSE 0 END
    );
END;
$check$;

CREATE FUNCTION public.serverpod_calendar_reject_conflicting_freebusy_acceptance()
RETURNS trigger
LANGUAGE plpgsql SET search_path = pg_catalog
AS $guard$
BEGIN
    IF EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_freebusy_nonacceptance AS denied
        WHERE denied.upgrade_id = NEW.upgrade_id AND denied.scope_id = NEW.scope_id
            AND denied.delivery_id = NEW.delivery_id
    ) THEN
        RAISE EXCEPTION 'Free/busy acceptance conflicts with staged non-acceptance';
    END IF;
    RETURN NEW;
END;
$guard$;
REVOKE ALL ON FUNCTION public.serverpod_calendar_reject_conflicting_freebusy_acceptance() FROM PUBLIC;

CREATE TRIGGER serverpod_calendar_freebusy_acceptance_conflict
BEFORE INSERT ON public.serverpod_calendar_timezone_freebusy_acceptance
FOR EACH ROW EXECUTE FUNCTION public.serverpod_calendar_reject_conflicting_freebusy_acceptance();

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_freebusy_nonacceptance(uuid, bigint, bigint, uuid, integer)
    FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_stage_timezone_freebusy_nonacceptance(uuid, bigint, bigint, uuid, integer, jsonb, text)
    FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_check_timezone_freebusy_nonacceptance(uuid, bigint, bigint, uuid, integer, text)
    FROM PUBLIC;

COMMIT;

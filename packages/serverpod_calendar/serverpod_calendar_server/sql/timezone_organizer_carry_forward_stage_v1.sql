-- Apply as schema owner after timezone_organizer_carry_forward_inputs_v1.sql.
BEGIN;

CREATE TABLE IF NOT EXISTS public.serverpod_calendar_timezone_organizer_carry_forward (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    delivery_id uuid NOT NULL,
    family text NOT NULL DEFAULT 'organizerScheduling' CHECK (family = 'organizerScheduling'),
    carry_digest bytea NOT NULL CHECK (octet_length(carry_digest) = 32),
    authority_digest bytea NOT NULL CHECK (octet_length(authority_digest) = 32),
    PRIMARY KEY (upgrade_id, scope_id, delivery_id),
    FOREIGN KEY (upgrade_id, scope_id, family, delivery_id)
        REFERENCES public.serverpod_calendar_timezone_delivery_work (upgrade_id, scope_id, family, delivery_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_organizer_carry_forward FROM PUBLIC;

-- Run only from the trusted owner transaction after the worker's read-only
-- checks have authorized the exact captured source and route.
DROP FUNCTION IF EXISTS public.serverpod_calendar_stage_timezone_organizer_carry_forward(uuid, bigint, bigint, uuid, text, text);
DROP FUNCTION IF EXISTS public.serverpod_calendar_check_timezone_organizer_carry_forward(uuid, bigint, bigint, uuid, text);

CREATE OR REPLACE FUNCTION public.serverpod_calendar_stage_timezone_organizer_carry_forward(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid, reviewed_digest text, host_authority_digest text,
    retry_limit integer DEFAULT NULL, retry_audit text DEFAULT NULL
) RETURNS integer
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $stage$
DECLARE
    evidence jsonb;
    inserted integer;
BEGIN
    IF (reviewed_digest ~ '^[0-9a-f]{64}$' AND host_authority_digest ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid organizer carry-forward binding';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    evidence := public.serverpod_calendar_read_timezone_organizer_carry_forward(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery, retry_limit, retry_audit
    );
    IF reviewed_digest IS DISTINCT FROM evidence->>'carryForwardDigest' THEN
        RAISE EXCEPTION 'Organizer carry-forward reviewed evidence changed';
    END IF;
    INSERT INTO public.serverpod_calendar_timezone_organizer_carry_forward (
        upgrade_id, scope_id, delivery_id, carry_digest, authority_digest
    ) VALUES (
        requested_upgrade, requested_scope, requested_delivery,
        decode(reviewed_digest, 'hex'), decode(host_authority_digest, 'hex')
    ) ON CONFLICT DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_organizer_carry_forward AS saved
        WHERE saved.upgrade_id = requested_upgrade AND saved.scope_id = requested_scope
            AND saved.delivery_id = requested_delivery AND saved.carry_digest = decode(reviewed_digest, 'hex')
            AND saved.authority_digest = decode(host_authority_digest, 'hex')
    ) THEN
        RAISE EXCEPTION 'Organizer carry-forward conflicts with the recorded disposition';
    END IF;
    RETURN inserted;
END;
$stage$;

-- Recheck inside the final locked transaction after a fresh coordinated
-- host authorization. Keeping an exact row has zero rewrite cost.
CREATE OR REPLACE FUNCTION public.serverpod_calendar_check_timezone_organizer_carry_forward(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid, host_authority_digest text,
    retry_limit integer DEFAULT NULL, retry_audit text DEFAULT NULL
) RETURNS void
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $check$
DECLARE
    evidence jsonb;
BEGIN
    IF (host_authority_digest ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid organizer carry-forward authority binding';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    evidence := public.serverpod_calendar_read_timezone_organizer_carry_forward(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery, retry_limit, retry_audit
    );
    IF NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_organizer_carry_forward AS saved
        WHERE saved.upgrade_id = requested_upgrade AND saved.scope_id = requested_scope
            AND saved.delivery_id = requested_delivery
            AND saved.carry_digest = decode(evidence->>'carryForwardDigest', 'hex')
            AND saved.authority_digest = decode(host_authority_digest, 'hex')
    ) THEN
        RAISE EXCEPTION 'Organizer carry-forward requires a current disposition and authority binding';
    END IF;
END;
$check$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_stage_timezone_organizer_carry_forward(
    uuid, bigint, bigint, uuid, text, text, integer, text
) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_check_timezone_organizer_carry_forward(
    uuid, bigint, bigint, uuid, text, integer, text
) FROM PUBLIC;

COMMIT;

-- Install after the owner activation and completion receipt procedures.
BEGIN;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_reopen_timezone_upgrade(
    requested_upgrade uuid, admitted_generation bigint, expected_preparation_revision bigint,
    current_release text, current_digest text, current_profile bigint,
    candidate_release text, candidate_digest text, candidate_profile bigint,
    candidate_probe jsonb, reconciliation_digest text, rehearsal_digest text
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $reopen$
DECLARE
    gate_mode text;
    receipt jsonb;
    approval_digest bytea;
    written integer;
BEGIN
    IF jsonb_typeof(candidate_probe) IS DISTINCT FROM 'object' OR octet_length(candidate_probe::text) > 4096
        OR (reconciliation_digest ~ '^[0-9a-f]{64}$' AND rehearsal_digest ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid timezone reopen evidence';
    END IF;
    SELECT mode INTO STRICT gate_mode
    FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    receipt := public.serverpod_calendar_read_timezone_activation_receipt(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile, candidate_release, candidate_digest, candidate_profile
    );
    IF candidate_probe IS DISTINCT FROM receipt THEN
        RAISE EXCEPTION 'Timezone reopen requires the current candidate host probe';
    END IF;
    approval_digest := sha256(convert_to(jsonb_build_array(
        candidate_probe, reconciliation_digest, rehearsal_digest
    )::text, 'UTF8'));
    IF gate_mode = 'active' THEN
        IF NOT EXISTS (
            SELECT FROM public.serverpod_calendar_timezone_activation_receipt AS saved
            WHERE saved.id = 1 AND saved.upgrade_id = requested_upgrade AND saved.reopen_digest = approval_digest
        ) THEN
            RAISE EXCEPTION 'Timezone reopen retry does not match the recorded evidence';
        END IF;
        RETURN receipt;
    END IF;
    IF gate_mode <> 'maintenance' OR EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_scope_preparation
        WHERE upgrade_id = requested_upgrade
    ) THEN
        RAISE EXCEPTION 'Timezone reopen requires completed cleanup under the closed gate';
    END IF;

    UPDATE public.serverpod_calendar_timezone_activation_receipt
    SET reopen_digest = approval_digest
    WHERE id = 1 AND upgrade_id = requested_upgrade AND reopen_digest IS NULL;
    GET DIAGNOSTICS written = ROW_COUNT;
    IF written <> 1 THEN
        RAISE EXCEPTION 'Timezone reopen evidence write did not match the receipt';
    END IF;
    UPDATE public.serverpod_calendar_timezone_activation
    SET mode = 'active', "updatedAt" = clock_timestamp() AT TIME ZONE 'UTC'
    WHERE id = 1 AND mode = 'maintenance' AND generation = admitted_generation + 1;
    GET DIAGNOSTICS written = ROW_COUNT;
    IF written <> 1 THEN
        RAISE EXCEPTION 'Timezone reopen gate write did not match the receipt';
    END IF;
    RETURN receipt;
END;
$reopen$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_reopen_timezone_upgrade(
    uuid, bigint, bigint, text, text, bigint, text, text, bigint, jsonb, text, text
) FROM PUBLIC;

COMMIT;

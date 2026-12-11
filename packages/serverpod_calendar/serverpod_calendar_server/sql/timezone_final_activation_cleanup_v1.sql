-- Apply as schema owner after the completion receipt and the shared abort page.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_cleanup_timezone_activation(
    requested_upgrade uuid, admitted_generation bigint, expected_preparation_revision bigint,
    current_release text, current_digest text, current_profile bigint,
    candidate_release text, candidate_digest text, candidate_profile bigint,
    page_size integer DEFAULT 64
) RETURNS TABLE (discarded integer, cleanup_complete boolean)
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $cleanup$
DECLARE
    gate_mode text;
BEGIN
    IF page_size IS NULL OR page_size NOT BETWEEN 1 AND 64 THEN
        RAISE EXCEPTION 'Invalid timezone activation cleanup page size';
    END IF;
    SELECT mode INTO gate_mode
    FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    PERFORM public.serverpod_calendar_read_timezone_activation_receipt(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile, candidate_release, candidate_digest, candidate_profile
    );

    IF NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_scope_preparation
        WHERE upgrade_id = requested_upgrade
    ) THEN
        RETURN QUERY SELECT 0, true;
        RETURN;
    END IF;
    IF gate_mode IS DISTINCT FROM 'maintenance' THEN
        RAISE EXCEPTION 'Timezone activation cleanup requires the closed activation gate';
    END IF;

    discarded := public.serverpod_calendar_discard_timezone_preparation_page(requested_upgrade, page_size);
    cleanup_complete := NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_scope_preparation
        WHERE upgrade_id = requested_upgrade
    );
    RETURN NEXT;
END;
$cleanup$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_cleanup_timezone_activation(
    uuid, bigint, bigint, text, text, bigint, text, text, bigint, integer
) FROM PUBLIC;

COMMIT;

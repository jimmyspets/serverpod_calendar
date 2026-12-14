-- Install after timezone_organizer_carry_forward_stage_v1.sql and
-- timezone_final_activation_guards_v1.sql.
BEGIN;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_preflight_timezone_organizer_carry_forward(
    requested_upgrade uuid, admitted_generation bigint, expected_preparation_revision bigint,
    current_release text, current_digest text, current_profile bigint,
    candidate_release text, candidate_digest text, candidate_profile bigint,
    authorized_deliveries jsonb
) RETURNS integer
LANGUAGE plpgsql SET search_path = pg_catalog
AS $preflight$
DECLARE
    scope_checkpoint record;
    checked record;
    expected_count integer;
    checked_count integer := 0;
BEGIN
    IF jsonb_typeof(authorized_deliveries) IS DISTINCT FROM 'object'
        OR octet_length(authorized_deliveries::text) > 262144 THEN
        RAISE EXCEPTION 'Invalid organizer activation authority inputs';
    END IF;
    PERFORM public.serverpod_calendar_lock_timezone_activation_inputs(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile,
        candidate_release, candidate_digest, candidate_profile
    );

    SELECT count(*) INTO expected_count FROM jsonb_object_keys(authorized_deliveries);
    FOR scope_checkpoint IN
        SELECT prep.scope_id, checkpoint.inventory_complete, checkpoint.review_required
        FROM public.serverpod_calendar_timezone_scope_preparation AS prep
        LEFT JOIN public.serverpod_calendar_timezone_delivery_checkpoint AS checkpoint
            ON checkpoint.upgrade_id = prep.upgrade_id AND checkpoint.scope_id = prep.scope_id
                AND checkpoint.family = 'organizerScheduling'
        WHERE prep.upgrade_id = requested_upgrade ORDER BY prep.scope_id
    LOOP
        IF scope_checkpoint.inventory_complete IS NOT TRUE OR scope_checkpoint.review_required IS DISTINCT FROM (
            SELECT count(*) FROM public.serverpod_calendar_timezone_delivery_work AS work
            WHERE work.upgrade_id = requested_upgrade AND work.scope_id = scope_checkpoint.scope_id
                AND work.family = 'organizerScheduling'
        ) THEN
            RAISE EXCEPTION 'Organizer activation requires complete delivery inventory';
        END IF;
    END LOOP;

    FOR checked IN
        SELECT work.scope_id, work.delivery_id, work.classification
        FROM public.serverpod_calendar_timezone_delivery_work AS work
        WHERE work.upgrade_id = requested_upgrade AND work.family = 'organizerScheduling'
        ORDER BY work.scope_id, work.delivery_id
    LOOP
        IF checked.classification <> 'pendingRequiresProof' THEN
            RAISE EXCEPTION 'Organizer activation has unresolved transport or delivery state';
        END IF;
        IF jsonb_typeof(authorized_deliveries->(checked.delivery_id::text)) IS DISTINCT FROM 'string' THEN
            RAISE EXCEPTION 'Organizer activation requires exact staged delivery coverage';
        END IF;
        PERFORM public.serverpod_calendar_check_timezone_organizer_carry_forward(
            requested_upgrade, admitted_generation, checked.scope_id, checked.delivery_id,
            authorized_deliveries->>(checked.delivery_id::text)
        );
        checked_count := checked_count + 1;
    END LOOP;
    IF checked_count <> expected_count THEN
        RAISE EXCEPTION 'Organizer activation requires exact staged delivery coverage';
    END IF;
    RETURN checked_count;
END;
$preflight$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_preflight_timezone_organizer_carry_forward(
    uuid, bigint, bigint, text, text, bigint, text, text, bigint, jsonb
) FROM PUBLIC;

COMMIT;

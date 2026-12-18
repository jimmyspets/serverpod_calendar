-- Apply as schema owner after timezone_freebusy_acceptance_stage_v1.sql
-- and timezone_final_activation_guards_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_preflight_timezone_freebusy_acceptance(
    requested_upgrade uuid, admitted_generation bigint, expected_preparation_revision bigint,
    current_release text, current_digest text, current_profile bigint,
    candidate_release text, candidate_digest text, candidate_profile bigint,
    current_audits jsonb
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $preflight$
DECLARE
    stage record;
    checked jsonb;
    planned_deliveries jsonb := '[]'::jsonb;
    planned_commands jsonb := '[]'::jsonb;
    changed_scopes bigint[];
    audit_count integer := 0;
    write_rows integer := 0;
    rewrite_bytes bigint := 0;
    write_time timestamp without time zone;
    delivery_values jsonb;
    command_values jsonb;
BEGIN
    IF jsonb_typeof(current_audits) IS DISTINCT FROM 'object' OR octet_length(current_audits::text) > 262144 THEN
        RAISE EXCEPTION 'Invalid free/busy acceptance activation audits';
    END IF;
    PERFORM public.serverpod_calendar_lock_timezone_activation_inputs(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile,
        candidate_release, candidate_digest, candidate_profile
    );
    write_time := clock_timestamp() AT TIME ZONE 'UTC';
    command_values := jsonb_build_object('terminalAt', write_time);
    FOR stage IN
        SELECT saved.scope_id, saved.delivery_id, saved.provider_receipt
        FROM public.serverpod_calendar_timezone_freebusy_acceptance AS saved
        WHERE saved.upgrade_id = requested_upgrade ORDER BY saved.scope_id, saved.delivery_id
    LOOP
        checked := public.serverpod_calendar_check_timezone_freebusy_acceptance(
            requested_upgrade, admitted_generation, stage.scope_id, stage.delivery_id,
            current_audits->>(stage.delivery_id::text)
        );
        delivery_values := jsonb_build_object(
            'state', 'accepted', 'terminalAt', write_time, 'providerReceipt', stage.provider_receipt,
            'leaseOwner', NULL, 'leaseToken', NULL, 'leaseUntil', NULL
        );
        write_rows := write_rows + 1;
        rewrite_bytes := rewrite_bytes + octet_length(delivery_values::text);
        PERFORM public.serverpod_calendar_check_timezone_activation_write_budget(2 + write_rows, rewrite_bytes);
        planned_deliveries := planned_deliveries || jsonb_build_array(
            checked || jsonb_build_object('scopeId', stage.scope_id)
        );
        audit_count := audit_count + 1;
    END LOOP;
    IF audit_count <> (SELECT count(*) FROM jsonb_object_keys(current_audits)) THEN
        RAISE EXCEPTION 'Free/busy acceptance requires exact staged delivery coverage';
    END IF;

    -- Walk each affected command once and inspect its whole bounded sibling
    -- set. A still-pending sibling leaves the shared command open.
    FOR stage IN
        SELECT DISTINCT (item->>'commandId')::uuid AS command_id, (item->>'scopeId')::bigint AS scope_id
        FROM jsonb_array_elements(planned_deliveries) AS plan(item) ORDER BY scope_id, command_id
    LOOP
        IF (SELECT count(*) FROM (
            SELECT id FROM public.serverpod_calendar_fb_delivery
            WHERE "commandId" = stage.command_id LIMIT 65
        ) AS bounded) > 64 THEN
            RAISE EXCEPTION 'Free/busy acceptance exceeded the command sibling limit';
        END IF;
        IF EXISTS (
            SELECT FROM public.serverpod_calendar_fb_delivery AS sibling
            JOIN public.serverpod_calendar_fb_command AS command ON command.id = stage.command_id
            WHERE sibling."commandId" = stage.command_id AND (
                sibling."scopeKey" IS DISTINCT FROM command."scopeKey"
                OR sibling."ownerKey" IS DISTINCT FROM command."ownerKey"
                OR sibling.generation IS DISTINCT FROM command.generation
                OR sibling."terminalAt" IS NOT NULL AND (
                    sibling.state NOT IN ('accepted', 'failed', 'expired', 'superseded', 'withdrawn')
                    OR sibling."leaseOwner" IS NOT NULL OR sibling."leaseToken" IS NOT NULL
                    OR sibling."leaseUntil" IS NOT NULL
                )
            )
        ) THEN
            RAISE EXCEPTION 'Free/busy acceptance found inconsistent command siblings';
        END IF;
        IF NOT EXISTS (
            SELECT FROM public.serverpod_calendar_fb_delivery AS sibling
            WHERE sibling."commandId" = stage.command_id AND sibling."terminalAt" IS NULL
                AND NOT EXISTS (
                    SELECT FROM public.serverpod_calendar_timezone_freebusy_acceptance AS saved
                    WHERE saved.upgrade_id = requested_upgrade AND saved.scope_id = stage.scope_id
                        AND saved.delivery_id = sibling.id
                )
        ) THEN
            write_rows := write_rows + 1;
            rewrite_bytes := rewrite_bytes + octet_length(command_values::text);
            PERFORM public.serverpod_calendar_check_timezone_activation_write_budget(2 + write_rows, rewrite_bytes);
            planned_commands := planned_commands || jsonb_build_array(jsonb_build_object(
                'scopeId', stage.scope_id, 'commandId', stage.command_id
            ));
        END IF;
    END LOOP;
    SELECT coalesce(array_agg(DISTINCT value ORDER BY value), ARRAY[]::bigint[]) INTO changed_scopes
    FROM (
        SELECT (item->>'scopeId')::bigint AS value
        FROM jsonb_array_elements(planned_deliveries) AS plan(item)
    ) AS scopes;

    RETURN jsonb_build_object(
        'writeRows', write_rows, 'rewriteBytes', rewrite_bytes, 'changedScopes', changed_scopes,
        'writeTime', write_time, 'acceptedDeliveries', planned_deliveries, 'terminalCommands', planned_commands
    );
END;
$preflight$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_preflight_timezone_freebusy_acceptance(
    uuid, bigint, bigint, text, text, bigint, text, text, bigint, jsonb
) FROM PUBLIC;

COMMIT;

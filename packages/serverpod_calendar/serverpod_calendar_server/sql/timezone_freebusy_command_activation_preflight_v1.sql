-- Apply as schema owner after timezone_freebusy_command_binding_stage_v1.sql
-- timezone_freebusy_data_free_v1.sql and timezone_final_activation_guards_v1.sql.
BEGIN;

-- Remove the earlier six-argument version when updating an existing install.
DROP FUNCTION IF EXISTS public.serverpod_calendar_preflight_timezone_freebusy_command_bindings(
    uuid, bigint, bigint, jsonb, jsonb, jsonb
);

DROP FUNCTION IF EXISTS public.serverpod_calendar_preflight_timezone_freebusy_command_bindings(
    uuid, bigint, bigint, jsonb, jsonb, jsonb, jsonb
);

CREATE OR REPLACE FUNCTION public.serverpod_calendar_preflight_timezone_freebusy_command_bindings(
    requested_upgrade uuid, admitted_generation bigint, expected_preparation_revision bigint,
    old_build jsonb, candidate_build jsonb, authorized_commands jsonb,
    authorized_data_free jsonb DEFAULT '{}'::jsonb,
    reviewed_retries jsonb DEFAULT '{}'::jsonb
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $preflight$
DECLARE
    captured record;
    checked record;
    binding jsonb;
    command_count integer := 0;
    data_free_count integer := 0;
    retry_count integer := 0;
    retry jsonb;
    retry_limit integer;
    retry_audit text;
    retry_rewrites jsonb := '[]'::jsonb;
    write_rows integer := 0;
    write_bytes bigint := 0;
    rewrites jsonb := '[]'::jsonb;
    changed_scopes bigint[] := ARRAY[]::bigint[];
BEGIN
    IF jsonb_typeof(authorized_commands) IS DISTINCT FROM 'object'
        OR octet_length(authorized_commands::text) > 33554432
        OR jsonb_typeof(authorized_data_free) IS DISTINCT FROM 'object'
        OR octet_length(authorized_data_free::text) > 8388608
        OR jsonb_typeof(reviewed_retries) IS DISTINCT FROM 'object'
        OR octet_length(reviewed_retries::text) > 8388608
        OR jsonb_typeof(old_build) IS DISTINCT FROM 'object'
        OR jsonb_typeof(candidate_build) IS DISTINCT FROM 'object'
        OR ((old_build->>'profile') ~ '^[1-9][0-9]{0,8}$') IS NOT TRUE
        OR ((candidate_build->>'profile') ~ '^[1-9][0-9]{0,8}$') IS NOT TRUE
    THEN
        RAISE EXCEPTION 'Invalid free/busy command activation inputs';
    END IF;
    PERFORM public.serverpod_calendar_lock_timezone_activation_inputs(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        old_build->>'iana', old_build->>'sha256', (old_build->>'profile')::bigint,
        candidate_build->>'iana', candidate_build->>'sha256', (candidate_build->>'profile')::bigint
    );
    FOR captured IN
        SELECT prep.scope_id, checkpoint.inventory_complete, checkpoint.review_required
        FROM public.serverpod_calendar_timezone_scope_preparation AS prep
        LEFT JOIN public.serverpod_calendar_timezone_delivery_checkpoint AS checkpoint
            ON checkpoint.upgrade_id = prep.upgrade_id AND checkpoint.scope_id = prep.scope_id
            AND checkpoint.family = 'freeBusy'
        WHERE prep.upgrade_id = requested_upgrade ORDER BY prep.scope_id
    LOOP
        IF captured.inventory_complete IS NOT TRUE OR captured.review_required <> (
            SELECT count(*) FROM public.serverpod_calendar_timezone_delivery_work AS work
            WHERE work.upgrade_id = requested_upgrade AND work.scope_id = captured.scope_id
                AND work.family = 'freeBusy'
        ) THEN
            RAISE EXCEPTION 'Free/busy command activation requires complete delivery inventory';
        END IF;
    END LOOP;

    IF EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_delivery_work AS work
        LEFT JOIN public.serverpod_calendar_fb_delivery AS delivery ON delivery.id = work.delivery_id
        LEFT JOIN public.serverpod_calendar_timezone_freebusy_command_binding AS staged
            ON staged.upgrade_id = work.upgrade_id AND staged.scope_id = work.scope_id
                AND staged.command_id = delivery."commandId"
        LEFT JOIN public.serverpod_calendar_timezone_freebusy_data_free AS data_free
            ON data_free.upgrade_id = work.upgrade_id AND data_free.scope_id = work.scope_id
                AND data_free.delivery_id = work.delivery_id
        LEFT JOIN public.serverpod_calendar_timezone_freebusy_nonacceptance AS denied
            ON denied.upgrade_id = work.upgrade_id AND denied.scope_id = work.scope_id
                AND denied.delivery_id = work.delivery_id
        WHERE work.upgrade_id = requested_upgrade AND work.family = 'freeBusy'
            AND (
                (work.classification <> 'pendingRequiresProof' AND NOT (
                    work.classification = 'claimRequiresReview'
                    AND (staged.command_id IS NOT NULL OR data_free.delivery_id IS NOT NULL) AND denied.delivery_id IS NOT NULL
                ))
                OR ((staged.command_id IS NULL) = (data_free.delivery_id IS NULL))
            )
    ) THEN
        RAISE EXCEPTION 'Free/busy command activation has unresolved or unstaged delivery work';
    END IF;

    FOR checked IN
        SELECT stage.scope_id, stage.command_id
        FROM public.serverpod_calendar_timezone_freebusy_command_binding AS stage
        WHERE stage.upgrade_id = requested_upgrade
        ORDER BY stage.scope_id, stage.command_id
    LOOP
        command_count := command_count + 1;
        binding := public.serverpod_calendar_check_timezone_freebusy_command_binding(
            requested_upgrade, admitted_generation, checked.scope_id, checked.command_id,
            old_build, candidate_build, authorized_commands->(checked.command_id::text)
        );
        IF binding->'writeRows' = '1'::jsonb THEN
            write_rows := write_rows + 1;
            write_bytes := write_bytes + (binding->>'rewriteBytes')::integer;
            PERFORM public.serverpod_calendar_check_timezone_activation_write_budget(2 + write_rows, write_bytes);
            rewrites := rewrites || jsonb_build_array(jsonb_build_object(
                'scopeId', checked.scope_id, 'commandId', checked.command_id,
                'oldIdentity', binding->'oldIdentity', 'targetIdentity', binding->'targetIdentity'
            ));
            IF changed_scopes[array_upper(changed_scopes, 1)] IS DISTINCT FROM checked.scope_id
            THEN
                changed_scopes := array_append(changed_scopes, checked.scope_id);
            END IF;
        END IF;
    END LOOP;
    IF command_count <> (SELECT count(*) FROM jsonb_object_keys(authorized_commands)) THEN
        RAISE EXCEPTION 'Free/busy command activation requires exact staged command coverage';
    END IF;
    FOR checked IN
        SELECT stage.scope_id, stage.delivery_id
        FROM public.serverpod_calendar_timezone_freebusy_data_free AS stage
        WHERE stage.upgrade_id = requested_upgrade
        ORDER BY stage.scope_id, stage.delivery_id
    LOOP
        retry := reviewed_retries->(checked.delivery_id::text);
        retry_limit := NULL;
        retry_audit := NULL;
        IF retry IS NOT NULL THEN
            IF (jsonb_typeof(retry->'retryLimit') = 'number' AND (retry->>'retryLimit') ~ '^[1-8]$'
                AND jsonb_typeof(retry->'auditDigest') = 'string' AND (retry->>'auditDigest') ~ '^[0-9a-f]{64}$'
                AND retry = jsonb_build_object('retryLimit', retry->'retryLimit', 'auditDigest', retry->'auditDigest')
            ) IS NOT TRUE THEN
                RAISE EXCEPTION 'Invalid free/busy data-free retry proof';
            END IF;
            retry_limit := (retry->>'retryLimit')::integer;
            retry_audit := retry->>'auditDigest';
        END IF;
        PERFORM public.serverpod_calendar_check_timezone_freebusy_data_free(
            requested_upgrade, admitted_generation, checked.scope_id, checked.delivery_id,
            authorized_data_free->>(checked.delivery_id::text), retry_limit, retry_audit
        );
        IF retry_limit IS NOT NULL THEN
            binding := public.serverpod_calendar_check_timezone_freebusy_nonacceptance(
                requested_upgrade, admitted_generation, checked.scope_id, checked.delivery_id, retry_limit, retry_audit
            );
            retry_count := retry_count + 1;
            IF binding->'writeRows' = '1'::jsonb THEN
                write_rows := write_rows + 1;
                write_bytes := write_bytes + (binding->>'rewriteBytes')::integer;
                PERFORM public.serverpod_calendar_check_timezone_activation_write_budget(2 + write_rows, write_bytes);
                retry_rewrites := retry_rewrites || jsonb_build_array(
                    binding || jsonb_build_object('scopeId', checked.scope_id)
                );
                IF NOT (checked.scope_id = ANY(changed_scopes)) THEN
                    changed_scopes := array_append(changed_scopes, checked.scope_id);
                END IF;
            END IF;
        END IF;
        data_free_count := data_free_count + 1;
    END LOOP;
    IF data_free_count <> (SELECT count(*) FROM jsonb_object_keys(authorized_data_free)) THEN
        RAISE EXCEPTION 'Free/busy activation requires exact staged data-free coverage';
    END IF;
    -- Snapshot command stages already bind the coordinated retry audit.
    -- Match that audit to the activation-wide input before accounting.
    FOR checked IN
        SELECT stage.scope_id, stage.command_id, d.id AS delivery_id,
            authorized_commands->(stage.command_id::text)->(d.id::text) AS authorization
        FROM public.serverpod_calendar_timezone_freebusy_command_binding AS stage
        JOIN public.serverpod_calendar_fb_delivery AS d ON d."commandId" = stage.command_id
        WHERE stage.upgrade_id = requested_upgrade AND d."terminalAt" IS NULL
            AND (authorized_commands->(stage.command_id::text)->(d.id::text)) ? 'retryLimit'
        ORDER BY stage.scope_id, d.id
    LOOP
        retry := reviewed_retries->(checked.delivery_id::text);
        IF retry IS DISTINCT FROM jsonb_build_object(
            'retryLimit', checked.authorization->'retryLimit', 'auditDigest', checked.authorization->'retryAuditDigest'
        ) THEN
            RAISE EXCEPTION 'Free/busy activation requires the exact snapshot retry audit';
        END IF;
        binding := public.serverpod_calendar_check_timezone_freebusy_nonacceptance(
            requested_upgrade, admitted_generation, checked.scope_id, checked.delivery_id,
            (retry->>'retryLimit')::integer, retry->>'auditDigest'
        );
        retry_count := retry_count + 1;
        IF binding->'writeRows' = '1'::jsonb THEN
            write_rows := write_rows + 1;
            write_bytes := write_bytes + (binding->>'rewriteBytes')::integer;
            PERFORM public.serverpod_calendar_check_timezone_activation_write_budget(2 + write_rows, write_bytes);
            retry_rewrites := retry_rewrites || jsonb_build_array(
                binding || jsonb_build_object('scopeId', checked.scope_id)
            );
            IF NOT (checked.scope_id = ANY(changed_scopes)) THEN
                changed_scopes := array_append(changed_scopes, checked.scope_id);
            END IF;
        END IF;
    END LOOP;

    IF retry_count <> (SELECT count(*) FROM jsonb_object_keys(reviewed_retries)) THEN
        RAISE EXCEPTION 'Free/busy activation requires exact staged retry coverage';
    END IF;
    SELECT coalesce(array_agg(scope_id ORDER BY scope_id), ARRAY[]::bigint[])
    INTO changed_scopes FROM unnest(changed_scopes) AS changed(scope_id);
    RETURN jsonb_build_object('writeRows', write_rows, 'rewriteBytes', write_bytes,
        'changedScopes', changed_scopes, 'commandRewrites', rewrites)
        || CASE WHEN jsonb_array_length(retry_rewrites) > 0
            THEN jsonb_build_object('retryRewrites', retry_rewrites) ELSE '{}'::jsonb END;
END;
$preflight$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_preflight_timezone_freebusy_command_bindings(
    uuid, bigint, bigint, jsonb, jsonb, jsonb, jsonb, jsonb
) FROM PUBLIC;

COMMIT;

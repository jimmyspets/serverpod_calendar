-- Install after all typed activation checks and write steps.
BEGIN;

ALTER TABLE public.serverpod_calendar_timezone_activation_receipt
    ADD COLUMN IF NOT EXISTS request_digest bytea CHECK (octet_length(request_digest) = 32),
    ADD COLUMN IF NOT EXISTS reopen_digest bytea CHECK (octet_length(reopen_digest) = 32);

CREATE OR REPLACE FUNCTION public.serverpod_calendar_activate_timezone_upgrade(
    requested_upgrade uuid, admitted_generation bigint, expected_preparation_revision bigint,
    old_build jsonb, candidate_build jsonb, approval_inputs jsonb
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $activate$
DECLARE
    gate public.serverpod_calendar_timezone_activation%ROWTYPE;
    locked jsonb;
    activation_request_digest bytea;
    current_release text;
    current_digest text;
    candidate_release text;
    candidate_digest text;
    current_profile bigint;
    candidate_profile bigint;
    booking record;
    source_proofs record;
    baselines record;
    organizer jsonb;
    organizer_refresh jsonb;
    followups jsonb;
    transport jsonb;
    transport_coverage jsonb;
    freebusy jsonb;
    alarms jsonb;
    affected_scopes bigint[];
    baseline_scopes bigint[];
    written integer;
    written_baselines bigint[];
    write_rows integer;
    rewrite_bytes bigint;
    switched_at timestamp without time zone;
BEGIN
    IF jsonb_typeof(approval_inputs) IS DISTINCT FROM 'object'
        OR octet_length(approval_inputs::text) > 67108864
        OR jsonb_typeof(old_build) IS DISTINCT FROM 'object' OR octet_length(old_build::text) > 1024
        OR jsonb_typeof(candidate_build) IS DISTINCT FROM 'object' OR octet_length(candidate_build::text) > 1024
        OR ((old_build->>'profile') ~ '^[1-9][0-9]{0,8}$') IS NOT TRUE
        OR ((candidate_build->>'profile') ~ '^[1-9][0-9]{0,8}$') IS NOT TRUE
        OR approval_inputs - ARRAY['booking', 'bookingGroups', 'organizer', 'organizerRefresh', 'organizerFollowups', 'attendeeResponses', 'attendeeSuffixResponses', 'attendeeFollowups', 'followupWithdrawals', 'followupTransport', 'terminalOrganizerHistory', 'commands', 'dataFree', 'retries', 'acceptances', 'alarms'] <> '{}'::jsonb
    THEN
        RAISE EXCEPTION 'Invalid timezone activation inputs';
    END IF;
    activation_request_digest := sha256(convert_to(jsonb_build_array(old_build, candidate_build, approval_inputs)::text, 'UTF8'));
    current_release := old_build->>'iana';
    current_digest := old_build->>'sha256';
    current_profile := (old_build->>'profile')::bigint;
    candidate_release := candidate_build->>'iana';
    candidate_digest := candidate_build->>'sha256';
    candidate_profile := (candidate_build->>'profile')::bigint;
    SELECT * INTO STRICT gate FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    IF gate."pendingUpgradeId" IS NULL THEN
        IF NOT EXISTS (
            SELECT FROM public.serverpod_calendar_timezone_activation_receipt AS receipt
            WHERE receipt.id = 1 AND receipt.upgrade_id = requested_upgrade
                AND receipt.request_digest = activation_request_digest
        ) THEN
            RAISE EXCEPTION 'Timezone activation retry does not match the committed request';
        END IF;
        RETURN public.serverpod_calendar_read_timezone_activation_receipt(
            requested_upgrade, admitted_generation, expected_preparation_revision,
            current_release, current_digest, current_profile, candidate_release, candidate_digest, candidate_profile
        );
    END IF;
    locked := public.serverpod_calendar_lock_timezone_activation_inputs(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile, candidate_release, candidate_digest, candidate_profile
    );

    -- Retained bundle proof currently covers only complete REQUEST carriers.
    -- The closed gate prevents intake and Apply from racing this check.
    IF EXISTS (
        SELECT FROM public.serverpod_calendar_invitation_application
        WHERE kind = 'detachedBundleRequest'
    ) OR EXISTS (
        SELECT FROM public.serverpod_calendar_invitation
        WHERE kind = 'detachedBundleRequest' AND "dismissedAt" IS NULL
    ) THEN
        RAISE EXCEPTION 'Detached invitation bundle requires complete retained-source proof';
    END IF;

    -- Every unresolved delivery must have a family-specific disposition.
    IF EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_delivery_work AS work
        WHERE work.upgrade_id = requested_upgrade
            AND work.family NOT IN ('organizerScheduling', 'organizerRefresh', 'organizerAdd', 'organizerCounterDecline', 'attendeeResponse', 'attendeeSuffixResponse',
            'attendeeRefresh', 'attendeeCounter', 'freeBusy', 'alarmPlan', 'alarmFiring')
    ) THEN
        RAISE EXCEPTION 'Timezone activation has incomplete or unsupported delivery reconciliation';
    END IF;

    SELECT * INTO STRICT source_proofs FROM public.serverpod_calendar_preflight_timezone_source_proofs(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile, candidate_release, candidate_digest, candidate_profile
    );
    SELECT * INTO STRICT booking FROM public.serverpod_calendar_preflight_timezone_booking_review(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile, candidate_release, candidate_digest, candidate_profile,
        coalesce(approval_inputs->'booking', '{}'::jsonb),
        coalesce(approval_inputs->'bookingGroups', '{}'::jsonb)
    );
    SELECT * INTO STRICT baselines FROM public.serverpod_calendar_preflight_timezone_baseline_activation(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile, candidate_release, candidate_digest, candidate_profile
    );
    organizer := public.serverpod_calendar_plan_timezone_organizer_activation(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile, candidate_release, candidate_digest, candidate_profile,
        coalesce(approval_inputs->'organizer', '{}'::jsonb),
        coalesce(approval_inputs->'terminalOrganizerHistory', '{}'::jsonb)
    );
    transport := public.serverpod_calendar_plan_timezone_followup_transport(
        requested_upgrade, admitted_generation, coalesce(approval_inputs->'followupTransport', '{}'::jsonb)
    );
    SELECT coalesce(jsonb_object_agg(family, deliveries), '{}'::jsonb) INTO transport_coverage
    FROM (
        SELECT action->>'family' AS family, jsonb_object_agg(action->>'deliveryId', action->'scopeId') AS deliveries
        FROM jsonb_array_elements(transport->'actions') AS action
        GROUP BY action->>'family'
    ) AS coverage;
    organizer_refresh := public.serverpod_calendar_plan_timezone_organizer_refresh_activation(
        requested_upgrade, admitted_generation, coalesce(approval_inputs->'organizerRefresh', '{}'::jsonb),
        coalesce(transport_coverage->'organizerRefresh', '{}'::jsonb)
    );
    IF (approval_inputs ? 'organizerFollowups' AND (
            jsonb_typeof(approval_inputs->'organizerFollowups') IS DISTINCT FROM 'object'
            OR (approval_inputs->'organizerFollowups') - ARRAY['organizerAdd', 'organizerCounterDecline'] <> '{}'::jsonb
        )) OR (approval_inputs ? 'attendeeFollowups' AND (
            jsonb_typeof(approval_inputs->'attendeeFollowups') IS DISTINCT FROM 'object'
            OR (approval_inputs->'attendeeFollowups') - ARRAY['attendeeRefresh', 'attendeeCounter'] <> '{}'::jsonb
        )) THEN
        RAISE EXCEPTION 'Invalid scheduling follow-up family authorities';
    END IF;
    followups := public.serverpod_calendar_plan_timezone_followups(
        requested_upgrade, admitted_generation,
        coalesce(approval_inputs->'organizerFollowups', '{}'::jsonb)
        || coalesce(approval_inputs->'attendeeFollowups', '{}'::jsonb)
        || jsonb_build_object(
            'attendeeResponse', coalesce(approval_inputs->'attendeeResponses', '{}'::jsonb),
            'attendeeSuffixResponse', coalesce(approval_inputs->'attendeeSuffixResponses', '{}'::jsonb)
        ),
        coalesce(approval_inputs->'followupWithdrawals', '{}'::jsonb),
        ARRAY['organizerAdd', 'organizerCounterDecline', 'attendeeResponse', 'attendeeSuffixResponse',
            'attendeeRefresh', 'attendeeCounter'], transport_coverage
    );
    freebusy := public.serverpod_calendar_preflight_timezone_freebusy_command_bindings(
        requested_upgrade, admitted_generation, expected_preparation_revision, old_build, candidate_build,
        coalesce(approval_inputs->'commands', '{}'::jsonb), coalesce(approval_inputs->'dataFree', '{}'::jsonb),
        coalesce(approval_inputs->'retries', '{}'::jsonb), coalesce(approval_inputs->'acceptances', '{}'::jsonb)
    );
    alarms := public.serverpod_calendar_preflight_timezone_alarm_carry_forward(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile, candidate_release, candidate_digest, candidate_profile,
        coalesce(approval_inputs->'alarms', '{}'::jsonb)
    );

    SELECT coalesce(array_agg(DISTINCT action.scope_id ORDER BY action.scope_id), ARRAY[]::bigint[])
    INTO baseline_scopes
    FROM public.serverpod_calendar_timezone_baseline_stage AS action
    WHERE action.upgrade_id = requested_upgrade AND action.old_profile <> action.new_profile;
    SELECT ARRAY(
        SELECT unnest(baseline_scopes)
        UNION SELECT unnest(source_proofs.changed_scopes)
        UNION SELECT unnest(booking.changed_scopes)
        UNION SELECT value::bigint FROM jsonb_array_elements_text(organizer->'changedScopes')
        UNION SELECT value::bigint FROM jsonb_array_elements_text(organizer_refresh->'changedScopes')
        UNION SELECT value::bigint FROM jsonb_array_elements_text(freebusy->'changedScopes')
        UNION SELECT value::bigint FROM jsonb_array_elements_text(alarms->'changedScopes')
        UNION SELECT (action->>'scopeId')::bigint FROM jsonb_array_elements(followups->'actions') AS action
        UNION SELECT (action->>'scopeId')::bigint FROM jsonb_array_elements(transport->'actions') AS action
        ORDER BY 1
    ) INTO affected_scopes;
    IF EXISTS (
        SELECT FROM public.serverpod_calendar_scope AS scope
        WHERE scope.id = ANY(affected_scopes) AND scope.revision >= 9007199254740991
    ) THEN
        RAISE EXCEPTION 'Timezone activation scope revision is exhausted';
    END IF;
    write_rows := 2 + cardinality(affected_scopes) + baselines.rewrite_rows
        + (organizer->>'writeRows')::integer + (organizer_refresh->>'writeRows')::integer + (freebusy->>'writeRows')::integer
        + (alarms->>'writeRows')::integer + (followups->>'writeRows')::integer + (transport->>'writeRows')::integer;
    -- The singleton and receipt rewrite fixed-width typed metadata and
    -- bounded artifact strings. Charge their typed scalar values and all
    -- proposed scope revision values in addition to the family budgets.
    rewrite_bytes := baselines.rewrite_bytes + (organizer->>'rewriteBytes')::bigint + (freebusy->>'rewriteBytes')::bigint
        + (organizer_refresh->>'rewriteBytes')::bigint + (alarms->>'rewriteBytes')::bigint + 8 * cardinality(affected_scopes)
        + (followups->>'rewriteBytes')::bigint + (transport->>'rewriteBytes')::bigint
        + octet_length(current_release) + 2 * octet_length(candidate_release)
        + octet_length(current_digest) + 2 * octet_length(candidate_digest)
        + octet_length(locked->>'scopeInputDigest') + octet_length(activation_request_digest)
        + 16 + 2 + 4 * 2 + 8 * 10;
    PERFORM public.serverpod_calendar_check_timezone_activation_write_budget(write_rows, rewrite_bytes);

    written_baselines := public.serverpod_calendar_apply_timezone_baselines(
        requested_upgrade, admitted_generation, baselines.rewrite_rows, baselines.rewrite_bytes
    );
    IF written_baselines IS DISTINCT FROM baseline_scopes THEN
        RAISE EXCEPTION 'Timezone activation baseline scopes differed from preflight';
    END IF;
    PERFORM public.serverpod_calendar_apply_timezone_organizer_plan(requested_upgrade, admitted_generation, organizer);
    PERFORM public.serverpod_calendar_apply_timezone_organizer_refresh_plan(requested_upgrade, admitted_generation, organizer_refresh);
    PERFORM public.serverpod_calendar_apply_timezone_followup_withdrawals(
        requested_upgrade, admitted_generation, followups->'actions'
    );
    PERFORM public.serverpod_calendar_apply_timezone_followup_transport(
        requested_upgrade, admitted_generation, transport->'actions'
    );
    PERFORM public.serverpod_calendar_apply_timezone_freebusy_plan(requested_upgrade, admitted_generation, freebusy);
    PERFORM public.serverpod_calendar_apply_timezone_alarm_rebuilds(requested_upgrade, admitted_generation, alarms);

    UPDATE public.serverpod_calendar_scope AS scope SET revision = scope.revision + 1
    FROM public.serverpod_calendar_timezone_scope_preparation AS prep
    WHERE prep.upgrade_id = requested_upgrade AND prep.scope_id = scope.id
        AND scope.id = ANY(affected_scopes) AND scope.revision = prep.captured_revision;
    GET DIAGNOSTICS written = ROW_COUNT;
    IF written <> cardinality(affected_scopes) THEN
        RAISE EXCEPTION 'Timezone activation scope writes differed from preflight';
    END IF;

    switched_at := clock_timestamp() AT TIME ZONE 'UTC';
    UPDATE public.serverpod_calendar_timezone_activation
    SET "activeIanaRelease" = candidate_release, "activeArtifactDigest" = candidate_digest,
        "activeCalculationProfile" = candidate_profile, generation = admitted_generation + 1,
        preparation_revision = expected_preparation_revision + 1, "pendingUpgradeId" = NULL,
        "candidateIanaRelease" = NULL, "candidateArtifactDigest" = NULL, "candidateCalculationProfile" = NULL,
        "updatedAt" = switched_at
    WHERE id = 1 AND "pendingUpgradeId" = requested_upgrade AND generation = admitted_generation;
    GET DIAGNOSTICS written = ROW_COUNT;
    IF written <> 1 THEN
        RAISE EXCEPTION 'Timezone activation gate write differed from preflight';
    END IF;

    INSERT INTO public.serverpod_calendar_timezone_activation_receipt (
        id, upgrade_id, preparation_revision, old_generation, new_generation, old_release, old_digest,
        candidate_release, candidate_digest, calculation_profile, scope_count, scope_input_digest,
        write_rows, rewrite_bytes, committed_at, request_digest
    ) VALUES (
        1, requested_upgrade, expected_preparation_revision, admitted_generation, admitted_generation + 1,
        current_release, current_digest, candidate_release, candidate_digest, candidate_profile,
        (locked->>'scopeCount')::integer, locked->>'scopeInputDigest', write_rows, rewrite_bytes, switched_at, activation_request_digest
    ) ON CONFLICT (id) DO UPDATE SET
        upgrade_id = EXCLUDED.upgrade_id, preparation_revision = EXCLUDED.preparation_revision,
        old_generation = EXCLUDED.old_generation, new_generation = EXCLUDED.new_generation,
        old_release = EXCLUDED.old_release, old_digest = EXCLUDED.old_digest,
        candidate_release = EXCLUDED.candidate_release, candidate_digest = EXCLUDED.candidate_digest,
        calculation_profile = EXCLUDED.calculation_profile, scope_count = EXCLUDED.scope_count,
        scope_input_digest = EXCLUDED.scope_input_digest, write_rows = EXCLUDED.write_rows,
        rewrite_bytes = EXCLUDED.rewrite_bytes, committed_at = EXCLUDED.committed_at,
        request_digest = EXCLUDED.request_digest, reopen_digest = NULL;
    GET DIAGNOSTICS written = ROW_COUNT;
    IF written <> 1 THEN
        RAISE EXCEPTION 'Timezone activation receipt write differed from preflight';
    END IF;

    RETURN public.serverpod_calendar_read_timezone_activation_receipt(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile, candidate_release, candidate_digest, candidate_profile
    );
END;
$activate$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_activate_timezone_upgrade(uuid, bigint, bigint, jsonb, jsonb, jsonb)
FROM PUBLIC;

COMMIT;

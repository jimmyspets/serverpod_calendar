-- Apply as schema owner after timezone_booking_host_review_v1.sql
-- and timezone_final_activation_guards_v1.sql.
BEGIN;

DROP FUNCTION IF EXISTS public.serverpod_calendar_preflight_timezone_booking_review(
    uuid, bigint, bigint, text, text, bigint, text, text, bigint, jsonb
);

CREATE OR REPLACE FUNCTION public.serverpod_calendar_preflight_timezone_booking_review(
    requested_upgrade uuid, admitted_generation bigint, expected_preparation_revision bigint,
    current_release text, current_digest text, current_profile bigint,
    candidate_release text, candidate_digest text, candidate_profile bigint, host_context jsonb,
    host_groups jsonb DEFAULT '{}'::jsonb
) RETURNS TABLE (reviewed_calendars bigint, changed_scopes bigint[])
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $preflight$
DECLARE
    captured record;
    current_calendar uuid;
    checked_in_scope bigint;
    decision_context jsonb;
    binding jsonb;
    decision public.serverpod_calendar_timezone_booking_review%ROWTYPE;
    changed_in_scope boolean;
    host_group record;
    current_group jsonb;
    group_stage public.serverpod_calendar_timezone_booking_group_review%ROWTYPE;
    group_member jsonb;
    group_scope bigint;
    group_calendar text;
    grouped_calendars jsonb := '{}'::jsonb;
BEGIN
    -- The trusted host supplies a coordinated policy and grouping snapshot
    -- in the same transaction, after establishing its maintenance freeze.
    IF jsonb_typeof(host_context) IS DISTINCT FROM 'object' OR octet_length(host_context::text) > 33554432
        OR jsonb_typeof(host_groups) IS DISTINCT FROM 'object' OR octet_length(host_groups::text) > 8388608 THEN
        RAISE EXCEPTION 'Invalid timezone booking review host context';
    END IF;
    PERFORM public.serverpod_calendar_lock_timezone_activation_inputs(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile,
        candidate_release, candidate_digest, candidate_profile
    );

    reviewed_calendars := 0;
    changed_scopes := ARRAY[]::bigint[];
    FOR host_group IN SELECT key, value FROM jsonb_each(host_groups) ORDER BY key
    LOOP
        IF jsonb_typeof(host_group.value) IS DISTINCT FROM 'object'
            OR host_group.value - ARRAY['policyDigest', 'members'] <> '{}'::jsonb THEN
            RAISE EXCEPTION 'Invalid timezone booking group activation inputs';
        END IF;
        current_group := public.serverpod_calendar_read_timezone_booking_group(
            requested_upgrade, admitted_generation, expected_preparation_revision,
            current_release, current_digest, current_profile, candidate_release, candidate_digest, candidate_profile,
            host_group.key, host_group.value->>'policyDigest', host_group.value->'members'
        );
        SELECT * INTO group_stage FROM public.serverpod_calendar_timezone_booking_group_review AS stage
        WHERE stage.upgrade_id = requested_upgrade AND stage.grouping_digest = host_group.key
            AND stage.policy_digest = host_group.value->>'policyDigest'
            AND stage.input_digest = current_group->>'groupInputDigest'
            AND stage.approved AND stage.evidence->>'outcome' IN ('unchanged', 'changed');
        IF NOT FOUND THEN
            RAISE EXCEPTION 'Timezone booking activation requires a current affirmative group decision';
        END IF;
        decision_context := jsonb_build_array(jsonb_build_object(
            'groupingDigest', host_group.key, 'policyDigest', host_group.value->>'policyDigest',
            'groupSize', jsonb_array_length(host_group.value->'members')
        ));
        FOR group_member IN SELECT value FROM jsonb_array_elements((current_group->>'groupInputJson')::jsonb->'members')
        LOOP
            group_calendar := group_member->>'calendarId';
            group_scope := (group_member->>'scopeId')::bigint;
            grouped_calendars := jsonb_set(grouped_calendars, ARRAY[group_calendar],
                coalesce(grouped_calendars->group_calendar, '[]'::jsonb) || decision_context);
            IF (group_stage.evidence->'changedCalendars' ? group_calendar OR group_member->'changed' = 'true'::jsonb)
                AND NOT (group_scope = ANY(changed_scopes)) THEN
                changed_scopes := array_append(changed_scopes, group_scope);
            END IF;
        END LOOP;
    END LOOP;
    IF (SELECT count(*) FROM public.serverpod_calendar_timezone_booking_group_review AS stage
        WHERE stage.upgrade_id = requested_upgrade) <> (SELECT count(*) FROM jsonb_object_keys(host_groups)) THEN
        RAISE EXCEPTION 'Timezone booking activation requires exact staged group coverage';
    END IF;
    FOR captured IN
        SELECT prep.scope_id, scope."scopeKey" AS scope_key, prep.calendar_scan_complete, prep.calendar_scanned
        FROM public.serverpod_calendar_timezone_scope_preparation AS prep
        JOIN public.serverpod_calendar_scope AS scope ON scope.id = prep.scope_id
        WHERE prep.upgrade_id = requested_upgrade ORDER BY prep.scope_id
    LOOP
        IF NOT captured.calendar_scan_complete THEN
            RAISE EXCEPTION 'Timezone booking review requires a completed calendar inventory';
        END IF;
        IF EXISTS (
            SELECT FROM public.serverpod_calendar_timezone_calendar_findings AS findings
            WHERE findings.upgrade_id = requested_upgrade AND findings.scope_id = captured.scope_id
                AND findings.reason IN (
                    'currentMissing', 'currentUnknown', 'candidateMissing', 'candidateUnknown',
                    'zoneProofMissing', 'missingCalendarData'
                )
        ) THEN
            RAISE EXCEPTION 'Timezone booking review requires resolved calendar identity and zone findings';
        END IF;
        checked_in_scope := 0;
        changed_in_scope := false;
        FOR current_calendar IN
            SELECT id FROM public.serverpod_calendar_identity
            WHERE "scopeKey" = captured.scope_key AND "deletedAt" IS NULL ORDER BY id
            LIMIT captured.calendar_scanned + 1
        LOOP
            checked_in_scope := checked_in_scope + 1;
            IF checked_in_scope > captured.calendar_scanned THEN
                RAISE EXCEPTION 'Timezone booking review calendar inventory changed';
            END IF;
            binding := public.serverpod_calendar_read_timezone_booking_review(
                requested_upgrade, admitted_generation, captured.scope_id, current_calendar
            );
            IF (binding->>'changed')::boolean IS NOT TRUE THEN
                CONTINUE;
            END IF;

            decision_context := host_context->(current_calendar::text);
            IF grouped_calendars ? current_calendar::text THEN
                IF NOT EXISTS (
                    SELECT FROM jsonb_array_elements(grouped_calendars->(current_calendar::text)) AS bound(value)
                    WHERE bound.value = decision_context
                ) THEN
                    RAISE EXCEPTION 'Timezone booking review host policy or grouping changed';
                END IF;
                reviewed_calendars := reviewed_calendars + 1;
                changed_in_scope := true;
                CONTINUE;
            END IF;
            SELECT * INTO decision FROM public.serverpod_calendar_timezone_booking_review
            WHERE upgrade_id = requested_upgrade AND scope_id = captured.scope_id AND calendar_id = current_calendar;
            IF NOT FOUND OR NOT decision.approved
                OR decision.input_digest IS DISTINCT FROM decode(binding->>'reviewDigest', 'hex')
            THEN
                RAISE EXCEPTION 'Timezone booking review requires a current affirmative host decision';
            END IF;
            IF decision.group_size > 1 THEN
                RAISE EXCEPTION 'Timezone booking review requires group-wide resource evidence';
            END IF;
            IF decision_context IS DISTINCT FROM jsonb_build_object(
                'groupingDigest', encode(decision.grouping_digest, 'hex'),
                'policyDigest', encode(decision.policy_digest, 'hex'),
                'groupSize', decision.group_size
            ) THEN
                RAISE EXCEPTION 'Timezone booking review host policy or grouping changed';
            END IF;
            reviewed_calendars := reviewed_calendars + 1;
            changed_in_scope := true;
        END LOOP;
        IF checked_in_scope <> captured.calendar_scanned THEN
            RAISE EXCEPTION 'Timezone booking review calendar inventory changed';
        END IF;
        IF changed_in_scope AND NOT (captured.scope_id = ANY(changed_scopes)) THEN
            changed_scopes := array_append(changed_scopes, captured.scope_id);
        END IF;
    END LOOP;

    IF reviewed_calendars <> (SELECT count(*) FROM jsonb_object_keys(host_context)) THEN
        RAISE EXCEPTION 'Timezone booking review host context contains unreviewed calendars';
    END IF;
    SELECT ARRAY(SELECT scope_id FROM unnest(changed_scopes) AS changed(scope_id) ORDER BY scope_id)
        INTO changed_scopes;
    RETURN NEXT;
END;
$preflight$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_preflight_timezone_booking_review(
    uuid, bigint, bigint, text, text, bigint, text, text, bigint, jsonb, jsonb
) FROM PUBLIC;

COMMIT;

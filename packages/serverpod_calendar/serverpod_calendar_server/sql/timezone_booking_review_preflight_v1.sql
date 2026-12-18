-- Apply as schema owner after timezone_booking_host_review_v1.sql
-- and timezone_final_activation_guards_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_preflight_timezone_booking_review(
    requested_upgrade uuid, admitted_generation bigint, expected_preparation_revision bigint,
    current_release text, current_digest text, current_profile bigint,
    candidate_release text, candidate_digest text, candidate_profile bigint, host_context jsonb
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
BEGIN
    -- The trusted host supplies a coordinated policy and grouping snapshot
    -- in the same transaction, after establishing its maintenance freeze.
    IF jsonb_typeof(host_context) IS DISTINCT FROM 'object' OR octet_length(host_context::text) > 33554432 THEN
        RAISE EXCEPTION 'Invalid timezone booking review host context';
    END IF;
    PERFORM public.serverpod_calendar_lock_timezone_activation_inputs(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile,
        candidate_release, candidate_digest, candidate_profile
    );

    reviewed_calendars := 0;
    changed_scopes := ARRAY[]::bigint[];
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
            decision_context := host_context->(current_calendar::text);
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
        IF changed_in_scope THEN
            changed_scopes := array_append(changed_scopes, captured.scope_id);
        END IF;
    END LOOP;

    IF reviewed_calendars <> (SELECT count(*) FROM jsonb_object_keys(host_context)) THEN
        RAISE EXCEPTION 'Timezone booking review host context contains unreviewed calendars';
    END IF;
    RETURN NEXT;
END;
$preflight$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_preflight_timezone_booking_review(
    uuid, bigint, bigint, text, text, bigint, text, text, bigint, jsonb
) FROM PUBLIC;

COMMIT;

-- Install after the booking review reader and final activation guards.
BEGIN;

CREATE TABLE IF NOT EXISTS public.serverpod_calendar_timezone_booking_group_review (
    upgrade_id uuid NOT NULL,
    grouping_digest text NOT NULL CHECK (grouping_digest ~ '^[0-9a-f]{64}$'),
    anchor_scope bigint NOT NULL,
    policy_digest text NOT NULL CHECK (policy_digest ~ '^[0-9a-f]{64}$'),
    input_digest text NOT NULL CHECK (input_digest ~ '^[0-9a-f]{64}$'),
    evidence jsonb NOT NULL,
    approved boolean NOT NULL,
    audit_ref text NOT NULL CHECK (audit_ref ~ '^[A-Za-z0-9._:/-]{1,128}$'),
    PRIMARY KEY (upgrade_id, grouping_digest),
    FOREIGN KEY (upgrade_id, anchor_scope)
        REFERENCES public.serverpod_calendar_timezone_scope_preparation (upgrade_id, scope_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_booking_group_review FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_booking_group(
    requested_upgrade uuid, admitted_generation bigint, expected_preparation_revision bigint,
    current_release text, current_digest text, current_profile bigint,
    candidate_release text, candidate_digest text, candidate_profile bigint,
    grouping_digest text, policy_digest text, requested_members jsonb
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $read$
DECLARE
    member jsonb;
    scope_id_value bigint;
    calendar_id_value uuid;
    seen uuid[] := ARRAY[]::uuid[];
    booking jsonb;
    reviewed jsonb;
    members jsonb := '[]'::jsonb;
    capture jsonb;
BEGIN
    IF (grouping_digest ~ '^[0-9a-f]{64}$' AND policy_digest ~ '^[0-9a-f]{64}$') IS NOT TRUE
        OR jsonb_typeof(requested_members) IS DISTINCT FROM 'array'
        OR octet_length(requested_members::text) > 32768 THEN
        RAISE EXCEPTION 'Invalid timezone booking group membership';
    END IF;
    IF jsonb_array_length(requested_members) NOT BETWEEN 2 AND 256 THEN
        RAISE EXCEPTION 'Invalid timezone booking group size';
    END IF;
    PERFORM public.serverpod_calendar_lock_timezone_activation_inputs(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile, candidate_release, candidate_digest, candidate_profile
    );
    FOR member IN SELECT value FROM jsonb_array_elements(requested_members)
        ORDER BY value->>'scopeId', value->>'calendarId'
    LOOP
        IF (jsonb_typeof(member->'scopeId') = 'number' AND (member->>'scopeId') ~ '^[1-9][0-9]{0,15}$'
            AND (member->>'calendarId') ~ '^[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}$'
            AND member = jsonb_build_object('scopeId', member->'scopeId', 'calendarId', member->'calendarId')) IS NOT TRUE THEN
            RAISE EXCEPTION 'Invalid timezone booking group member';
        END IF;
        scope_id_value := (member->>'scopeId')::bigint;
        calendar_id_value := (member->>'calendarId')::uuid;
        IF calendar_id_value = ANY(seen) THEN
            RAISE EXCEPTION 'Duplicate timezone booking group calendar';
        END IF;
        seen := array_append(seen, calendar_id_value);
        reviewed := public.serverpod_calendar_read_timezone_booking_review(
            requested_upgrade, admitted_generation, scope_id_value, calendar_id_value
        );
        booking := public.serverpod_calendar_read_timezone_calendar_bookings(
            requested_upgrade, admitted_generation, scope_id_value, calendar_id_value
        );
        IF booking->>'inputDigest' IS DISTINCT FROM reviewed->>'inputDigest' THEN
            RAISE EXCEPTION 'Timezone booking group member input changed';
        END IF;
        members := members || jsonb_build_array(member || jsonb_build_object(
            'reviewDigest', reviewed->'reviewDigest', 'changed', reviewed->'changed', 'booking', booking
        ));
        IF octet_length(members::text) > 33554432 THEN
            RAISE EXCEPTION 'Timezone booking group exceeds its proof input budget';
        END IF;
    END LOOP;
    capture := jsonb_build_object(
        'upgradeId', requested_upgrade, 'generation', admitted_generation, 'preparationRevision', expected_preparation_revision,
        'current', jsonb_build_object('iana', current_release, 'sha256', current_digest),
        'candidate', jsonb_build_object('iana', candidate_release, 'sha256', candidate_digest),
        'profile', current_profile, 'groupingDigest', grouping_digest, 'policyDigest', policy_digest, 'members', members
    );
    RETURN jsonb_build_object('groupInputJson', capture::text,
        'groupInputDigest', encode(sha256(convert_to(capture::text, 'UTF8')), 'hex'));
END;
$read$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_record_timezone_booking_group(
    requested_upgrade uuid, admitted_generation bigint, expected_preparation_revision bigint,
    current_release text, current_digest text, current_profile bigint,
    candidate_release text, candidate_digest text, candidate_profile bigint,
    requested_grouping_digest text, requested_policy_digest text, requested_members jsonb,
    verified_report jsonb, approve_change boolean, host_audit_ref text
) RETURNS integer
LANGUAGE plpgsql SET search_path = pg_catalog
AS $record$
DECLARE
    current_capture jsonb;
    member_input jsonb;
    summary jsonb;
    report_outcome text := verified_report->>'outcome';
    changed_calendars jsonb := verified_report->'changedCalendars';
    recorded_anchor bigint;
    inserted integer;
BEGIN
    IF jsonb_typeof(verified_report) IS DISTINCT FROM 'object' OR octet_length(verified_report::text) > 16384
        OR approve_change IS NULL OR (host_audit_ref ~ '^[A-Za-z0-9._:/-]{1,128}$') IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid timezone booking group decision';
    END IF;
    current_capture := public.serverpod_calendar_read_timezone_booking_group(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile, candidate_release, candidate_digest, candidate_profile,
        requested_grouping_digest, requested_policy_digest, requested_members
    );
    IF verified_report->'groupInputDigest' IS DISTINCT FROM current_capture->'groupInputDigest' THEN
        RAISE EXCEPTION 'Timezone booking group proof does not match the current capture';
    END IF;
    member_input := (current_capture->>'groupInputJson')::jsonb->'members';
    IF report_outcome = 'blocked' THEN
        IF approve_change OR (verified_report->>'reason' IN (
            'sourceLimit', 'unavailableEvent', 'invalidEventInputs', 'inputLimit',
            'eventProjectionBlocked', 'projectedBookingLimit', 'overlapWorkLimit'
        )) IS NOT TRUE OR verified_report - ARRAY['groupInputDigest', 'outcome', 'reason'] <> '{}'::jsonb THEN
            RAISE EXCEPTION 'Invalid timezone booking group blocker';
        END IF;
    ELSE
        IF (report_outcome IN ('unchanged', 'changed')) IS NOT TRUE
            OR jsonb_typeof(changed_calendars) IS DISTINCT FROM 'array'
            OR verified_report - ARRAY['groupInputDigest', 'outcome', 'currentSummary', 'candidateSummary', 'changedCalendars']
                <> '{}'::jsonb THEN
            RAISE EXCEPTION 'Invalid timezone booking group proof';
        END IF;
        FOREACH summary IN ARRAY ARRAY[verified_report->'currentSummary', verified_report->'candidateSummary']
        LOOP
            IF (jsonb_typeof(summary->'pairs') = 'number'
                AND (summary->>'pairs') ~ '^(0|[1-9][0-9]{0,4})$'
                AND (summary->>'pairs')::integer <= 50000
                AND (summary->>'digest') ~ '^[0-9a-f]{64}$'
                AND summary = jsonb_build_object('pairs', summary->'pairs', 'digest', summary->'digest')) IS NOT TRUE THEN
                RAISE EXCEPTION 'Invalid timezone booking group overlap summary';
            END IF;
        END LOOP;
        IF (report_outcome = 'unchanged' AND (
                verified_report->'currentSummary' IS DISTINCT FROM verified_report->'candidateSummary'
                OR jsonb_array_length(changed_calendars) <> 0
            )) OR (report_outcome = 'changed' AND (
                verified_report #>> '{currentSummary,digest}' = verified_report #>> '{candidateSummary,digest}'
                OR jsonb_array_length(changed_calendars) NOT BETWEEN 2 AND 256
            )) OR EXISTS (
                SELECT FROM jsonb_array_elements(changed_calendars) AS changed(value)
                WHERE NOT EXISTS (SELECT FROM jsonb_array_elements(member_input) AS members(value)
                    WHERE members.value->'calendarId' = changed.value)
            ) OR jsonb_array_length(changed_calendars) <> (
                SELECT count(DISTINCT value) FROM jsonb_array_elements(changed_calendars)
            ) THEN
            RAISE EXCEPTION 'Inconsistent timezone booking group overlap outcome';
        END IF;
    END IF;
    SELECT min((value->>'scopeId')::bigint) INTO recorded_anchor FROM jsonb_array_elements(member_input);
    INSERT INTO public.serverpod_calendar_timezone_booking_group_review (
        upgrade_id, grouping_digest, anchor_scope, policy_digest, input_digest, evidence, approved, audit_ref
    ) VALUES (requested_upgrade, requested_grouping_digest, recorded_anchor, requested_policy_digest,
        current_capture->>'groupInputDigest', verified_report - 'groupInputDigest', approve_change, host_audit_ref)
    ON CONFLICT DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_booking_group_review AS stage
        WHERE stage.upgrade_id = requested_upgrade AND stage.grouping_digest = requested_grouping_digest
            AND stage.policy_digest = requested_policy_digest AND stage.input_digest = current_capture->>'groupInputDigest'
            AND stage.evidence = verified_report - 'groupInputDigest'
            AND stage.approved = approve_change AND stage.audit_ref = host_audit_ref
    ) THEN
        RAISE EXCEPTION 'Timezone booking group decision conflicts with the recorded result';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_booking_group(
    uuid, bigint, bigint, text, text, bigint, text, text, bigint, text, text, jsonb
) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_booking_group(
    uuid, bigint, bigint, text, text, bigint, text, text, bigint, text, text, jsonb, jsonb, boolean, text
) FROM PUBLIC;

COMMIT;

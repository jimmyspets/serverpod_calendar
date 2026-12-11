-- Apply as schema owner after timezone_booking_overlap_evidence_v1.sql
-- and timezone_combined_coverage_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_booking_review (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    calendar_id uuid NOT NULL,
    input_digest bytea NOT NULL CHECK (octet_length(input_digest) = 32),
    grouping_digest bytea NOT NULL CHECK (octet_length(grouping_digest) = 32),
    policy_digest bytea NOT NULL CHECK (octet_length(policy_digest) = 32),
    group_size integer NOT NULL CHECK (group_size BETWEEN 0 AND 256),
    approved boolean NOT NULL,
    audit_ref text NOT NULL CHECK (audit_ref ~ '^[A-Za-z0-9._:/-]{1,128}$'),
    PRIMARY KEY (upgrade_id, scope_id, calendar_id),
    FOREIGN KEY (upgrade_id, scope_id, calendar_id)
        REFERENCES public.serverpod_calendar_timezone_booking_overlap (upgrade_id, scope_id, calendar_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_booking_review FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_read_timezone_booking_review(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_calendar uuid
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $review$
DECLARE
    paired jsonb;
    booking_input jsonb;
    coverage public.serverpod_calendar_timezone_combined_coverage%ROWTYPE;
    overlap public.serverpod_calendar_timezone_booking_overlap%ROWTYPE;
    cover_hash text;
    binding jsonb;
BEGIN
    paired := public.serverpod_calendar_read_timezone_combined_coverage(
        requested_upgrade, admitted_generation, requested_scope, requested_calendar
    );
    booking_input := (paired #>> '{bookings,calendarInputJson}')::jsonb;
    SELECT coverage_row.* INTO coverage
    FROM public.serverpod_calendar_timezone_combined_coverage AS coverage_row
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope AND calendar_id = requested_calendar;
    SELECT overlap_row.* INTO overlap
    FROM public.serverpod_calendar_timezone_booking_overlap AS overlap_row
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope AND calendar_id = requested_calendar;
    IF coverage.calendar_id IS NULL OR overlap.calendar_id IS NULL THEN
        RAISE EXCEPTION 'Timezone booking review requires both coverage and overlap evidence';
    END IF;
    IF coverage.calendar_revision IS DISTINCT FROM (booking_input->>'calendarRevision')::bigint
        OR overlap.calendar_revision IS DISTINCT FROM coverage.calendar_revision
        OR coverage.booking_digest IS DISTINCT FROM decode(paired #>> '{bookings,inputDigest}', 'hex')
        OR overlap.booking_digest IS DISTINCT FROM coverage.booking_digest
        OR coverage.availability_digest IS DISTINCT FROM decode(paired #>> '{availability,inputDigest}', 'hex')
    THEN
        RAISE EXCEPTION 'Timezone booking review evidence is stale';
    END IF;
    IF coverage.outcome = 'blocked' OR overlap.outcome = 'blocked' THEN
        RAISE EXCEPTION 'Timezone booking review is blocked by coverage or overlap evidence';
    END IF;

    cover_hash := encode(sha256(convert_to(
        (jsonb_build_object('outcome', coverage.outcome) || coverage.evidence)::text, 'UTF8'
    )), 'hex');
    binding := ((paired->'bookings') - 'calendarInputJson') || jsonb_build_object(
        'calendarId', requested_calendar, 'calendarRevision', coverage.calendar_revision,
        'availabilityInputDigest', paired #> '{availability,inputDigest}',
        'coverageReportDigest', cover_hash, 'overlapReportDigest', encode(overlap.report_digest, 'hex'),
        'changed', coverage.outcome = 'changed' OR overlap.outcome = 'changed'
            OR jsonb_array_length(coverage.evidence->'changedBookingEvents') > 0
    );
    RETURN binding || jsonb_build_object(
        'reviewDigest', encode(sha256(convert_to(binding::text, 'UTF8')), 'hex')
    );
END;
$review$;

CREATE FUNCTION public.serverpod_calendar_record_timezone_booking_review(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, requested_calendar uuid,
    reviewed_digest text, requested_grouping_digest text, requested_policy_digest text,
    requested_group_size integer, approve_change boolean, host_audit_ref text
) RETURNS integer
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $record$
DECLARE
    binding jsonb;
    inserted integer;
BEGIN
    IF (reviewed_digest ~ '^[0-9a-f]{64}$' AND requested_grouping_digest ~ '^[0-9a-f]{64}$'
        AND requested_policy_digest ~ '^[0-9a-f]{64}$' AND requested_group_size BETWEEN 0 AND 256
        AND approve_change IS NOT NULL AND host_audit_ref ~ '^[A-Za-z0-9._:/-]{1,128}$') IS NOT TRUE
    THEN
        RAISE EXCEPTION 'Invalid timezone booking review decision';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    binding := public.serverpod_calendar_read_timezone_booking_review(
        requested_upgrade, admitted_generation, requested_scope, requested_calendar
    );
    IF (binding->>'changed')::boolean IS NOT TRUE
        OR reviewed_digest IS DISTINCT FROM binding->>'reviewDigest'
    THEN
        RAISE EXCEPTION 'Timezone booking review decision does not match changed evidence';
    END IF;
    IF approve_change AND requested_group_size > 1 THEN
        RAISE EXCEPTION 'Timezone booking review requires group-wide evidence for affected multi-calendar resources';
    END IF;

    INSERT INTO public.serverpod_calendar_timezone_booking_review (
        upgrade_id, scope_id, calendar_id, input_digest, grouping_digest, policy_digest,
        group_size, approved, audit_ref
    ) VALUES (
        requested_upgrade, requested_scope, requested_calendar, decode(reviewed_digest, 'hex'),
        decode(requested_grouping_digest, 'hex'), decode(requested_policy_digest, 'hex'),
        requested_group_size, approve_change, host_audit_ref
    ) ON CONFLICT DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_booking_review AS saved
        WHERE saved.upgrade_id = requested_upgrade AND saved.scope_id = requested_scope
            AND saved.calendar_id = requested_calendar AND saved.input_digest = decode(reviewed_digest, 'hex')
            AND saved.grouping_digest = decode(requested_grouping_digest, 'hex')
            AND saved.policy_digest = decode(requested_policy_digest, 'hex')
            AND saved.group_size = requested_group_size AND saved.approved = approve_change
            AND saved.audit_ref = host_audit_ref
    ) THEN
        RAISE EXCEPTION 'Timezone booking review conflicts with the recorded decision';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_booking_review(uuid, bigint, bigint, uuid)
    FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_booking_review(
    uuid, bigint, bigint, uuid, text, text, text, integer, boolean, text
) FROM PUBLIC;

COMMIT;

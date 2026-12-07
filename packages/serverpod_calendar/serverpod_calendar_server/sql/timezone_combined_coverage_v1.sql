-- Apply once as schema owner after timezone_calendar_booking_inputs_v1.sql
-- and timezone_availability_inputs_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_read_timezone_combined_coverage(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_calendar uuid
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    bookings jsonb;
    availability jsonb;
BEGIN
    IF requested_calendar IS NULL THEN
        RAISE EXCEPTION 'Combined calendar coverage requires a calendar identity';
    END IF;
    -- The first reader holds the shared activation and captured scope locks
    -- through both reads. Both readers validate their complete inventories.
    bookings := public.serverpod_calendar_read_timezone_calendar_bookings(
        requested_upgrade, admitted_generation, requested_scope, requested_calendar
    );
    availability := public.serverpod_calendar_read_timezone_availability_inputs(
        requested_upgrade, admitted_generation, requested_scope, NULL, true, requested_calendar
    );
    IF (bookings - 'calendarInputJson' - 'inputDigest')
        IS DISTINCT FROM (availability - 'calendarInputJson' - 'inputDigest')
    THEN
        RAISE EXCEPTION 'Combined calendar coverage inputs moved during the read';
    END IF;
    RETURN jsonb_build_object('bookings', bookings, 'availability', availability);
END;
$read$;

CREATE TABLE public.serverpod_calendar_timezone_combined_coverage (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    calendar_id uuid NOT NULL,
    calendar_revision bigint NOT NULL CHECK (calendar_revision BETWEEN 1 AND 9007199254740991),
    booking_digest bytea NOT NULL CHECK (octet_length(booking_digest) = 32),
    availability_digest bytea NOT NULL CHECK (octet_length(availability_digest) = 32),
    outcome text NOT NULL CHECK (outcome IN ('unchanged', 'changed', 'blocked')),
    evidence jsonb NOT NULL,
    PRIMARY KEY (upgrade_id, scope_id, calendar_id),
    FOREIGN KEY (upgrade_id, scope_id)
        REFERENCES public.serverpod_calendar_timezone_scope_preparation (upgrade_id, scope_id)
);

CREATE FUNCTION public.serverpod_calendar_record_timezone_combined_coverage(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_calendar uuid, report jsonb
) RETURNS integer
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $record$
DECLARE
    paired jsonb;
    bookings jsonb;
    availability jsonb;
    facts jsonb;
    proof jsonb;
    result text;
    family text;
    reason text;
    source_blocker text;
    member_key text;
    member_id text;
    sources jsonb;
    projection jsonb;
    partition jsonb;
    changed_events jsonb;
    event_key text;
    previous_event text;
    target_revision bigint;
    booking_hash bytea;
    availability_hash bytea;
    inserted integer;
BEGIN
    IF report IS NULL OR jsonb_typeof(report) IS DISTINCT FROM 'object'
        OR octet_length(report::text) > 32768
    THEN
        RAISE EXCEPTION 'Invalid combined calendar coverage report';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    paired := public.serverpod_calendar_read_timezone_combined_coverage(
        requested_upgrade, admitted_generation, requested_scope, requested_calendar
    );
    bookings := (paired #>> '{bookings,calendarInputJson}')::jsonb;
    availability := (paired #>> '{availability,calendarInputJson}')::jsonb;
    facts := ((paired->'bookings') - ARRAY['calendarInputJson', 'inputDigest']) || jsonb_build_object(
        'calendarId', bookings->'calendarId', 'calendarRevision', bookings->'calendarRevision',
        'bookingInputDigest', paired #> '{bookings,inputDigest}',
        'availabilityInputDigest', paired #> '{availability,inputDigest}'
    );
    proof := report - ARRAY(SELECT jsonb_object_keys(facts));
    IF report IS DISTINCT FROM facts || proof
        OR bookings->'calendarRevision' IS DISTINCT FROM availability->'calendarRevision'
        OR bookings->'calendarId' IS DISTINCT FROM availability->'calendarId'
    THEN
        RAISE EXCEPTION 'Combined calendar coverage report does not match the current page';
    END IF;

    reason := proof->>'reason';
    family := proof->>'blockedFamily';
    IF reason IS NOT NULL THEN
        CASE family
            WHEN 'bookings' THEN
                source_blocker := bookings->>'inputBlocker';
                member_key := 'blockedEvent';
                member_id := 'eventId';
                sources := bookings->'events';
                IF source_blocker IS NULL
                    AND reason NOT IN ('invalidEventInputs', 'eventProjectionBlocked', 'projectedBookingLimit')
                THEN
                    RAISE EXCEPTION 'Invalid combined calendar booking blocker';
                END IF;
            WHEN 'availability' THEN
                source_blocker := availability->>'inputBlocker';
                member_key := 'blockedRule';
                member_id := 'ruleId';
                sources := availability->'rules';
                IF source_blocker IS NULL AND reason NOT IN (
                    'invalidRuleInputs', 'invalidRulePolicy', 'ruleProjectionBlocked', 'projectedOpeningLimit'
                ) THEN
                    RAISE EXCEPTION 'Invalid combined calendar availability blocker';
                END IF;
            ELSE
                RAISE EXCEPTION 'Invalid combined calendar blocker family';
        END CASE;
        IF source_blocker IS NOT NULL THEN
            IF proof IS DISTINCT FROM jsonb_build_object(
                'outcome', 'blocked', 'blockedFamily', family, 'reason', source_blocker
            ) THEN
                RAISE EXCEPTION 'Invalid combined calendar input blocker';
            END IF;
        ELSIF NOT EXISTS (
            SELECT FROM jsonb_array_elements(sources) AS source(value)
            WHERE value->member_id = proof->member_key AND proof->>member_key IS NOT NULL
        ) OR proof IS DISTINCT FROM jsonb_build_object(
            'outcome', 'blocked', 'blockedFamily', family, 'reason', reason, member_key, proof->member_key
        ) THEN
            RAISE EXCEPTION 'Invalid combined calendar source blocker';
        END IF;
        result := 'blocked';
    ELSE
        IF bookings->>'inputBlocker' IS NOT NULL OR availability->>'inputBlocker' IS NOT NULL THEN
            RAISE EXCEPTION 'Combined calendar coverage inputs are blocked';
        END IF;
        partition := proof->'partition';
        FOREACH projection IN ARRAY ARRAY[partition->'current', partition->'candidate'] LOOP
            IF jsonb_typeof(projection->'intervals') IS DISTINCT FROM 'number'
                OR coalesce(projection->>'intervals', '') !~ '^[1-9][0-9]{0,4}$'
                OR coalesce(projection->>'digest', '') !~ '^[0-9a-f]{64}$'
                OR projection IS DISTINCT FROM jsonb_build_object(
                    'intervals', projection->'intervals', 'digest', projection->'digest'
                )
            THEN
                RAISE EXCEPTION 'Invalid combined calendar coverage partition';
            END IF;
            IF (projection->>'intervals')::integer > 30259 THEN
                RAISE EXCEPTION 'Combined calendar coverage exceeds its interval limit';
            END IF;
        END LOOP;
        result := CASE WHEN partition #>> '{current,digest}' = partition #>> '{candidate,digest}'
            THEN 'unchanged' ELSE 'changed' END;
        changed_events := proof->'changedBookingEvents';
        IF jsonb_typeof(changed_events) IS DISTINCT FROM 'array' THEN
            RAISE EXCEPTION 'Invalid combined calendar changed booking list';
        END IF;
        IF jsonb_array_length(changed_events) > 256 THEN
            RAISE EXCEPTION 'Invalid combined calendar changed booking list';
        END IF;
        FOR event_key IN SELECT value FROM jsonb_array_elements_text(changed_events) LOOP
            IF event_key IS NULL OR previous_event COLLATE "C" >= event_key COLLATE "C" OR NOT EXISTS (
                SELECT FROM jsonb_array_elements(bookings->'events') AS event(value)
                WHERE value->>'eventId' = event_key AND value->>'status' IN ('confirmed', 'tentative')
                    AND value->>'transparency' = 'opaque'
            ) THEN
                RAISE EXCEPTION 'Invalid combined calendar changed booking event';
            END IF;
            previous_event := event_key;
        END LOOP;
        IF partition IS DISTINCT FROM jsonb_build_object(
            'current', partition->'current', 'candidate', partition->'candidate'
        ) OR (result = 'unchanged' AND partition->'current' IS DISTINCT FROM partition->'candidate')
            OR proof IS DISTINCT FROM jsonb_build_object(
                'outcome', result, 'partition', partition, 'changedBookingEvents', changed_events
            )
        THEN
            RAISE EXCEPTION 'Inconsistent combined calendar coverage outcome';
        END IF;
    END IF;

    target_revision := (bookings->>'calendarRevision')::bigint;
    booking_hash := decode(paired #>> '{bookings,inputDigest}', 'hex');
    availability_hash := decode(paired #>> '{availability,inputDigest}', 'hex');
    INSERT INTO public.serverpod_calendar_timezone_combined_coverage
        (upgrade_id, scope_id, calendar_id, calendar_revision, booking_digest, availability_digest, outcome, evidence)
    VALUES (requested_upgrade, requested_scope, requested_calendar, target_revision,
        booking_hash, availability_hash, result, proof - 'outcome')
    ON CONFLICT (upgrade_id, scope_id, calendar_id) DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_combined_coverage AS stored
        WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
            AND stored.calendar_id = requested_calendar AND stored.calendar_revision = target_revision
            AND stored.booking_digest = booking_hash AND stored.availability_digest = availability_hash
            AND stored.outcome = result AND stored.evidence = proof - 'outcome'
    ) THEN
        RAISE EXCEPTION 'Combined calendar coverage conflicts with its recorded result';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON TABLE public.serverpod_calendar_timezone_combined_coverage FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_combined_coverage(uuid, bigint, bigint, uuid)
FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_combined_coverage(uuid, bigint, bigint, uuid, jsonb)
FROM PUBLIC;

COMMIT;

-- Apply as schema owner after timezone_calendar_booking_inputs_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_booking_overlap (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    calendar_id uuid NOT NULL,
    calendar_revision bigint NOT NULL CHECK (calendar_revision > 0),
    booking_digest bytea NOT NULL CHECK (octet_length(booking_digest) = 32),
    report_digest bytea NOT NULL CHECK (octet_length(report_digest) = 32),
    outcome text NOT NULL CHECK (outcome IN ('unchanged', 'changed', 'blocked')),
    PRIMARY KEY (upgrade_id, scope_id, calendar_id),
    FOREIGN KEY (upgrade_id, scope_id)
        REFERENCES public.serverpod_calendar_timezone_scope_preparation (upgrade_id, scope_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_booking_overlap FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_record_timezone_booking_overlap(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_calendar uuid, report jsonb
) RETURNS integer
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $record$
DECLARE
    page jsonb;
    source jsonb;
    facts jsonb;
    proof jsonb;
    result text;
    blocker text;
    pairs jsonb;
    pair jsonb;
    first_event text;
    second_event text;
    previous_pair text;
    eligible_events text[];
    summary jsonb;
    current_count integer;
    candidate_count integer;
    removed_count integer := 0;
    introduced_count integer := 0;
    changed_count integer := 0;
    revision bigint;
    booking_hash bytea;
    report_hash bytea;
    inserted integer;
BEGIN
    IF jsonb_typeof(report) IS DISTINCT FROM 'object' OR octet_length(report::text) > 262144 THEN
        RAISE EXCEPTION 'Invalid timezone booking overlap report';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    page := public.serverpod_calendar_read_timezone_calendar_bookings(
        requested_upgrade, admitted_generation, requested_scope, requested_calendar
    );
    source := (page->>'calendarInputJson')::jsonb;
    facts := (page - 'calendarInputJson') || jsonb_build_object(
        'calendarId', source->'calendarId', 'calendarRevision', source->'calendarRevision'
    );
    proof := report - ARRAY(SELECT jsonb_object_keys(facts));
    IF report IS DISTINCT FROM facts || proof THEN
        RAISE EXCEPTION 'Timezone booking overlap report does not match the current page';
    END IF;

    result := proof->>'outcome';
    blocker := proof->>'reason';
    IF source->>'inputBlocker' IS NOT NULL THEN
        IF proof IS DISTINCT FROM jsonb_build_object('outcome', 'blocked', 'reason', source->>'inputBlocker') THEN
            RAISE EXCEPTION 'Timezone booking overlap input is blocked';
        END IF;
    ELSIF result = 'blocked' THEN
        IF (blocker IN ('overlapWorkLimit', 'overlapChangeLimit')
            AND proof = jsonb_build_object('outcome', 'blocked', 'reason', blocker)) IS NOT TRUE
            AND (blocker IN ('invalidEventInputs', 'eventProjectionBlocked', 'projectedBookingLimit')
                AND EXISTS (
                    SELECT FROM jsonb_array_elements(source->'events') AS event(value)
                    WHERE value->>'eventId' = proof->>'blockedEvent' AND (
                        blocker = 'invalidEventInputs' OR (
                            value->>'status' IN ('confirmed', 'tentative') AND value->>'transparency' = 'opaque'
                        )
                    )
                ) AND proof = jsonb_build_object(
                    'outcome', 'blocked', 'reason', blocker, 'blockedEvent', proof->>'blockedEvent'
                )) IS NOT TRUE
        THEN
            RAISE EXCEPTION 'Invalid timezone booking overlap blocker';
        END IF;
    ELSE
        pairs := proof->'changedPairs';
        IF jsonb_typeof(pairs) IS DISTINCT FROM 'array'
            OR jsonb_typeof(proof->'currentPairs') IS DISTINCT FROM 'number'
            OR jsonb_typeof(proof->'candidatePairs') IS DISTINCT FROM 'number'
            OR (proof->>'currentPairs') !~ '^[0-9]{1,5}$'
            OR (proof->>'candidatePairs') !~ '^[0-9]{1,5}$'
            OR proof IS DISTINCT FROM jsonb_build_object(
                'outcome', result, 'currentPairs', proof->'currentPairs',
                'candidatePairs', proof->'candidatePairs', 'changedPairs', pairs
            )
        THEN
            RAISE EXCEPTION 'Invalid timezone booking overlap summary';
        END IF;
        IF jsonb_array_length(pairs) > 512
            OR result IS DISTINCT FROM (CASE WHEN jsonb_array_length(pairs) = 0 THEN 'unchanged' ELSE 'changed' END)
        THEN
            RAISE EXCEPTION 'Inconsistent timezone booking overlap outcome';
        END IF;
        SELECT coalesce(array_agg(value->>'eventId'), ARRAY[]::text[]) INTO eligible_events
        FROM jsonb_array_elements(source->'events') AS event(value)
        WHERE value->>'status' IN ('confirmed', 'tentative') AND value->>'transparency' = 'opaque';

        FOR pair IN SELECT value FROM jsonb_array_elements(pairs)
        LOOP
            first_event := pair #>> '{events,0}';
            second_event := pair #>> '{events,1}';
            IF (first_event = ANY(eligible_events) AND second_event = ANY(eligible_events)
                AND first_event COLLATE "C" < second_event COLLATE "C") IS NOT TRUE
                OR previous_pair COLLATE "C" >= (first_event || second_event) COLLATE "C"
                OR pair IS DISTINCT FROM jsonb_strip_nulls(jsonb_build_object(
                    'events', jsonb_build_array(first_event, second_event), 'outcome', pair->>'outcome',
                    'current', pair->'current', 'candidate', pair->'candidate'
                ))
            THEN
                RAISE EXCEPTION 'Invalid timezone booking overlap pair';
            END IF;
            previous_pair := first_event || second_event;
            FOR summary IN SELECT value FROM jsonb_each(pair) WHERE key IN ('current', 'candidate')
            LOOP
                IF (jsonb_typeof(summary->'intervals') = 'number'
                    AND (summary->>'intervals') ~ '^[1-9][0-9]{0,4}$'
                    AND jsonb_typeof(summary->'digest') = 'string'
                    AND (summary->>'digest') ~ '^[0-9a-f]{64}$'
                    AND summary = jsonb_build_object('intervals', summary->'intervals', 'digest', summary->'digest')
                ) IS NOT TRUE THEN
                    RAISE EXCEPTION 'Invalid timezone booking overlap pair summary';
                END IF;
            END LOOP;
            CASE
                WHEN pair->>'outcome' = 'introduced' AND NOT (pair ? 'current') AND pair ? 'candidate' THEN
                    introduced_count := introduced_count + 1;
                WHEN pair->>'outcome' = 'removed' AND pair ? 'current' AND NOT (pair ? 'candidate') THEN
                    removed_count := removed_count + 1;
                WHEN pair->>'outcome' = 'changed' AND pair ?& ARRAY['current', 'candidate']
                    AND pair #>> '{current,digest}' <> pair #>> '{candidate,digest}' THEN
                    changed_count := changed_count + 1;
                ELSE RAISE EXCEPTION 'Inconsistent timezone booking overlap pair outcome';
            END CASE;
        END LOOP;
        current_count := (proof->>'currentPairs')::integer;
        candidate_count := (proof->>'candidatePairs')::integer;
        IF current_count > cardinality(eligible_events) * (cardinality(eligible_events) - 1) / 2
            OR candidate_count > cardinality(eligible_events) * (cardinality(eligible_events) - 1) / 2
            OR current_count < removed_count + changed_count
            OR candidate_count < introduced_count + changed_count
            OR candidate_count - current_count <> introduced_count - removed_count
        THEN
            RAISE EXCEPTION 'Inconsistent timezone booking overlap counts';
        END IF;
    END IF;

    revision := (source->>'calendarRevision')::bigint;
    booking_hash := decode(page->>'inputDigest', 'hex');
    report_hash := sha256(convert_to(report::text, 'UTF8'));
    INSERT INTO public.serverpod_calendar_timezone_booking_overlap (
        upgrade_id, scope_id, calendar_id, calendar_revision, booking_digest, report_digest, outcome
    ) VALUES (
        requested_upgrade, requested_scope, requested_calendar, revision, booking_hash, report_hash, result
    ) ON CONFLICT DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_booking_overlap AS saved
        WHERE saved.upgrade_id = requested_upgrade AND saved.scope_id = requested_scope
            AND saved.calendar_id = requested_calendar AND saved.calendar_revision = revision
            AND saved.booking_digest = booking_hash AND saved.report_digest = report_hash AND saved.outcome = result
    ) THEN
        RAISE EXCEPTION 'Timezone booking overlap report conflicts with recorded evidence';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_booking_overlap(uuid, bigint, bigint, uuid, jsonb)
    FROM PUBLIC;

COMMIT;

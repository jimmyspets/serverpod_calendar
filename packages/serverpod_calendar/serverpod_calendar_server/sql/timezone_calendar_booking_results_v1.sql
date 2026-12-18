-- Apply once as schema owner after timezone_calendar_booking_inputs_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_calendar_booking_coverage (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    calendar_id uuid NOT NULL,
    calendar_revision bigint NOT NULL CHECK (calendar_revision BETWEEN 1 AND 9007199254740991),
    input_digest bytea NOT NULL CHECK (octet_length(input_digest) = 32),
    outcome text NOT NULL CHECK (outcome IN ('unchanged', 'changed', 'blocked')),
    evidence jsonb NOT NULL,
    PRIMARY KEY (upgrade_id, scope_id, calendar_id),
    FOREIGN KEY (upgrade_id, scope_id)
        REFERENCES public.serverpod_calendar_timezone_scope_preparation (upgrade_id, scope_id)
);

REVOKE ALL ON public.serverpod_calendar_timezone_calendar_booking_coverage FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_record_timezone_calendar_booking_coverage(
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
    partition jsonb;
    projection jsonb;
    result text;
    blocker text;
    event_key text;
    changed_events jsonb;
    previous_event text;
    source_revision bigint;
    digest bytea;
    inserted integer;
BEGIN
    IF requested_calendar IS NULL OR report IS NULL
        OR jsonb_typeof(report) IS DISTINCT FROM 'object' OR octet_length(report::text) > 16384
    THEN
        RAISE EXCEPTION 'Invalid calendar booking report';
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
        RAISE EXCEPTION 'Calendar booking report does not match the current page';
    END IF;

    blocker := proof->>'reason';
    event_key := proof->>'blockedEvent';
    IF source->>'inputBlocker' IS NOT NULL THEN
        IF proof IS DISTINCT FROM jsonb_build_object(
            'outcome', 'blocked', 'reason', source->>'inputBlocker'
        ) THEN
            RAISE EXCEPTION 'Calendar booking source is blocked';
        END IF;
        result := 'blocked';
    ELSIF blocker IS NOT NULL THEN
        IF blocker NOT IN ('invalidEventInputs', 'eventProjectionBlocked', 'projectedBookingLimit')
            OR event_key IS NULL OR NOT EXISTS (
                SELECT FROM jsonb_array_elements(source->'events') AS event(value)
                WHERE value->>'eventId' = event_key AND (
                    blocker = 'invalidEventInputs' OR (
                        value->>'status' IN ('confirmed', 'tentative')
                        AND value->>'transparency' = 'opaque'
                    )
                )
            )
            OR proof IS DISTINCT FROM jsonb_build_object(
                'outcome', 'blocked', 'reason', blocker, 'blockedEvent', event_key
            )
        THEN
            RAISE EXCEPTION 'Invalid calendar booking blocker';
        END IF;
        result := 'blocked';
    ELSE
        partition := proof->'partition';
        FOREACH projection IN ARRAY ARRAY[partition->'current', partition->'candidate'] LOOP
            IF jsonb_typeof(projection->'intervals') IS DISTINCT FROM 'number'
                OR coalesce(projection->>'intervals', '') !~ '^[1-9][0-9]{0,4}$'
                OR coalesce(projection->>'digest', '') !~ '^[0-9a-f]{64}$'
                OR projection IS DISTINCT FROM jsonb_build_object(
                    'intervals', projection->'intervals', 'digest', projection->'digest'
                )
            THEN
                RAISE EXCEPTION 'Invalid calendar booking partition';
            END IF;
            IF (projection->>'intervals')::integer > 10001 THEN
                RAISE EXCEPTION 'Calendar booking partition exceeds its interval limit';
            END IF;
        END LOOP;
        result := CASE WHEN partition #>> '{current,digest}' = partition #>> '{candidate,digest}'
            THEN 'unchanged' ELSE 'changed' END;
        changed_events := proof->'changedBookingEvents';
        IF jsonb_typeof(changed_events) IS DISTINCT FROM 'array' THEN
            RAISE EXCEPTION 'Invalid changed calendar booking events';
        END IF;
        IF jsonb_array_length(changed_events) > 256 THEN
            RAISE EXCEPTION 'Invalid changed calendar booking events';
        END IF;
        FOR event_key IN SELECT value FROM jsonb_array_elements_text(changed_events) LOOP
            IF event_key IS NULL OR previous_event COLLATE "C" >= event_key COLLATE "C" OR NOT EXISTS (
                SELECT FROM jsonb_array_elements(source->'events') AS event(value)
                WHERE value->>'eventId' = event_key
                    AND value->>'status' IN ('confirmed', 'tentative')
                    AND value->>'transparency' = 'opaque'
            ) THEN
                RAISE EXCEPTION 'Invalid changed calendar booking event';
            END IF;
            previous_event := event_key;
        END LOOP;
        IF partition IS DISTINCT FROM jsonb_build_object(
            'current', partition->'current', 'candidate', partition->'candidate'
        ) OR (result = 'unchanged' AND partition->'current' IS DISTINCT FROM partition->'candidate')
            OR (result = 'changed' AND jsonb_array_length(changed_events) = 0)
            OR proof IS DISTINCT FROM jsonb_build_object(
                'outcome', result, 'partition', partition, 'changedBookingEvents', changed_events
            )
        THEN
            RAISE EXCEPTION 'Inconsistent calendar booking outcome';
        END IF;
    END IF;

    source_revision := (source->>'calendarRevision')::bigint;
    digest := decode(page->>'inputDigest', 'hex');
    INSERT INTO public.serverpod_calendar_timezone_calendar_booking_coverage
        (upgrade_id, scope_id, calendar_id, calendar_revision, input_digest, outcome, evidence)
    VALUES (requested_upgrade, requested_scope, requested_calendar, source_revision, digest, result, proof - 'outcome')
    ON CONFLICT (upgrade_id, scope_id, calendar_id) DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_calendar_booking_coverage AS stored
        WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
            AND stored.calendar_id = requested_calendar AND stored.calendar_revision = source_revision
            AND stored.input_digest = digest AND stored.outcome = result AND stored.evidence = proof - 'outcome'
    ) THEN
        RAISE EXCEPTION 'Calendar booking proof conflicts with its recorded result';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_calendar_booking_coverage(
    uuid, bigint, bigint, uuid, jsonb
) FROM PUBLIC;

COMMIT;

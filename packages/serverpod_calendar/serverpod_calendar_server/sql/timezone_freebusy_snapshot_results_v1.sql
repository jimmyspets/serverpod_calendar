-- Apply once as schema owner after timezone_freebusy_snapshot_inputs_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_freebusy_snapshot_evidence (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    delivery_id uuid NOT NULL,
    family text NOT NULL DEFAULT 'freeBusy' CHECK (family = 'freeBusy'),
    binding_digest bytea NOT NULL CHECK (octet_length(binding_digest) = 32),
    outcome text NOT NULL CHECK (outcome IN ('unchanged', 'changed', 'blocked')),
    evidence jsonb NOT NULL,
    PRIMARY KEY (upgrade_id, scope_id, delivery_id),
    FOREIGN KEY (upgrade_id, scope_id, family, delivery_id)
        REFERENCES public.serverpod_calendar_timezone_delivery_work (upgrade_id, scope_id, family, delivery_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_freebusy_snapshot_evidence FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_record_timezone_freebusy_snapshot(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid, report jsonb
) RETURNS integer
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $record$
DECLARE
    captured jsonb;
    delivery jsonb;
    paired jsonb;
    bookings jsonb;
    availability jsonb;
    facts jsonb;
    proof jsonb;
    blocker text;
    blocked_family text;
    member_key text;
    member_id text;
    sources jsonb;
    input_blocker text;
    partition jsonb;
    projection jsonb;
    result text;
    binding bytea;
    inserted integer;
BEGIN
    IF report IS NULL OR jsonb_typeof(report) IS DISTINCT FROM 'object' OR octet_length(report::text) > 8192 THEN
        RAISE EXCEPTION 'Invalid free/busy snapshot proof report';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    captured := public.serverpod_calendar_read_timezone_freebusy_snapshot_inputs(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    delivery := captured->'deliveryEvidence';
    paired := captured->'coverage';
    bookings := (paired #>> '{bookings,calendarInputJson}')::jsonb;
    availability := (paired #>> '{availability,calendarInputJson}')::jsonb;
    facts := (delivery - ARRAY['family', 'sourceRequirement', 'observedAttempts', 'matchingAttempts'])
        || jsonb_build_object(
            'calendarId', captured->'calendarId', 'calendarRevision', bookings->'calendarRevision',
            'payloadDigest', captured->'payloadDigest',
            'bookingInputDigest', paired #> '{bookings,inputDigest}',
            'availabilityInputDigest', paired #> '{availability,inputDigest}'
        );
    proof := report - ARRAY(SELECT jsonb_object_keys(facts));
    IF report IS DISTINCT FROM facts || proof THEN
        RAISE EXCEPTION 'Free/busy snapshot proof report does not match the current capture';
    END IF;

    blocker := proof->>'reason';
    blocked_family := proof->>'blockedFamily';
    IF blocker IS NOT NULL THEN
        IF blocked_family IS NULL THEN
            IF blocker NOT IN ('invalidStoredSnapshot', 'storedSnapshotMismatch', 'snapshotBounds', 'snapshotProjectionLimit')
                OR proof IS DISTINCT FROM jsonb_build_object('outcome', 'blocked', 'reason', blocker)
            THEN
                RAISE EXCEPTION 'Invalid free/busy snapshot blocker';
            END IF;
        ELSE
            CASE blocked_family
                WHEN 'bookings' THEN
                    member_key := 'blockedEvent';
                    member_id := 'eventId';
                    sources := bookings->'events';
                    input_blocker := bookings->>'inputBlocker';
                    IF input_blocker IS NULL
                        AND blocker NOT IN ('invalidEventInputs', 'eventProjectionBlocked', 'projectedBookingLimit')
                    THEN
                        RAISE EXCEPTION 'Invalid free/busy snapshot booking blocker';
                    END IF;
                WHEN 'availability' THEN
                    member_key := 'blockedRule';
                    member_id := 'ruleId';
                    sources := availability->'rules';
                    input_blocker := availability->>'inputBlocker';
                    IF input_blocker IS NULL AND blocker NOT IN (
                        'invalidRuleInputs', 'invalidRulePolicy', 'ruleProjectionBlocked', 'projectedOpeningLimit'
                    ) THEN
                        RAISE EXCEPTION 'Invalid free/busy snapshot availability blocker';
                    END IF;
                ELSE RAISE EXCEPTION 'Invalid free/busy snapshot blocker family';
            END CASE;
            IF input_blocker IS NOT NULL THEN
                IF proof IS DISTINCT FROM jsonb_build_object(
                    'outcome', 'blocked', 'reason', input_blocker, 'blockedFamily', blocked_family
                ) THEN
                    RAISE EXCEPTION 'Invalid free/busy snapshot input blocker';
                END IF;
            ELSIF NOT EXISTS (
                SELECT FROM jsonb_array_elements(sources) AS source(value)
                WHERE value->member_id = proof->member_key AND proof->>member_key IS NOT NULL
            ) OR proof IS DISTINCT FROM jsonb_build_object(
                'outcome', 'blocked', 'reason', blocker, 'blockedFamily', blocked_family, member_key, proof->member_key
            ) THEN
                RAISE EXCEPTION 'Invalid free/busy snapshot source blocker';
            END IF;
        END IF;
        result := 'blocked';
    ELSE
        IF bookings->>'inputBlocker' IS NOT NULL OR availability->>'inputBlocker' IS NOT NULL THEN
            RAISE EXCEPTION 'Free/busy snapshot proof inputs are blocked';
        END IF;
        partition := proof->'partition';
        FOREACH projection IN ARRAY ARRAY[partition->'current', partition->'candidate'] LOOP
            IF jsonb_typeof(projection->'intervals') IS DISTINCT FROM 'number'
                OR coalesce(projection->>'intervals', '') !~ '^(0|[1-9][0-9]{0,3})$'
                OR coalesce(projection->>'digest', '') !~ '^[0-9a-f]{64}$'
                OR projection IS DISTINCT FROM jsonb_build_object(
                    'intervals', projection->'intervals', 'digest', projection->'digest'
                )
            THEN
                RAISE EXCEPTION 'Invalid free/busy snapshot partition';
            END IF;
            IF (projection->>'intervals')::integer > 1000 THEN
                RAISE EXCEPTION 'Free/busy snapshot partition exceeds its interval limit';
            END IF;
        END LOOP;
        result := CASE WHEN partition #>> '{current,digest}' = partition #>> '{candidate,digest}'
            THEN 'unchanged' ELSE 'changed' END;
        IF partition IS DISTINCT FROM jsonb_build_object('current', partition->'current', 'candidate', partition->'candidate')
            OR (result = 'unchanged' AND partition->'current' IS DISTINCT FROM partition->'candidate')
            OR proof IS DISTINCT FROM jsonb_build_object('outcome', result, 'partition', partition)
        THEN
            RAISE EXCEPTION 'Inconsistent free/busy snapshot outcome';
        END IF;
    END IF;

    binding := sha256(convert_to(facts::text, 'UTF8'));
    INSERT INTO public.serverpod_calendar_timezone_freebusy_snapshot_evidence
        (upgrade_id, scope_id, delivery_id, binding_digest, outcome, evidence)
    VALUES (requested_upgrade, requested_scope, requested_delivery, binding, result, proof - 'outcome')
    ON CONFLICT (upgrade_id, scope_id, delivery_id) DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_freebusy_snapshot_evidence AS stored
        WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
            AND stored.delivery_id = requested_delivery AND stored.binding_digest = binding
            AND stored.outcome = result AND stored.evidence = proof - 'outcome'
    ) THEN
        RAISE EXCEPTION 'Free/busy snapshot proof conflicts with its recorded result';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_freebusy_snapshot(uuid, bigint, bigint, uuid, jsonb)
FROM PUBLIC;

COMMIT;

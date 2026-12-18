-- Apply once as schema owner after timezone_event_inventory_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_read_timezone_calendar_bookings(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_calendar uuid
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    activation public.serverpod_calendar_timezone_activation%ROWTYPE;
    preparation public.serverpod_calendar_timezone_scope_preparation%ROWTYPE;
    scope_key text;
    calendar_data record;
    event_data record;
    events jsonb := '[]'::jsonb;
    geometry jsonb;
    overrides jsonb;
    calendar_input jsonb;
    blocker text;
BEGIN
    SELECT * INTO activation
    FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR SHARE;
    IF NOT FOUND OR activation.mode <> 'maintenance' OR activation.preparation_aborting
        OR activation.generation IS DISTINCT FROM admitted_generation
        OR activation."pendingUpgradeId" IS DISTINCT FROM requested_upgrade
        OR requested_upgrade IS NULL
        OR activation."candidateCalculationProfile" IS DISTINCT FROM activation."activeCalculationProfile"
    THEN
        RAISE EXCEPTION 'Calendar booking proof requires the matching closed activation gate';
    END IF;
    SELECT * INTO preparation
    FROM public.serverpod_calendar_timezone_scope_preparation
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope;
    IF NOT FOUND OR NOT preparation.event_scan_complete THEN
        RAISE EXCEPTION 'Calendar booking proof requires a completed event inventory';
    END IF;
    SELECT "scopeKey" INTO scope_key
    FROM public.serverpod_calendar_scope
    WHERE id = requested_scope AND revision = preparation.captured_revision FOR SHARE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Calendar booking proof scope revision changed';
    END IF;
    SELECT identity.revision, data."availabilityZoneId" AS zone
    INTO calendar_data
    FROM public.serverpod_calendar_identity AS identity
    JOIN public.serverpod_calendar_data AS data ON data."calendarId" = identity.id
    WHERE identity.id = requested_calendar AND identity."scopeKey" = scope_key
        AND identity."deletedAt" IS NULL;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Calendar booking proof calendar cannot be read in this scope';
    END IF;

    FOR event_data IN
        SELECT event.id, event.revision, data.content::jsonb AS content,
            data."timingOverrides"::jsonb AS overrides,
            work.event_revision, work.required_proofs
        FROM public.serverpod_calendar_event AS event
        LEFT JOIN public.serverpod_calendar_event_data AS data
            ON data."eventId" = event.id AND data."calendarId" = event."calendarId"
        LEFT JOIN public.serverpod_calendar_timezone_event_work AS work
            ON work.upgrade_id = requested_upgrade AND work.scope_id = requested_scope
            AND work.event_id = event.id
        WHERE event."calendarId" = requested_calendar AND event."deletedAt" IS NULL
        ORDER BY event.id LIMIT 257
    LOOP
        IF jsonb_array_length(events) = 256 THEN
            blocker := 'sourceLimit';
            EXIT;
        END IF;
        IF jsonb_typeof(event_data.content) IS DISTINCT FROM 'object'
            OR (event_data.event_revision IS NOT NULL AND (
                event_data.event_revision <> event_data.revision
                OR 'missingEventData' = ANY(event_data.required_proofs)
            ))
        THEN
            blocker := 'unavailableEvent';
            EXIT;
        END IF;
        overrides := nullif(event_data.overrides, 'null'::jsonb);
        IF overrides IS NOT NULL AND (
            jsonb_typeof(overrides->'singles') IS DISTINCT FROM 'array'
            OR jsonb_typeof(overrides->'future') IS DISTINCT FROM 'array'
        ) THEN
            blocker := 'invalidEventInputs';
            EXIT;
        END IF;
        IF overrides IS NOT NULL AND jsonb_array_length(overrides->'singles')
            + jsonb_array_length(overrides->'future')
            + (CASE WHEN overrides->>'cancelledFrom' IS NULL THEN 0 ELSE 1 END) > 128
        THEN
            blocker := 'inputLimit';
            EXIT;
        END IF;
        geometry := jsonb_build_object(
            'eventId', event_data.id, 'eventRevision', event_data.revision,
            'status', coalesce(nullif(event_data.content->'status', 'null'::jsonb), '"confirmed"'::jsonb),
            'transparency', coalesce(nullif(event_data.content->'transparency', 'null'::jsonb), '"opaque"'::jsonb),
            'timing', event_data.content->'timing',
            'recurrence', event_data.content->'recurrence',
            'periods', event_data.content->'periods',
            'cancelledFrom', overrides->'cancelledFrom',
            'singles', (
                SELECT coalesce(jsonb_agg(jsonb_build_object(
                    'original', item->'originalStart', 'timing', item->'replacement',
                    'cancelled', coalesce(nullif(item->'cancelled', 'null'::jsonb), 'false'::jsonb)
                ) ORDER BY n), '[]'::jsonb)
                FROM jsonb_array_elements(coalesce(overrides->'singles', '[]'::jsonb))
                WITH ORDINALITY AS rows(item, n)
            ),
            'future', (
                SELECT coalesce(jsonb_agg(jsonb_build_object(
                    'original', item->'originalStart', 'timing', item->'replacement'
                ) ORDER BY n), '[]'::jsonb)
                FROM jsonb_array_elements(coalesce(overrides->'future', '[]'::jsonb))
                WITH ORDINALITY AS rows(item, n)
            )
        );
        events := events || jsonb_build_array(geometry);
        IF octet_length(events::text) > 65536 THEN
            blocker := 'inputLimit';
            EXIT;
        END IF;
    END LOOP;

    calendar_input := jsonb_build_object(
        'calendarId', requested_calendar, 'calendarRevision', calendar_data.revision,
        'availabilityZone', calendar_data.zone, 'inputBlocker', blocker,
        'events', CASE WHEN blocker IS NULL THEN events ELSE '[]'::jsonb END
    );
    RETURN jsonb_build_object(
        'upgradeId', requested_upgrade, 'generation', admitted_generation, 'scopeId', requested_scope,
        'scopeRevision', preparation.captured_revision, 'preparationRevision', activation.preparation_revision,
        'current', jsonb_build_object('iana', activation."activeIanaRelease",
                                    'sha256', activation."activeArtifactDigest"),
        'candidate', jsonb_build_object('iana', activation."candidateIanaRelease",
                                      'sha256', activation."candidateArtifactDigest"),
        'profile', activation."activeCalculationProfile",
        'calendarInputJson', calendar_input::text,
        'inputDigest', encode(sha256(convert_to(calendar_input::text, 'UTF8')), 'hex')
    );
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_calendar_bookings(uuid, bigint, bigint, uuid)
FROM PUBLIC;

COMMIT;

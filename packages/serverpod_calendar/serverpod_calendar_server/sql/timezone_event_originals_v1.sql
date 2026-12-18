-- Apply once as schema owner after timezone_event_inventory_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_read_timezone_event_originals(
    requested_upgrade uuid,
    admitted_generation bigint,
    requested_scope bigint,
    after_event uuid DEFAULT NULL,
    include_geometry boolean DEFAULT false,
    full_horizon boolean DEFAULT false
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    activation public.serverpod_calendar_timezone_activation%ROWTYPE;
    preparation public.serverpod_calendar_timezone_scope_preparation%ROWTYPE;
    scope_key text;
    work record;
    content jsonb;
    availability_zone text;
    overrides jsonb;
    future_content jsonb;
    proof_input jsonb;
    anchors jsonb;
    items jsonb := '[]'::jsonb;
    last_event uuid;
    next_after uuid;
BEGIN
    IF requested_upgrade IS NULL OR requested_scope IS NULL OR requested_scope <= 0
        OR include_geometry IS NULL OR full_horizon IS NULL
        OR (full_horizon AND NOT include_geometry)
    THEN
        RAISE EXCEPTION 'Invalid timezone recurring event proof page parameters';
    END IF;
    SELECT * INTO activation
    FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 FOR SHARE;
    IF NOT FOUND OR activation.mode <> 'maintenance' OR activation.preparation_aborting
        OR activation.generation IS DISTINCT FROM admitted_generation
        OR activation."pendingUpgradeId" IS DISTINCT FROM requested_upgrade
        OR activation."candidateCalculationProfile" IS DISTINCT FROM activation."activeCalculationProfile"
    THEN
        RAISE EXCEPTION 'Timezone recurring event proof requires the matching closed activation gate';
    END IF;
    SELECT * INTO preparation
    FROM public.serverpod_calendar_timezone_scope_preparation
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope;
    IF NOT FOUND OR NOT preparation.event_scan_complete THEN
        RAISE EXCEPTION 'Timezone recurring event proof requires a completed event inventory';
    END IF;
    SELECT "scopeKey" INTO scope_key
    FROM public.serverpod_calendar_scope
    WHERE id = requested_scope AND revision = preparation.captured_revision FOR SHARE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Timezone recurring event proof scope revision changed';
    END IF;
    IF after_event IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_event_work
        WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
            AND event_id = after_event
            AND 'recurrenceOrOverrides' = ANY(required_proofs)
            AND ('zonedGeometry' = ANY(required_proofs) OR (full_horizon
                AND NOT (required_proofs && ARRAY['invalidTiming', 'missingEventData']::text[])))
    ) THEN
        RAISE EXCEPTION 'Timezone recurring event proof cursor does not belong to this inventory';
    END IF;

    FOR work IN
        SELECT event_id, event_revision FROM public.serverpod_calendar_timezone_event_work
        WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
            AND 'recurrenceOrOverrides' = ANY(required_proofs)
            AND ('zonedGeometry' = ANY(required_proofs) OR (full_horizon
                AND NOT (required_proofs && ARRAY['invalidTiming', 'missingEventData']::text[])))
            AND (after_event IS NULL OR event_id > after_event)
        ORDER BY event_id LIMIT 2
    LOOP
        IF last_event IS NOT NULL THEN
            next_after := last_event;
            EXIT;
        END IF;
        SELECT data.content::jsonb, data."timingOverrides"::jsonb, data."futureContentRules"::jsonb,
            calendar_data."availabilityZoneId"
        INTO content, overrides, future_content, availability_zone
        FROM public.serverpod_calendar_event AS event
        JOIN public.serverpod_calendar_event_data AS data
            ON data."eventId" = event.id AND data."calendarId" = event."calendarId"
        JOIN public.serverpod_calendar_identity AS calendar ON calendar.id = event."calendarId"
        LEFT JOIN public.serverpod_calendar_data AS calendar_data ON calendar_data."calendarId" = calendar.id
        WHERE event.id = work.event_id AND event.revision = work.event_revision
            AND event."deletedAt" IS NULL AND calendar."deletedAt" IS NULL
            AND calendar."scopeKey" = scope_key
            AND (data.content::jsonb #>> '{timing,kind}' = 'zoned'
                OR (full_horizon AND data.content::jsonb #>> '{timing,kind}' IN ('utc', 'date')));
        IF NOT FOUND THEN
            RAISE EXCEPTION 'Timezone recurring event proof event or parent changed or could not be read';
        END IF;
        IF coalesce(jsonb_typeof(overrides->'singles'), 'array') <> 'array'
            OR coalesce(jsonb_typeof(overrides->'future'), 'array') <> 'array'
            OR coalesce(jsonb_typeof(future_content), 'array') NOT IN ('array', 'null')
            OR coalesce(jsonb_typeof(content->'periods'), 'array') NOT IN ('array', 'null')
        THEN
            RAISE EXCEPTION 'Invalid timezone recurring event proof dependencies';
        END IF;

        IF coalesce(jsonb_array_length(overrides->'singles'), 0)
                + coalesce(jsonb_array_length(overrides->'future'), 0)
                + coalesce(jsonb_array_length(nullif(future_content, 'null'::jsonb)), 0)
                + (CASE WHEN overrides->>'cancelledFrom' IS NULL THEN 0 ELSE 1 END) > 256
            OR coalesce(jsonb_array_length(nullif(content->'periods', 'null'::jsonb)), 0) > 256
        THEN
            RAISE EXCEPTION 'Timezone recurring event proof exceeds the identity limit';
        END IF;

        -- Keep only the original timing identities. Replacement values and
        -- occurrence content require separate geometry and source proofs.
        SELECT coalesce(jsonb_agg(anchor ORDER BY family, position), '[]'::jsonb)
        INTO anchors
        FROM (
            SELECT 1 AS family, position, item->'originalStart' AS anchor
            FROM jsonb_array_elements(coalesce(overrides->'singles', '[]'::jsonb))
                WITH ORDINALITY AS singles(item, position)
            UNION ALL
            SELECT 2, position, item->'originalStart'
            FROM jsonb_array_elements(coalesce(overrides->'future', '[]'::jsonb))
                WITH ORDINALITY AS future(item, position)
            UNION ALL
            SELECT 3, 1, overrides->'cancelledFrom' WHERE overrides->>'cancelledFrom' IS NOT NULL
            UNION ALL
            SELECT 4, position, item->'originalStart'
            FROM jsonb_array_elements(coalesce(nullif(future_content, 'null'::jsonb), '[]'::jsonb))
                WITH ORDINALITY AS content_rules(item, position)
        ) AS dependencies;

        proof_input := jsonb_build_object(
            'master', (content->'timing') - 'end' - 'duration',
            'recurrence', content->'recurrence',
            'periodStarts', (
                SELECT coalesce(jsonb_agg(item - 'end' - 'duration' ORDER BY position), '[]'::jsonb)
                FROM jsonb_array_elements(coalesce(nullif(content->'periods', 'null'::jsonb), '[]'::jsonb))
                    WITH ORDINALITY AS periods(item, position)
            ),
            'originals', anchors
        );
        IF include_geometry THEN
            proof_input := proof_input || jsonb_build_object(
                'masterTiming', content->'timing',
                'singleTimings', (
                    SELECT coalesce(jsonb_agg(jsonb_build_object(
                        'original', item->'originalStart', 'timing', item->'replacement'
                    ) ORDER BY position), '[]'::jsonb)
                    FROM jsonb_array_elements(coalesce(overrides->'singles', '[]'::jsonb))
                        WITH ORDINALITY AS singles(item, position)
                    WHERE item->>'replacement' IS NOT NULL
                ),
                'futureTimings', (
                    SELECT coalesce(jsonb_agg(jsonb_build_object(
                        'original', item->'originalStart', 'timing', item->'replacement'
                    ) ORDER BY position), '[]'::jsonb)
                    FROM jsonb_array_elements(coalesce(overrides->'future', '[]'::jsonb))
                        WITH ORDINALITY AS future(item, position)
                ),
                'periodTimings', coalesce(nullif(content->'periods', 'null'::jsonb), '[]'::jsonb)
            );
        END IF;
        IF full_horizon AND content #>> '{timing,kind}' = 'date' THEN
            IF availability_zone IS NULL OR octet_length(availability_zone) > 255 THEN
                RAISE EXCEPTION 'Recurring DATE event proof requires a stored availability zone';
            END IF;
            proof_input := proof_input || jsonb_build_object('availabilityZone', availability_zone);
        END IF;
        IF octet_length(proof_input::text) > 98304 THEN
            RAISE EXCEPTION 'Timezone recurring event proof exceeds the bounded input size';
        END IF;
        items := jsonb_build_array(jsonb_build_object(
            'eventId', work.event_id, 'eventRevision', work.event_revision,
            'recurrenceJson', proof_input::text,
            'inputDigest', encode(sha256(convert_to(proof_input::text, 'UTF8')), 'hex')
        ));
        last_event := work.event_id;
    END LOOP;

    RETURN jsonb_build_object(
        'upgradeId', requested_upgrade, 'generation', admitted_generation,
        'scopeId', requested_scope, 'scopeRevision', preparation.captured_revision,
        'preparationRevision', activation.preparation_revision,
        'current', jsonb_build_object('iana', activation."activeIanaRelease",
                                    'sha256', activation."activeArtifactDigest"),
        'candidate', jsonb_build_object('iana', activation."candidateIanaRelease",
                                      'sha256', activation."candidateArtifactDigest"),
        'profile', activation."activeCalculationProfile",
        'items', items, 'afterEvent', after_event, 'nextAfter', next_after
    ) || CASE WHEN full_horizon THEN jsonb_build_object('proofKind', 'recurringEventHorizon')
        WHEN include_geometry THEN jsonb_build_object('proofKind', 'effectiveEventSpans')
        ELSE '{}'::jsonb END;
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_event_originals(
    uuid, bigint, bigint, uuid, boolean, boolean
) FROM PUBLIC;

COMMIT;

-- Apply once as schema owner after timezone_event_inventory_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_read_timezone_geometry_inputs(
    requested_upgrade uuid,
    admitted_generation bigint,
    requested_scope bigint,
    timing_kind text,
    after_event uuid DEFAULT NULL,
    page_size integer DEFAULT 64
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    activation public.serverpod_calendar_timezone_activation%ROWTYPE;
    preparation public.serverpod_calendar_timezone_scope_preparation%ROWTYPE;
    scope_key text;
    work record;
    timing jsonb;
    zone text;
    items jsonb := '[]'::jsonb;
    last_event uuid;
    next_after uuid;
    proof_flag text;
BEGIN
    IF requested_upgrade IS NULL OR requested_scope IS NULL OR requested_scope <= 0
        OR timing_kind IS NULL OR timing_kind NOT IN ('date', 'zoned')
        OR page_size IS NULL OR page_size NOT BETWEEN 1 AND 64
    THEN
        RAISE EXCEPTION 'Invalid timezone DATE proof page parameters';
    END IF;
    proof_flag := CASE timing_kind WHEN 'date' THEN 'dateGeometry' ELSE 'zonedGeometry' END;
    SELECT * INTO activation
    FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 FOR SHARE;
    IF NOT FOUND OR activation.mode <> 'maintenance' OR activation.preparation_aborting
        OR activation.generation IS DISTINCT FROM admitted_generation
        OR activation."pendingUpgradeId" IS DISTINCT FROM requested_upgrade
        OR activation."candidateCalculationProfile" IS DISTINCT FROM activation."activeCalculationProfile"
    THEN
        RAISE EXCEPTION 'Timezone DATE proof requires the matching closed activation gate';
    END IF;
    SELECT * INTO preparation
    FROM public.serverpod_calendar_timezone_scope_preparation
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope;
    IF NOT FOUND OR NOT preparation.event_scan_complete THEN
        RAISE EXCEPTION 'Timezone DATE proof requires a completed event inventory';
    END IF;
    SELECT "scopeKey" INTO scope_key
    FROM public.serverpod_calendar_scope
    WHERE id = requested_scope AND revision = preparation.captured_revision FOR SHARE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Timezone DATE proof scope revision changed';
    END IF;
    IF after_event IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_event_work
        WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
            AND event_id = after_event AND proof_flag = ANY(required_proofs)
            AND NOT ('recurrenceOrOverrides' = ANY(required_proofs))
    ) THEN
        RAISE EXCEPTION 'Timezone DATE proof cursor does not belong to this inventory';
    END IF;

    FOR work IN
        SELECT event_id, event_revision FROM public.serverpod_calendar_timezone_event_work
        WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
            AND proof_flag = ANY(required_proofs)
            AND NOT ('recurrenceOrOverrides' = ANY(required_proofs))
            AND (after_event IS NULL OR event_id > after_event)
        ORDER BY event_id LIMIT page_size + 1
    LOOP
        IF jsonb_array_length(items) = page_size THEN
            next_after := last_event;
            EXIT;
        END IF;
        SELECT data.content::jsonb->'timing',
            CASE timing_kind
                WHEN 'date' THEN calendar_data."availabilityZoneId"
                ELSE data.content::jsonb #>> '{timing,zoneId}'
            END
        INTO timing, zone
        FROM public.serverpod_calendar_event AS event
        JOIN public.serverpod_calendar_event_data AS data
            ON data."eventId" = event.id AND data."calendarId" = event."calendarId"
        JOIN public.serverpod_calendar_identity AS calendar ON calendar.id = event."calendarId"
        JOIN public.serverpod_calendar_data AS calendar_data ON calendar_data."calendarId" = calendar.id
        WHERE event.id = work.event_id AND event.revision = work.event_revision
            AND event."deletedAt" IS NULL AND calendar."deletedAt" IS NULL
            AND calendar."scopeKey" = scope_key
            AND data.content::jsonb #>> '{timing,kind}' = timing_kind
            AND coalesce(data.content::jsonb->'recurrence', 'null'::jsonb) = 'null'::jsonb
            AND coalesce(data.content::jsonb->'periods', 'null'::jsonb) IN ('null'::jsonb, '[]'::jsonb)
            AND data."timingOverrides" IS NULL
            AND coalesce(data."futureContentRules"::jsonb, '[]'::jsonb) = '[]'::jsonb;
        IF NOT FOUND OR octet_length(timing::text) > 1024 OR octet_length(zone) > 255 THEN
            RAISE EXCEPTION 'Timezone DATE proof event or parent changed or could not be read';
        END IF;
        items := items || jsonb_build_array(jsonb_build_object(
            'eventId', work.event_id, 'eventRevision', work.event_revision,
            'zone', zone, 'timing', timing,
            'inputDigest', encode(sha256(convert_to(
                jsonb_build_object('zone', zone, 'timing', timing)::text, 'UTF8'
            )), 'hex')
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
        'timingKind', timing_kind,
        'items', items, 'afterEvent', after_event, 'pageSize', page_size, 'nextAfter', next_after
    );
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_geometry_inputs(
    uuid, bigint, bigint, text, uuid, integer
) FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_read_timezone_date_inputs(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    after_event uuid DEFAULT NULL, page_size integer DEFAULT 64
) RETURNS jsonb
LANGUAGE sql
SET search_path = pg_catalog
AS $date$
    SELECT public.serverpod_calendar_read_timezone_geometry_inputs(
        requested_upgrade, admitted_generation, requested_scope, 'date', after_event, page_size
    );
$date$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_date_inputs(
    uuid, bigint, bigint, uuid, integer
) FROM PUBLIC;

COMMIT;

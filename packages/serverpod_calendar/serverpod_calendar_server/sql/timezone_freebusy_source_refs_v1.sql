-- Apply once as schema owner after timezone_freebusy_snapshot_inputs_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_read_timezone_freebusy_source_refs(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    snapshot jsonb;
    paired jsonb;
    bookings jsonb;
    availability jsonb;
    delivery public.serverpod_calendar_fb_delivery%ROWTYPE;
    expected record;
    reference public.serverpod_calendar_fb_source_ref%ROWTYPE;
    reference_count integer;
    rows jsonb := '[]'::jsonb;
    selected_source jsonb;
    blocker text;
    capture jsonb;
BEGIN
    snapshot := public.serverpod_calendar_read_timezone_freebusy_snapshot_inputs(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    paired := snapshot->'coverage';
    bookings := (paired #>> '{bookings,calendarInputJson}')::jsonb;
    availability := (paired #>> '{availability,calendarInputJson}')::jsonb;
    SELECT * INTO delivery FROM public.serverpod_calendar_fb_delivery WHERE id = requested_delivery;

    SELECT count(*) INTO reference_count FROM (
        SELECT id FROM public.serverpod_calendar_fb_source_ref
        WHERE "commandId" = delivery."commandId" LIMIT 321
    ) AS bounded;
    IF bookings->>'inputBlocker' IS NOT NULL OR availability->>'inputBlocker' IS NOT NULL THEN
        blocker := 'calendarInputsBlocked';
    ELSIF reference_count > 320 THEN
        blocker := 'referenceLimit';
    ELSIF reference_count <> jsonb_array_length(bookings->'events') + jsonb_array_length(availability->'rules') THEN
        blocker := 'sourceSetChanged';
    END IF;

    IF blocker IS NULL THEN
        FOR expected IN
            SELECT 'event'::text AS family, (item->>'eventId')::uuid AS id,
                (item->>'eventRevision')::bigint AS revision
            FROM jsonb_array_elements(bookings->'events') AS row(item)
            UNION ALL
            SELECT 'availability', (item->>'ruleId')::uuid, (item->>'ruleRevision')::bigint
            FROM jsonb_array_elements(availability->'rules') AS row(item)
            ORDER BY family, id
        LOOP
            SELECT * INTO reference FROM public.serverpod_calendar_fb_source_ref
            WHERE "commandId" = delivery."commandId" AND "sourceKey" = expected.family || ':' || expected.id::text;
            IF NOT FOUND OR reference."scopeKey" IS DISTINCT FROM delivery."scopeKey"
                OR reference."ownerKey" IS DISTINCT FROM delivery."ownerKey"
                OR reference.revision IS DISTINCT FROM expected.revision
                OR ((expected.family = 'event') AND (
                    reference."eventId" IS DISTINCT FROM expected.id OR reference."availabilityId" IS NOT NULL
                ))
                OR ((expected.family = 'availability') AND (
                    reference."availabilityId" IS DISTINCT FROM expected.id OR reference."eventId" IS NOT NULL
                ))
            THEN
                blocker := 'sourceSetChanged';
                EXIT;
            END IF;
            IF coalesce(reference."contentDigest", '') !~ '^[0-9a-f]{64}$' THEN
                blocker := 'invalidSourceReference';
                EXIT;
            END IF;

            CASE expected.family
                WHEN 'event' THEN
                    SELECT jsonb_build_object('content', content, 'timingOverrides', "timingOverrides")
                    INTO selected_source FROM public.serverpod_calendar_event_data
                    WHERE "eventId" = expected.id AND "calendarId" = (bookings->>'calendarId')::uuid;
                ELSE
                    SELECT jsonb_build_object('content', content, 'timingOverrides', "timingOverrides")
                    INTO selected_source FROM public.serverpod_calendar_availability_data
                    WHERE "availabilityId" = expected.id AND "calendarId" = (bookings->>'calendarId')::uuid;
            END CASE;
            IF selected_source IS NULL THEN
                blocker := 'sourceSetChanged';
                EXIT;
            END IF;
            rows := rows || jsonb_build_array(selected_source || jsonb_build_object(
                'family', expected.family, 'id', expected.id, 'revision', expected.revision,
                'contentDigest', reference."contentDigest"
            ));
            IF octet_length(rows::text) > 2097152 THEN
                blocker := 'referenceInputLimit';
                EXIT;
            END IF;
        END LOOP;
    END IF;

    capture := jsonb_build_object(
        'deliveryEvidence', snapshot->'deliveryEvidence',
        'calendarId', bookings->'calendarId', 'calendarRevision', bookings->'calendarRevision',
        'payloadDigest', snapshot->'payloadDigest',
        'bookingInputDigest', paired #> '{bookings,inputDigest}',
        'availabilityInputDigest', paired #> '{availability,inputDigest}',
        'inputBlocker', blocker,
        'sources', CASE WHEN blocker IS NULL THEN rows ELSE '[]'::jsonb END
    );
    RETURN jsonb_build_object(
        'sourceInputJson', capture::text,
        'sourceInputDigest', encode(sha256(convert_to(capture::text, 'UTF8')), 'hex')
    );
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_freebusy_source_refs(uuid, bigint, bigint, uuid)
FROM PUBLIC;

COMMIT;

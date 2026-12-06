-- Apply once as schema owner after timezone_scope_preparation_v1.sql.
BEGIN;

ALTER TABLE public.serverpod_calendar_timezone_scope_preparation
    ADD COLUMN calendar_cursor uuid,
    ADD COLUMN calendar_report_digest bytea CHECK (octet_length(calendar_report_digest) = 32),
    ADD COLUMN calendar_scanned bigint NOT NULL DEFAULT 0 CHECK (calendar_scanned BETWEEN 0 AND 65536),
    ADD COLUMN event_scanned bigint NOT NULL DEFAULT 0 CHECK (event_scanned BETWEEN 0 AND 65536),
    ADD COLUMN source_scanned bigint NOT NULL DEFAULT 0 CHECK (source_scanned BETWEEN 0 AND 65536),
    ADD COLUMN calendar_scan_complete boolean NOT NULL DEFAULT false;

CREATE TABLE public.serverpod_calendar_timezone_calendar_findings (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    calendar_id uuid NOT NULL,
    calendar_revision bigint NOT NULL CHECK (calendar_revision BETWEEN 1 AND 9007199254740991),
    reason text NOT NULL CHECK (reason IN (
        'currentMissing', 'currentUnknown', 'candidateMissing', 'candidateUnknown',
        'offsetChanged', 'daylightChanged', 'zoneProofMissing', 'missingCalendarData'
    )),
    PRIMARY KEY (upgrade_id, scope_id, calendar_id, reason),
    FOREIGN KEY (upgrade_id, scope_id)
        REFERENCES public.serverpod_calendar_timezone_scope_preparation (upgrade_id, scope_id)
);

REVOKE ALL ON public.serverpod_calendar_timezone_calendar_findings FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_scan_timezone_calendars(
    requested_upgrade uuid,
    admitted_generation bigint,
    requested_scope bigint,
    report jsonb,
    page_size integer DEFAULT 64
) RETURNS TABLE (scanned bigint, findings bigint, blocked bigint, scan_complete boolean)
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $scan$
DECLARE
    activation public.serverpod_calendar_timezone_activation%ROWTYPE;
    preparation public.serverpod_calendar_timezone_scope_preparation%ROWTYPE;
    scope_key text;
    report_digest bytea;
    impact jsonb;
    source record;
    reasons jsonb;
    scope_scanned bigint;
    total_scanned bigint;
BEGIN
    IF requested_upgrade IS NULL OR requested_scope IS NULL OR requested_scope <= 0
        OR page_size IS NULL OR page_size NOT BETWEEN 1 AND 64
        OR report IS NULL OR octet_length(report::text) > 262144
    THEN
        RAISE EXCEPTION 'Invalid timezone calendar scan parameters';
    END IF;
    SELECT * INTO activation
    FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 FOR UPDATE;
    IF NOT FOUND OR activation.mode <> 'maintenance'
        OR activation.preparation_aborting
        OR activation.generation IS DISTINCT FROM admitted_generation
        OR activation."pendingUpgradeId" IS DISTINCT FROM requested_upgrade
    THEN
        RAISE EXCEPTION 'Timezone calendar scan requires the matching closed activation gate';
    END IF;
    IF report->'current' IS DISTINCT FROM jsonb_build_object(
            'iana', activation."activeIanaRelease", 'sha256', activation."activeArtifactDigest")
        OR report->'candidate' IS DISTINCT FROM jsonb_build_object(
            'iana', activation."candidateIanaRelease", 'sha256', activation."candidateArtifactDigest")
        OR report->'profile' IS DISTINCT FROM to_jsonb(activation."activeCalculationProfile")
        OR activation."candidateCalculationProfile" <> activation."activeCalculationProfile"
        OR report->'utcPadding' IS DISTINCT FROM '["1969-12-30T00:00:00Z","2100-01-03T00:00:00Z"]'::jsonb
        OR jsonb_typeof(report->'availabilityZoneImpact') IS DISTINCT FROM 'object'
    THEN
        RAISE EXCEPTION 'The timezone calendar scan report does not match the candidate';
    END IF;

    impact := report->'availabilityZoneImpact';
    IF (SELECT count(*) FROM (SELECT key FROM jsonb_object_keys(impact) AS key LIMIT 1025) AS keys) > 1024 THEN
        RAISE EXCEPTION 'The timezone calendar scan report exceeded the key limit';
    END IF;
    report_digest := sha256(convert_to(report::text, 'UTF8'));

    IF (SELECT count(*) FROM (SELECT id FROM public.serverpod_calendar_scope LIMIT 257) AS scopes) > 256
        OR EXISTS (
            SELECT 1
            FROM public.serverpod_calendar_scope AS scope
            FULL JOIN (
                SELECT scope_id, captured_revision
                FROM public.serverpod_calendar_timezone_scope_preparation
                WHERE upgrade_id = requested_upgrade
            ) AS saved ON saved.scope_id = scope.id
            WHERE scope.id IS NULL OR saved.scope_id IS NULL
                OR scope.revision IS DISTINCT FROM saved.captured_revision
        )
    THEN
        RAISE EXCEPTION 'Timezone calendar scan requires an intact captured scope inventory';
    END IF;

    SELECT * INTO preparation
    FROM public.serverpod_calendar_timezone_scope_preparation
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Timezone calendar scan scope was not captured';
    END IF;
    IF preparation.calendar_report_digest IS NOT NULL
        AND preparation.calendar_report_digest <> report_digest
    THEN
        RAISE EXCEPTION 'Timezone calendar scan report changed after the checkpoint';
    END IF;

    SELECT "scopeKey" INTO scope_key
    FROM public.serverpod_calendar_scope
    WHERE id = requested_scope AND revision = preparation.captured_revision FOR SHARE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Timezone calendar scan scope revision changed';
    END IF;

    IF NOT preparation.calendar_scan_complete THEN
        scope_scanned := preparation.calendar_scanned;
        SELECT coalesce(sum(calendar_scanned + event_scanned + source_scanned), 0) INTO total_scanned
        FROM public.serverpod_calendar_timezone_scope_preparation
        WHERE upgrade_id = requested_upgrade;

        FOR source IN
            SELECT identity.id, identity.revision, data."availabilityZoneId" AS zone_key
            FROM public.serverpod_calendar_identity AS identity
            LEFT JOIN public.serverpod_calendar_data AS data ON data."calendarId" = identity.id
            WHERE identity."scopeKey" = scope_key AND identity."deletedAt" IS NULL
                AND (preparation.calendar_cursor IS NULL OR identity.id > preparation.calendar_cursor)
            ORDER BY identity.id LIMIT page_size
        LOOP
            IF total_scanned >= 65536 THEN
                RAISE EXCEPTION 'Timezone calendar scan exceeded the shared row limit';
            END IF;
            scope_scanned := scope_scanned + 1;
            total_scanned := total_scanned + 1;
            preparation.calendar_cursor := source.id;
            reasons := CASE
                WHEN source.zone_key IS NULL THEN '["missingCalendarData"]'::jsonb
                ELSE coalesce(impact->source.zone_key, '["zoneProofMissing"]'::jsonb)
            END;
            IF jsonb_typeof(reasons) IS DISTINCT FROM 'array' THEN
                RAISE EXCEPTION 'Invalid timezone calendar scan findings';
            END IF;
            IF jsonb_array_length(reasons) NOT BETWEEN 1 AND 2
                OR (reasons ? 'unchanged' AND jsonb_array_length(reasons) <> 1)
                OR (source.zone_key IS NOT NULL AND impact ? source.zone_key AND EXISTS (
                    SELECT 1 FROM jsonb_array_elements(reasons) AS value
                    WHERE jsonb_typeof(value) IS DISTINCT FROM 'string'
                        OR value #>> '{}' NOT IN (
                            'unchanged', 'currentMissing', 'currentUnknown',
                            'candidateMissing', 'candidateUnknown',
                            'offsetChanged', 'daylightChanged'
                        )
                ))
            THEN
                RAISE EXCEPTION 'Invalid timezone calendar scan findings';
            END IF;
            INSERT INTO public.serverpod_calendar_timezone_calendar_findings
                (upgrade_id, scope_id, calendar_id, calendar_revision, reason)
            SELECT requested_upgrade, requested_scope, source.id, source.revision, reason
            FROM jsonb_array_elements_text(reasons) AS reason
            WHERE reason <> 'unchanged';
        END LOOP;

        UPDATE public.serverpod_calendar_timezone_scope_preparation
        SET calendar_cursor = preparation.calendar_cursor,
            calendar_report_digest = report_digest,
            calendar_scanned = scope_scanned,
            calendar_scan_complete = NOT EXISTS (
                SELECT 1 FROM public.serverpod_calendar_identity
                WHERE "scopeKey" = scope_key AND "deletedAt" IS NULL
                    AND (preparation.calendar_cursor IS NULL OR id > preparation.calendar_cursor)
            )
        WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
        RETURNING * INTO preparation;
    END IF;

    RETURN QUERY SELECT preparation.calendar_scanned, count(*),
        count(*) FILTER (WHERE reason NOT IN ('offsetChanged', 'daylightChanged')),
        preparation.calendar_scan_complete
    FROM public.serverpod_calendar_timezone_calendar_findings
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope;
END;
$scan$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_scan_timezone_calendars(
    uuid, bigint, bigint, jsonb, integer
) FROM PUBLIC;

COMMIT;

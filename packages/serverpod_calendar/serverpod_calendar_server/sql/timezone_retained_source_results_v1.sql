-- Apply once as schema owner after timezone_retained_source_inputs_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_retained_source_evidence (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    family text NOT NULL CHECK (family IN ('event', 'task', 'availability')),
    source_id uuid NOT NULL,
    source_revision bigint NOT NULL CHECK (source_revision BETWEEN 1 AND 9007199254740991),
    input_digest bytea NOT NULL CHECK (octet_length(input_digest) = 32),
    baseline_profile text,
    baseline_digest bytea CHECK (octet_length(baseline_digest) = 32),
    outcome text NOT NULL CHECK (outcome IN ('equivalent', 'blocked')),
    reason text CHECK (reason IN (
        'baselineMissing', 'baselineProfileMismatch', 'baselineLimit', 'invalidRetainedSource',
        'unsupportedCurrentSource', 'currentSourceChanged', 'sourceZoneMissing',
        'sourceZoneUnknown', 'sourceZoneChanged'
    )),
    CHECK ((baseline_profile IS NULL) = (baseline_digest IS NULL)),
    CHECK (baseline_profile IS NULL OR octet_length(baseline_profile) <= 128),
    CHECK ((outcome = 'equivalent' AND reason IS NULL AND baseline_digest IS NOT NULL)
        OR (outcome = 'blocked' AND reason IS NOT NULL)),
    PRIMARY KEY (upgrade_id, scope_id, family, source_id),
    FOREIGN KEY (upgrade_id, scope_id)
        REFERENCES public.serverpod_calendar_timezone_scope_preparation (upgrade_id, scope_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_retained_source_evidence FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_record_timezone_retained_source(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_family text, requested_source uuid, report jsonb
) RETURNS integer
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $record$
DECLARE
    page jsonb;
    snapshot jsonb;
    captured_row jsonb;
    baseline jsonb;
    facts jsonb;
    proof jsonb;
    result text;
    blocker text;
    expected_profile text;
    reported_profile text;
    reported_hash text;
    baseline_hash bytea;
    input_hash bytea;
    revision bigint;
    inserted integer;
BEGIN
    IF report IS NULL OR jsonb_typeof(report) IS DISTINCT FROM 'object'
        OR octet_length(report::text) > 4096
    THEN
        RAISE EXCEPTION 'Invalid retained source proof report';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    page := public.serverpod_calendar_read_timezone_retained_source(
        requested_upgrade, admitted_generation, requested_scope, requested_family, requested_source
    );
    snapshot := (page->>'snapshotJson')::jsonb;
    captured_row := snapshot->'row';
    baseline := captured_row->'importBaseline';
    facts := (page - 'snapshotJson') || jsonb_build_object(
        'family', requested_family, 'sourceId', requested_source, 'sourceRevision', snapshot->'sourceRevision'
    );
    proof := report - ARRAY(SELECT jsonb_object_keys(facts));
    IF report IS DISTINCT FROM facts || proof THEN
        RAISE EXCEPTION 'Retained source proof report does not match the current capture';
    END IF;

    result := proof->>'outcome';
    blocker := proof->>'reason';
    reported_profile := proof->>'baselineProfile';
    reported_hash := proof->>'baselineDigest';
    expected_profile := (CASE requested_family
        WHEN 'event' THEN 'event-source-v2'
        WHEN 'task' THEN 'task-source-v3'
        ELSE 'availability-source-v1' END)
        || '/iana-' || (page #>> '{currentArtifact,iana}')
        || '/timezone-0.11.2/bounded-1970-2100/profile-' || (page->>'profile');
    IF proof ? 'baselineProfile' OR proof ? 'baselineDigest' THEN
        IF reported_profile IS DISTINCT FROM expected_profile
            OR reported_profile IS DISTINCT FROM baseline->>'profile'
            OR coalesce(reported_hash, '') !~ '^[0-9a-f]{64}$'
            OR jsonb_typeof(baseline->'canonicalValue') IS DISTINCT FROM 'string'
            OR octet_length(baseline->>'canonicalValue') > 2097152
        THEN
            RAISE EXCEPTION 'Retained source baseline evidence does not match the current capture';
        END IF;
        baseline_hash := sha256(convert_to(baseline->>'canonicalValue', 'UTF8'));
        IF reported_hash IS DISTINCT FROM encode(baseline_hash, 'hex') THEN
            RAISE EXCEPTION 'Retained source baseline digest does not match the current capture';
        END IF;
    END IF;

    IF result = 'equivalent' THEN
        IF blocker IS NOT NULL OR baseline_hash IS NULL OR (CASE requested_family
            WHEN 'event' THEN
                jsonb_typeof(captured_row->'protocolState') IS DISTINCT FROM 'object'
                OR coalesce(captured_row->'futureContentRules', 'null'::jsonb) NOT IN ('null'::jsonb, '[]'::jsonb)
            WHEN 'task' THEN
                snapshot->'hasOccurrenceOrHistory' IS DISTINCT FROM 'false'::jsonb
                OR jsonb_typeof(captured_row->'sourceState') IS DISTINCT FROM 'object'
                OR captured_row #> '{sourceState,nativeMetadataOnly}' = 'true'::jsonb
                OR captured_row #> '{sourceState,occurrences}' IS DISTINCT FROM '[]'::jsonb
                OR captured_row->>'cancelledFrom' IS NOT NULL
                OR captured_row->'hasRecordedProgress' = 'true'::jsonb
            ELSE jsonb_typeof(captured_row->'protocolState') IS DISTINCT FROM 'object'
        END) THEN
            RAISE EXCEPTION 'Retained source equivalence requires supported current source evidence';
        END IF;
    ELSIF result = 'blocked' THEN
        IF blocker IS NULL OR blocker NOT IN (
            'baselineMissing', 'baselineProfileMismatch', 'baselineLimit', 'invalidRetainedSource',
            'unsupportedCurrentSource', 'currentSourceChanged', 'sourceZoneMissing',
            'sourceZoneUnknown', 'sourceZoneChanged'
        ) OR (blocker IN (
            'unsupportedCurrentSource', 'currentSourceChanged', 'sourceZoneMissing', 'sourceZoneChanged'
        ) AND baseline_hash IS NULL)
            OR (blocker IN (
                'baselineMissing', 'baselineProfileMismatch', 'baselineLimit', 'invalidRetainedSource'
            ) AND baseline_hash IS NOT NULL)
        THEN
            RAISE EXCEPTION 'Invalid retained source blocker';
        END IF;
    ELSE
        RAISE EXCEPTION 'Invalid retained source outcome';
    END IF;
    IF proof IS DISTINCT FROM jsonb_strip_nulls(jsonb_build_object(
        'outcome', result, 'reason', blocker, 'baselineProfile', reported_profile, 'baselineDigest', reported_hash
    )) THEN
        RAISE EXCEPTION 'Unexpected fields in retained source evidence';
    END IF;

    input_hash := decode(page->>'inputDigest', 'hex');
    revision := (snapshot->>'sourceRevision')::bigint;
    INSERT INTO public.serverpod_calendar_timezone_retained_source_evidence
        (upgrade_id, scope_id, family, source_id, source_revision, input_digest, baseline_profile,
         baseline_digest, outcome, reason)
    VALUES (requested_upgrade, requested_scope, requested_family, requested_source, revision, input_hash,
        reported_profile, baseline_hash, result, blocker)
    ON CONFLICT (upgrade_id, scope_id, family, source_id) DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_retained_source_evidence AS stored
        WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
            AND stored.family = requested_family AND stored.source_id = requested_source
            AND stored.source_revision = revision AND stored.input_digest = input_hash
            AND stored.baseline_profile IS NOT DISTINCT FROM reported_profile
            AND stored.baseline_digest IS NOT DISTINCT FROM baseline_hash
            AND stored.outcome = result AND stored.reason IS NOT DISTINCT FROM blocker
    ) THEN
        RAISE EXCEPTION 'Retained source proof conflicts with its recorded result';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_retained_source(uuid, bigint, bigint, text, uuid, jsonb)
FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_timezone_retained_source_status(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint
) RETURNS TABLE (family text, required_count bigint, equivalent_count bigint, blocked_count bigint, pending_count bigint)
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $status$
DECLARE
    activation public.serverpod_calendar_timezone_activation%ROWTYPE;
    prep public.serverpod_calendar_timezone_scope_preparation%ROWTYPE;
BEGIN
    SELECT * INTO activation
    FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR SHARE;
    IF NOT FOUND OR activation.mode <> 'maintenance' OR activation.preparation_aborting
        OR activation.generation IS DISTINCT FROM admitted_generation
        OR requested_upgrade IS NULL
        OR activation."pendingUpgradeId" IS DISTINCT FROM requested_upgrade
        OR activation."candidateCalculationProfile" IS DISTINCT FROM activation."activeCalculationProfile"
    THEN
        RAISE EXCEPTION 'Retained source status requires the matching closed activation gate';
    END IF;
    SELECT * INTO prep FROM public.serverpod_calendar_timezone_scope_preparation
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope;
    IF NOT FOUND OR NOT prep.event_scan_complete OR (
        SELECT count(*) FROM public.serverpod_calendar_timezone_source_checkpoint AS checkpoint
        WHERE checkpoint.upgrade_id = requested_upgrade AND checkpoint.scope_id = requested_scope
            AND checkpoint.family IN ('task', 'availability') AND checkpoint.inventory_complete
    ) <> 2 THEN
        RAISE EXCEPTION 'Retained source status requires completed source inventories';
    END IF;
    PERFORM id FROM public.serverpod_calendar_scope
    WHERE id = requested_scope AND revision = prep.captured_revision FOR SHARE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Retained source status scope revision changed';
    END IF;

    RETURN QUERY
        WITH required AS (
            SELECT 'event'::text AS source_family, event_id AS source_id, event_revision AS source_revision
            FROM public.serverpod_calendar_timezone_event_work
            WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
                AND 'retainedSource' = ANY(required_proofs)
            UNION ALL
            SELECT work.family, work.source_id, work.source_revision
            FROM public.serverpod_calendar_timezone_source_work AS work
            WHERE work.upgrade_id = requested_upgrade AND work.scope_id = requested_scope
                AND 'retainedSource' = ANY(work.required_proofs)
        ), families(source_family) AS (VALUES ('availability'::text), ('event'), ('task'))
        SELECT families.source_family, count(required.source_id),
            count(*) FILTER (WHERE evidence.outcome = 'equivalent'),
            count(*) FILTER (WHERE evidence.outcome = 'blocked'),
            count(*) FILTER (WHERE required.source_id IS NOT NULL AND evidence.source_id IS NULL)
        FROM families
        LEFT JOIN required ON required.source_family = families.source_family
        LEFT JOIN public.serverpod_calendar_timezone_retained_source_evidence AS evidence
            ON evidence.upgrade_id = requested_upgrade AND evidence.scope_id = requested_scope
            AND evidence.family = required.source_family AND evidence.source_id = required.source_id
            AND evidence.source_revision = required.source_revision
        GROUP BY families.source_family
        ORDER BY families.source_family;
END;
$status$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_timezone_retained_source_status(uuid, bigint, bigint) FROM PUBLIC;

COMMIT;

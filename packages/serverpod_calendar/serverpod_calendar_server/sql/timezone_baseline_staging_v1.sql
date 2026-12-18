-- Apply once as schema owner after timezone_retained_source_results_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_baseline_stage (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    family text NOT NULL,
    source_id uuid NOT NULL,
    scope_revision bigint NOT NULL CHECK (scope_revision > 0),
    source_revision bigint NOT NULL CHECK (source_revision > 0),
    input_digest bytea NOT NULL CHECK (octet_length(input_digest) = 32),
    baseline_digest bytea NOT NULL CHECK (octet_length(baseline_digest) = 32),
    old_profile text NOT NULL CHECK (octet_length(old_profile) BETWEEN 1 AND 128),
    new_profile text NOT NULL CHECK (octet_length(new_profile) BETWEEN 1 AND 128),
    baseline_bytes integer NOT NULL CHECK (baseline_bytes > 0),
    rewrite_bytes integer GENERATED ALWAYS AS (
        CASE WHEN old_profile = new_profile THEN 0 ELSE baseline_bytes END
    ) STORED CHECK (rewrite_bytes BETWEEN 0 AND 33554432),
    PRIMARY KEY (upgrade_id, scope_id, family, source_id),
    FOREIGN KEY (upgrade_id, scope_id, family, source_id)
        REFERENCES public.serverpod_calendar_timezone_retained_source_evidence
            (upgrade_id, scope_id, family, source_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_baseline_stage FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_stage_timezone_baselines(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint, reports jsonb
) RETURNS integer
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $stage$
DECLARE
    activation public.serverpod_calendar_timezone_activation%ROWTYPE;
    report jsonb;
    source_family text;
    retained_source_id uuid;
    captured jsonb;
    snapshot jsonb;
    baseline jsonb;
    evidence public.serverpod_calendar_timezone_retained_source_evidence%ROWTYPE;
    expected_report jsonb;
    new_profile text;
    bytes integer;
    charged_bytes integer;
    scope_revision bigint;
    staged public.serverpod_calendar_timezone_baseline_stage%ROWTYPE;
    staged_count bigint;
    staged_bytes bigint;
BEGIN
    IF jsonb_typeof(reports) IS DISTINCT FROM 'array' OR octet_length(reports::text) > 262144 THEN
        RAISE EXCEPTION 'Invalid timezone baseline staging page';
    END IF;
    IF jsonb_array_length(reports) NOT BETWEEN 1 AND 64 OR EXISTS (
        SELECT FROM jsonb_array_elements(reports) AS item(report)
        GROUP BY item.report->>'family', item.report->>'sourceId' HAVING count(*) > 1
    ) THEN
        RAISE EXCEPTION 'Invalid timezone baseline staging page';
    END IF;

    SELECT * INTO activation FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    IF NOT FOUND OR activation.mode <> 'maintenance' OR activation.preparation_aborting
        OR activation.generation IS DISTINCT FROM admitted_generation
        OR requested_upgrade IS NULL OR activation."pendingUpgradeId" IS DISTINCT FROM requested_upgrade
        OR activation."candidateCalculationProfile" IS DISTINCT FROM activation."activeCalculationProfile"
    THEN
        RAISE EXCEPTION 'Timezone baseline staging requires the matching closed activation gate';
    END IF;

    SELECT count(*), coalesce(sum(rewrite_bytes), 0) INTO staged_count, staged_bytes
    FROM public.serverpod_calendar_timezone_baseline_stage WHERE upgrade_id = requested_upgrade;
    FOR report IN SELECT item.report FROM jsonb_array_elements(reports) AS item(report)
    LOOP
        IF jsonb_typeof(report) IS DISTINCT FROM 'object'
            OR coalesce(report->>'family', '') NOT IN ('event', 'task', 'availability')
            OR coalesce(report->>'sourceId', '') !~ '^[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}$'
        THEN
            RAISE EXCEPTION 'Invalid timezone baseline staging source identity';
        END IF;
        source_family := report->>'family';
        retained_source_id := (report->>'sourceId')::uuid;
        captured := public.serverpod_calendar_read_timezone_retained_source(
            requested_upgrade, admitted_generation, requested_scope, source_family, retained_source_id
        );
        snapshot := (captured->>'snapshotJson')::jsonb;
        baseline := snapshot #> '{row,importBaseline}';
        scope_revision := (captured->>'scopeRevision')::bigint;

        SELECT accepted.* INTO evidence FROM public.serverpod_calendar_timezone_retained_source_evidence AS accepted
        WHERE accepted.upgrade_id = requested_upgrade AND accepted.scope_id = requested_scope
            AND accepted.family = source_family AND accepted.source_id = retained_source_id
            AND accepted.outcome = 'equivalent'
            AND accepted.source_revision = (snapshot->>'sourceRevision')::bigint
            AND accepted.input_digest = decode(captured->>'inputDigest', 'hex')
            AND accepted.baseline_profile = baseline->>'profile'
            AND accepted.baseline_digest = sha256(convert_to(baseline->>'canonicalValue', 'UTF8'));
        IF NOT FOUND THEN
            RAISE EXCEPTION 'Timezone baseline staging requires matching equivalent retained evidence';
        END IF;

        -- The old profile has already been checked with the family-specific
        -- builder. The candidate must prove the same construction and source.
        new_profile := replace(evidence.baseline_profile,
            '/iana-' || activation."activeIanaRelease" || '/',
            '/iana-' || activation."candidateIanaRelease" || '/');
        expected_report := (captured - 'snapshotJson') || jsonb_build_object(
            'family', evidence.family, 'sourceId', evidence.source_id, 'sourceRevision', evidence.source_revision,
            'validatedArtifact', 'candidate', 'outcome', 'equivalent',
            'baselineProfile', evidence.baseline_profile, 'candidateBaselineProfile', new_profile,
            'baselineDigest', encode(evidence.baseline_digest, 'hex')
        );
        IF report IS DISTINCT FROM expected_report THEN
            RAISE EXCEPTION 'Timezone baseline staging requires matching candidate evidence';
        END IF;

        CASE source_family
            WHEN 'event' THEN
                SELECT octet_length("importBaseline"::text) INTO STRICT bytes
                FROM public.serverpod_calendar_event_data WHERE "eventId" = evidence.source_id;
            WHEN 'task' THEN
                SELECT octet_length("importBaseline"::text) INTO STRICT bytes
                FROM public.serverpod_calendar_task_data WHERE "taskId" = evidence.source_id;
            ELSE
                SELECT octet_length("importBaseline"::text) INTO STRICT bytes
                FROM public.serverpod_calendar_availability_data WHERE "availabilityId" = evidence.source_id;
        END CASE;
        charged_bytes := CASE WHEN new_profile = evidence.baseline_profile THEN 0 ELSE bytes END;

        SELECT saved.* INTO staged FROM public.serverpod_calendar_timezone_baseline_stage AS saved
        WHERE saved.upgrade_id = requested_upgrade AND saved.scope_id = requested_scope
            AND saved.family = source_family AND saved.source_id = evidence.source_id;
        IF FOUND THEN
            IF staged.scope_revision <> scope_revision OR staged.source_revision <> evidence.source_revision
                OR staged.input_digest <> evidence.input_digest OR staged.baseline_digest <> evidence.baseline_digest
                OR staged.old_profile <> evidence.baseline_profile OR staged.new_profile <> new_profile
                OR staged.baseline_bytes <> bytes
            THEN
                RAISE EXCEPTION 'Timezone baseline staging conflicts with the stored action';
            END IF;
            CONTINUE;
        END IF;

        staged_count := staged_count + 1;
        staged_bytes := staged_bytes + charged_bytes;
        IF staged_count > 256 OR staged_bytes > 33554432 THEN
            RAISE EXCEPTION 'Timezone baseline staging exceeds the upgrade budget';
        END IF;
        INSERT INTO public.serverpod_calendar_timezone_baseline_stage (
            upgrade_id, scope_id, family, source_id, scope_revision, source_revision,
            input_digest, baseline_digest, old_profile, new_profile, baseline_bytes
        ) VALUES (
            requested_upgrade, requested_scope, evidence.family, evidence.source_id, scope_revision, evidence.source_revision,
            evidence.input_digest, evidence.baseline_digest, evidence.baseline_profile, new_profile, bytes
        );
    END LOOP;
    RETURN jsonb_array_length(reports);
END;
$stage$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_stage_timezone_baselines(uuid, bigint, bigint, jsonb) FROM PUBLIC;

COMMIT;

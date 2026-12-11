-- Apply once as schema owner after timezone_scope_preparation_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_lock_timezone_activation_inputs(
    requested_upgrade uuid, admitted_generation bigint, expected_preparation_revision bigint,
    current_release text, current_digest text, current_profile bigint,
    candidate_release text, candidate_digest text, candidate_profile bigint
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $lock$
DECLARE
    activation public.serverpod_calendar_timezone_activation%ROWTYPE;
    locked record;
    expected_scope_count integer;
    scope_count integer := 0;
    scopes jsonb := '[]'::jsonb;
BEGIN
    SELECT * INTO activation
    FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    IF NOT FOUND OR activation.mode <> 'maintenance' OR activation.preparation_aborting
        OR requested_upgrade IS NULL
        OR activation."pendingUpgradeId" IS DISTINCT FROM requested_upgrade
        OR activation.generation IS DISTINCT FROM admitted_generation
        OR activation.preparation_revision IS DISTINCT FROM expected_preparation_revision
        OR ROW(activation."activeIanaRelease", activation."activeArtifactDigest",
               activation."activeCalculationProfile")
            IS DISTINCT FROM ROW(current_release, current_digest, current_profile)
        OR ROW(activation."candidateIanaRelease", activation."candidateArtifactDigest",
               activation."candidateCalculationProfile")
            IS DISTINCT FROM ROW(candidate_release, candidate_digest, candidate_profile)
        OR activation."activeCalculationProfile" IS DISTINCT FROM activation."candidateCalculationProfile"
    THEN
        RAISE EXCEPTION 'Timezone activation requires the matching closed gate and preparation identity';
    END IF;
    IF activation.generation >= 9007199254740991 OR activation.preparation_revision >= 9007199254740991 THEN
        RAISE EXCEPTION 'Timezone activation revision or generation is exhausted';
    END IF;

    SELECT count(*) INTO expected_scope_count
    FROM (
        SELECT scope_id FROM public.serverpod_calendar_timezone_scope_preparation
        WHERE upgrade_id = requested_upgrade LIMIT 257
    ) AS bounded;
    IF expected_scope_count > 256
        OR (SELECT count(*) FROM (SELECT id FROM public.serverpod_calendar_scope LIMIT 257) AS bounded) > 256
    THEN
        RAISE EXCEPTION 'Timezone activation exceeded the scope limit';
    END IF;

    FOR locked IN
        SELECT scope.id, scope.revision, prep.captured_revision
        FROM public.serverpod_calendar_scope AS scope
        LEFT JOIN public.serverpod_calendar_timezone_scope_preparation AS prep
            ON prep.upgrade_id = requested_upgrade AND prep.scope_id = scope.id
        ORDER BY scope.id LIMIT 257 FOR UPDATE OF scope
    LOOP
        scope_count := scope_count + 1;
        IF scope_count > 256 THEN
            RAISE EXCEPTION 'Timezone activation exceeded the scope limit';
        END IF;
        IF locked.revision IS DISTINCT FROM locked.captured_revision THEN
            RAISE EXCEPTION 'Timezone activation scope set or revision changed';
        END IF;
        scopes := scopes || jsonb_build_array(jsonb_build_array(locked.id, locked.revision));
    END LOOP;
    IF scope_count <> expected_scope_count THEN
        RAISE EXCEPTION 'Timezone activation scope set or revision changed';
    END IF;

    RETURN jsonb_build_object(
        'upgradeId', requested_upgrade, 'generation', admitted_generation,
        'preparationRevision', expected_preparation_revision,
        'currentArtifact', jsonb_build_object('iana', current_release, 'sha256', current_digest),
        'candidateArtifact', jsonb_build_object('iana', candidate_release, 'sha256', candidate_digest),
        'profile', current_profile, 'scopeCount', scope_count,
        'scopeInputDigest', encode(sha256(convert_to(scopes::text, 'UTF8')), 'hex')
    );
END;
$lock$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_lock_timezone_activation_inputs(
    uuid, bigint, bigint, text, text, bigint, text, text, bigint
) FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_check_timezone_activation_write_budget(
    write_rows bigint, rewrite_bytes bigint
) RETURNS void
LANGUAGE plpgsql IMMUTABLE
SET search_path = pg_catalog
AS $budget$
BEGIN
    IF (write_rows BETWEEN 2 AND 1024 AND rewrite_bytes BETWEEN 0 AND 67108864) IS NOT TRUE THEN
        RAISE EXCEPTION 'Timezone activation exceeded the overall write budget';
    END IF;
END;
$budget$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_check_timezone_activation_write_budget(bigint, bigint) FROM PUBLIC;

COMMIT;

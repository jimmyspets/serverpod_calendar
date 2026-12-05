-- Apply once as schema owner after the timezone activation baseline.
BEGIN;

ALTER TABLE public.serverpod_calendar_timezone_activation
    ADD COLUMN preparation_revision bigint NOT NULL DEFAULT 1
        CHECK (preparation_revision BETWEEN 1 AND 9007199254740991),
    ADD COLUMN preparation_aborting boolean NOT NULL DEFAULT false,
    ADD COLUMN last_aborted_upgrade uuid,
    ADD CHECK (NOT preparation_aborting OR (mode = 'maintenance' AND "pendingUpgradeId" IS NOT NULL));

CREATE TABLE public.serverpod_calendar_timezone_scope_preparation (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL CHECK (scope_id > 0),
    captured_revision bigint NOT NULL CHECK (captured_revision BETWEEN 1 AND 9007199254740991),
    PRIMARY KEY (upgrade_id, scope_id)
);

REVOKE ALL ON public.serverpod_calendar_timezone_scope_preparation FROM PUBLIC;

-- The caller verifies the artifact bytes and drains participants offline.
-- This operation binds their verified identities and captures the inventory.
CREATE FUNCTION public.serverpod_calendar_capture_timezone_scopes(
    requested_upgrade uuid,
    admitted_generation bigint,
    current_release text,
    current_digest text,
    current_profile bigint,
    candidate_release text,
    candidate_digest text,
    candidate_profile bigint,
    page_size integer DEFAULT 64,
    expected_preparation_revision bigint DEFAULT 1
) RETURNS TABLE (captured bigint, inventory_complete boolean)
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $capture$
DECLARE
    activation public.serverpod_calendar_timezone_activation%ROWTYPE;
    last_scope bigint;
    captured_count bigint;
BEGIN
    IF requested_upgrade IS NULL OR expected_preparation_revision IS NULL
        OR page_size IS NULL OR page_size NOT BETWEEN 1 AND 64
        OR candidate_release IS NULL OR candidate_digest IS NULL OR candidate_profile IS NULL
        OR ROW(current_release, current_digest, current_profile)
            IS NOT DISTINCT FROM ROW(candidate_release, candidate_digest, candidate_profile)
    THEN
        RAISE EXCEPTION 'Invalid timezone scope-capture parameters';
    END IF;

    SELECT * INTO activation
    FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 FOR UPDATE;
    IF NOT FOUND OR activation.mode <> 'maintenance'
        OR activation.generation IS DISTINCT FROM admitted_generation
        OR ROW(activation."activeIanaRelease", activation."activeArtifactDigest",
               activation."activeCalculationProfile")
            IS DISTINCT FROM ROW(current_release, current_digest, current_profile)
    THEN
        RAISE EXCEPTION 'Timezone scope capture requires the matching closed activation gate';
    END IF;
    IF activation.preparation_aborting
        OR activation.preparation_revision <> expected_preparation_revision
    THEN
        RAISE EXCEPTION 'Timezone scope capture requires the current preparation revision';
    END IF;

    IF (SELECT count(*) FROM (SELECT id FROM public.serverpod_calendar_scope LIMIT 257) AS scopes) > 256 THEN
        RAISE EXCEPTION 'Timezone scope capture exceeded the scope limit';
    END IF;

    IF activation."pendingUpgradeId" IS NULL THEN
        IF activation.last_aborted_upgrade = requested_upgrade THEN
            RAISE EXCEPTION 'A new timezone preparation requires a new upgrade identity';
        END IF;
        IF EXISTS (SELECT 1 FROM public.serverpod_calendar_timezone_scope_preparation) THEN
            RAISE EXCEPTION 'A previous timezone scope inventory remains';
        END IF;
        UPDATE public.serverpod_calendar_timezone_activation
        SET "pendingUpgradeId" = requested_upgrade,
            "candidateIanaRelease" = candidate_release,
            "candidateArtifactDigest" = candidate_digest,
            "candidateCalculationProfile" = candidate_profile,
            "updatedAt" = clock_timestamp() AT TIME ZONE 'UTC'
        WHERE id = 1;
    ELSIF ROW(activation."pendingUpgradeId", activation."candidateIanaRelease",
              activation."candidateArtifactDigest", activation."candidateCalculationProfile")
        IS DISTINCT FROM ROW(requested_upgrade, candidate_release, candidate_digest, candidate_profile)
    THEN
        RAISE EXCEPTION 'The pending timezone candidate identity differs';
    END IF;

    SELECT max(scope_id) INTO last_scope
    FROM public.serverpod_calendar_timezone_scope_preparation
    WHERE upgrade_id = requested_upgrade;

    INSERT INTO public.serverpod_calendar_timezone_scope_preparation
        (upgrade_id, scope_id, captured_revision)
    SELECT requested_upgrade, scope.id, scope.revision
    FROM public.serverpod_calendar_scope AS scope
    WHERE last_scope IS NULL OR scope.id > last_scope
    ORDER BY scope.id
    LIMIT page_size
    FOR SHARE OF scope;

    SELECT count(*), max(scope_id) INTO captured_count, last_scope
    FROM public.serverpod_calendar_timezone_scope_preparation
    WHERE upgrade_id = requested_upgrade;
    IF captured_count > 256 THEN
        RAISE EXCEPTION 'Timezone scope capture exceeded the scope limit';
    END IF;
    IF EXISTS (SELECT 1 FROM public.serverpod_calendar_scope WHERE id > last_scope) THEN
        RETURN QUERY SELECT captured_count, false;
        RETURN;
    END IF;

    IF EXISTS (
        SELECT 1
        FROM public.serverpod_calendar_scope AS scope
        FULL JOIN (
            SELECT scope_id, captured_revision
            FROM public.serverpod_calendar_timezone_scope_preparation
            WHERE upgrade_id = requested_upgrade
        ) AS preparation ON preparation.scope_id = scope.id
        WHERE scope.id IS NULL OR preparation.scope_id IS NULL
            OR scope.revision IS DISTINCT FROM preparation.captured_revision
    ) THEN
        RAISE EXCEPTION 'The captured timezone scope inventory changed';
    END IF;
    RETURN QUERY SELECT captured_count, true;
END;
$capture$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_capture_timezone_scopes(
    uuid, bigint, text, text, bigint, text, text, bigint, integer, bigint
) FROM PUBLIC;

COMMIT;

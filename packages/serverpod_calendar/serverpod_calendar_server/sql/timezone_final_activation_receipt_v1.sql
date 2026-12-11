-- Apply once as schema owner after timezone_final_activation_guards_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_activation_receipt (
    id smallint PRIMARY KEY CHECK (id = 1),
    upgrade_id uuid NOT NULL,
    preparation_revision bigint NOT NULL CHECK (preparation_revision BETWEEN 1 AND 9007199254740990),
    old_generation bigint NOT NULL CHECK (old_generation BETWEEN 1 AND 9007199254740990),
    new_generation bigint NOT NULL CHECK (new_generation = old_generation + 1),
    old_release text NOT NULL CHECK (old_release ~ '^[0-9]{4}[a-z]{1,3}$'),
    old_digest text NOT NULL CHECK (old_digest ~ '^[0-9a-f]{64}$'),
    candidate_release text NOT NULL CHECK (candidate_release ~ '^[0-9]{4}[a-z]{1,3}$'),
    candidate_digest text NOT NULL CHECK (candidate_digest ~ '^[0-9a-f]{64}$'),
    calculation_profile bigint NOT NULL CHECK (calculation_profile > 0),
    scope_count integer NOT NULL CHECK (scope_count BETWEEN 0 AND 256),
    scope_input_digest text NOT NULL CHECK (scope_input_digest ~ '^[0-9a-f]{64}$'),
    write_rows integer NOT NULL CHECK (write_rows BETWEEN 2 AND 1024),
    rewrite_bytes bigint NOT NULL CHECK (rewrite_bytes BETWEEN 0 AND 67108864),
    committed_at timestamp without time zone NOT NULL DEFAULT (clock_timestamp() AT TIME ZONE 'UTC'),
    CHECK (ROW(old_release, old_digest) IS DISTINCT FROM ROW(candidate_release, candidate_digest))
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_activation_receipt FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_read_timezone_activation_receipt(
    requested_upgrade uuid, admitted_generation bigint, expected_preparation_revision bigint,
    current_release text, current_digest text, current_profile bigint,
    requested_candidate_release text, requested_candidate_digest text, candidate_profile bigint
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $receipt$
DECLARE
    activation public.serverpod_calendar_timezone_activation%ROWTYPE;
    receipt public.serverpod_calendar_timezone_activation_receipt%ROWTYPE;
BEGIN
    SELECT * INTO activation
    FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR SHARE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Timezone activation receipt requires the activation row';
    END IF;
    SELECT * INTO receipt
    FROM public.serverpod_calendar_timezone_activation_receipt WHERE id = 1;
    IF NOT FOUND OR receipt.upgrade_id IS DISTINCT FROM requested_upgrade
        OR receipt.old_generation IS DISTINCT FROM admitted_generation
        OR receipt.preparation_revision IS DISTINCT FROM expected_preparation_revision
        OR ROW(receipt.old_release, receipt.old_digest, receipt.calculation_profile)
            IS DISTINCT FROM ROW(current_release, current_digest, current_profile)
        OR ROW(receipt.candidate_release, receipt.candidate_digest, receipt.calculation_profile)
            IS DISTINCT FROM ROW(requested_candidate_release, requested_candidate_digest, candidate_profile)
    THEN
        RAISE EXCEPTION 'Timezone activation receipt does not match the requested activation';
    END IF;
    IF activation."pendingUpgradeId" IS NOT NULL OR activation.preparation_aborting
        OR activation.generation IS DISTINCT FROM receipt.new_generation
        OR activation.preparation_revision IS DISTINCT FROM receipt.preparation_revision + 1
        OR ROW(activation."activeIanaRelease", activation."activeArtifactDigest",
               activation."activeCalculationProfile")
            IS DISTINCT FROM ROW(receipt.candidate_release, receipt.candidate_digest, receipt.calculation_profile)
    THEN
        RAISE EXCEPTION 'Timezone activation receipt is stale for the current gate';
    END IF;

    RETURN jsonb_build_object(
        'upgradeId', receipt.upgrade_id, 'preparationRevision', receipt.preparation_revision,
        'oldGeneration', receipt.old_generation, 'newGeneration', receipt.new_generation,
        'currentArtifact', jsonb_build_object('iana', receipt.old_release, 'sha256', receipt.old_digest),
        'candidateArtifact', jsonb_build_object('iana', receipt.candidate_release, 'sha256', receipt.candidate_digest),
        'profile', receipt.calculation_profile, 'scopeCount', receipt.scope_count,
        'scopeInputDigest', receipt.scope_input_digest, 'writeRows', receipt.write_rows,
        'rewriteBytes', receipt.rewrite_bytes,
        'committedAt', to_char(receipt.committed_at, 'YYYY-MM-DD"T"HH24:MI:SS.US"Z"')
    );
END;
$receipt$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_activation_receipt(
    uuid, bigint, bigint, text, text, bigint, text, text, bigint
) FROM PUBLIC;

COMMIT;

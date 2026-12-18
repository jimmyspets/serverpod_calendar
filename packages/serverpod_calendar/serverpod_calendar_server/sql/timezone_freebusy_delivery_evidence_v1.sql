-- Apply once as schema owner after timezone_delivery_checkpoint_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_read_timezone_freebusy_delivery_evidence(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    page jsonb;
    observed jsonb;
    work_digest text;
    delivery public.serverpod_calendar_fb_delivery%ROWTYPE;
    command public.serverpod_calendar_fb_command%ROWTYPE;
    attempt record;
    attempt_rows jsonb := '[]'::jsonb;
    attempt_count integer := 0;
    recorded_count integer := 0;
    transport_review boolean;
    coverage_requirement text;
    report jsonb;
BEGIN
    IF requested_delivery IS NULL THEN
        RAISE EXCEPTION 'Invalid free/busy delivery evidence identity';
    END IF;
    page := public.serverpod_calendar_read_timezone_delivery_inventory(
        requested_upgrade, admitted_generation, requested_scope, 'freeBusy', NULL, 1, requested_delivery
    );
    SELECT encode(work.input_digest, 'hex') INTO work_digest
    FROM public.serverpod_calendar_timezone_delivery_work AS work
    JOIN public.serverpod_calendar_timezone_delivery_checkpoint AS checkpoint
        USING (upgrade_id, scope_id, family)
    WHERE work.upgrade_id = requested_upgrade AND work.scope_id = requested_scope
        AND work.family = 'freeBusy' AND work.delivery_id = requested_delivery
        AND checkpoint.inventory_complete;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Free/busy delivery evidence requires captured unresolved work in a completed inventory';
    END IF;
    observed := page->'items'->0;
    IF observed->>'inputDigest' IS DISTINCT FROM work_digest THEN
        RAISE EXCEPTION 'Captured free/busy delivery observation changed';
    END IF;

    SELECT * INTO delivery FROM public.serverpod_calendar_fb_delivery WHERE id = requested_delivery;
    SELECT * INTO command FROM public.serverpod_calendar_fb_command
    WHERE id = delivery."commandId" AND "scopeKey" = delivery."scopeKey" AND "ownerKey" = delivery."ownerKey";
    coverage_requirement := CASE
        WHEN command.id IS NULL OR command.generation IS DISTINCT FROM delivery.generation
            OR command."terminalAt" IS NOT NULL OR command."scrubbedAt" IS NOT NULL
            OR command.payload IS NULL OR coalesce(command."payloadDigest", '') !~ '^[0-9a-f]{64}$'
            THEN 'commandUnavailable'
        WHEN octet_length(command.payload) > 262144 THEN 'payloadLimit'
        WHEN encode(sha256(convert_to(command.payload, 'UTF8')), 'hex') <> command."payloadDigest"
            THEN 'commandUnavailable'
        WHEN command.action IN ('publish', 'share') THEN 'snapshotProofRequired'
        WHEN command.action IN ('request', 'refuse') THEN 'sourceAndRouteProofRequired'
        ELSE 'commandUnavailable' END;

    transport_review := observed->>'classification' <> 'pendingRequiresProof';
    FOR attempt IN
        SELECT ordinal, outcome, "finishedAt" IS NOT NULL AS finished,
            "scopeKey" = delivery."scopeKey" AND "ownerKey" = delivery."ownerKey"
                AND generation = delivery.generation
                AND "payloadDigest" = command."payloadDigest" AS matches_command
        FROM public.serverpod_calendar_fb_attempt
        WHERE "deliveryId" = requested_delivery
        ORDER BY generation, ordinal LIMIT 65
    LOOP
        attempt_count := attempt_count + 1;
        IF attempt_count > 64 THEN
            EXIT;
        END IF;
        IF attempt.matches_command IS TRUE THEN
            recorded_count := recorded_count + 1;
        END IF;
        attempt_rows := attempt_rows || jsonb_build_array(jsonb_build_object(
            'ordinal', attempt.ordinal,
            'outcome', CASE
                WHEN attempt.outcome IN ('accepted', 'transientFailure', 'permanentFailure', 'uncertain', 'superseded')
                THEN attempt.outcome END,
            'finished', attempt.finished,
            'matchesCommand', attempt.matches_command IS TRUE
        ));
    END LOOP;

    -- Even an expired or superseded attempt can have reached transport. This
    -- diagnostic never authorizes reuse of an old delivery identity.
    transport_review := transport_review OR attempt_count > 0;
    report := (page - ARRAY['items', 'afterDelivery', 'nextAfter']) || jsonb_build_object(
        'deliveryId', requested_delivery,
        'deliveryInputDigest', work_digest,
        'commandInputDigest', CASE WHEN command.id IS NOT NULL THEN
            encode(sha256(convert_to(jsonb_build_array(
                command.id, command.generation, command.action, command."payloadDigest",
                command."terminalAt", command."scrubbedAt", command."calendarId", command."sourceId",
                command."calculationProfile", command."timezoneIdentity", command."parentSettingsDigest"
            )::text, 'UTF8')), 'hex') END,
        'sourceRequirement', coverage_requirement,
        'transportRequirement', CASE WHEN attempt_count > 64 THEN 'attemptLimit'
            WHEN transport_review THEN 'requiresReview' ELSE 'unattempted' END,
        'observedAttempts', CASE WHEN attempt_count <= 64 THEN attempt_count END,
        'matchingAttempts', CASE WHEN attempt_count <= 64 THEN recorded_count END,
        'attemptDigest', CASE WHEN attempt_count <= 64 THEN
            encode(sha256(convert_to(attempt_rows::text, 'UTF8')), 'hex') END
    );
    RETURN report;
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_freebusy_delivery_evidence(uuid, bigint, bigint, uuid)
FROM PUBLIC;

COMMIT;

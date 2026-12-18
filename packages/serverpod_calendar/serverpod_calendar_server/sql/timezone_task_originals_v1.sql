-- Apply once as schema owner after timezone_task_rule_inventory_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_read_timezone_task_originals(
    requested_upgrade uuid,
    admitted_generation bigint,
    requested_scope bigint,
    after_task uuid DEFAULT NULL,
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
    cutoff jsonb;
    too_many boolean;
    proof_input jsonb;
    anchors jsonb;
    items jsonb := '[]'::jsonb;
    last_task uuid;
    next_after uuid;
BEGIN
    IF requested_upgrade IS NULL OR requested_scope IS NULL OR requested_scope <= 0
        OR full_horizon IS NULL
    THEN
        RAISE EXCEPTION 'Invalid timezone recurring task proof page parameters';
    END IF;
    SELECT * INTO activation
    FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 FOR SHARE;
    IF NOT FOUND OR activation.mode <> 'maintenance' OR activation.preparation_aborting
        OR activation.generation IS DISTINCT FROM admitted_generation
        OR activation."pendingUpgradeId" IS DISTINCT FROM requested_upgrade
        OR activation."candidateCalculationProfile" IS DISTINCT FROM activation."activeCalculationProfile"
    THEN
        RAISE EXCEPTION 'Timezone recurring task proof requires the matching closed activation gate';
    END IF;
    SELECT * INTO preparation
    FROM public.serverpod_calendar_timezone_scope_preparation
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope;
    IF NOT FOUND OR NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_source_checkpoint
        WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
            AND family = 'task' AND inventory_complete
    ) THEN
        RAISE EXCEPTION 'Timezone recurring task proof requires a completed task inventory';
    END IF;
    SELECT "scopeKey" INTO scope_key
    FROM public.serverpod_calendar_scope
    WHERE id = requested_scope AND revision = preparation.captured_revision FOR SHARE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Timezone recurring task proof scope revision changed';
    END IF;
    IF after_task IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_source_work
        WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
            AND source_id = after_task
            AND family = 'task'
            AND 'taskRecurrenceOrHistory' = ANY(required_proofs)
            AND (CASE WHEN full_horizon
                THEN required_proofs && ARRAY['dateTaskTiming', 'zonedTaskTiming', 'utcTaskHorizon']::text[]
                ELSE 'zonedTaskTiming' = ANY(required_proofs) END)
    ) THEN
        RAISE EXCEPTION 'Timezone recurring task proof cursor does not belong to this inventory';
    END IF;

    FOR work IN
        SELECT source_id, source_revision FROM public.serverpod_calendar_timezone_source_work
        WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
            AND family = 'task'
            AND 'taskRecurrenceOrHistory' = ANY(required_proofs)
            AND (CASE WHEN full_horizon
                THEN required_proofs && ARRAY['dateTaskTiming', 'zonedTaskTiming', 'utcTaskHorizon']::text[]
                ELSE 'zonedTaskTiming' = ANY(required_proofs) END)
            AND (after_task IS NULL OR source_id > after_task)
        ORDER BY source_id LIMIT 2
    LOOP
        IF last_task IS NOT NULL THEN
            next_after := last_task;
            EXIT;
        END IF;
        SELECT data.content::jsonb, data."cancelledFrom"::jsonb
        INTO content, cutoff
        FROM public.serverpod_calendar_task AS task
        JOIN public.serverpod_calendar_task_data AS data
            ON data."taskId" = task.id AND data."calendarId" = task."calendarId"
        JOIN public.serverpod_calendar_identity AS calendar ON calendar.id = task."calendarId"
        WHERE task.id = work.source_id AND task.revision = work.source_revision
            AND task."deletedAt" IS NULL AND calendar."deletedAt" IS NULL
            AND calendar."scopeKey" = scope_key
            AND (data.content::jsonb #>> '{timing,kind}' = 'zoned'
                OR (full_horizon AND data.content::jsonb #>> '{timing,kind}' IN ('date', 'utc')));
        IF NOT FOUND THEN
            RAISE EXCEPTION 'Timezone recurring task proof task or parent changed or could not be read';
        END IF;

        -- Charge raw occurrence and history records before deduplicating
        -- identities. The history index starts with task ID and revision.
        WITH dependencies AS (
            SELECT 'occurrence' AS family, id, "originalKey" AS key, "originalStart"::jsonb AS original,
                "replacementTiming"::jsonb AS replacement, "futureTiming"::jsonb AS future
            FROM (
                SELECT id, "originalKey", "originalStart", "replacementTiming", "futureTiming"
                FROM public.serverpod_calendar_task_occurrence
                WHERE "taskId" = work.source_id
                ORDER BY "originalKey" LIMIT 257
            ) AS occurrences
            UNION ALL
            SELECT 'history', revision, "originalKey", "originalStart"::jsonb, NULL, NULL
            FROM (
                SELECT revision, "originalKey", "originalStart"
                FROM public.serverpod_calendar_task_history
                WHERE "taskId" = work.source_id
                ORDER BY revision LIMIT 257
            ) AS history
            UNION ALL
            SELECT 'cutoff', 0, NULL, cutoff, NULL, NULL WHERE cutoff IS NOT NULL AND cutoff <> 'null'::jsonb
        )
        SELECT count(*) > 256,
            coalesce(jsonb_agg(jsonb_build_object(
                'family', family, 'reference', id, 'key', key, 'original', original
            ) || CASE WHEN full_horizon THEN jsonb_build_object(
                'replacementTiming', replacement, 'futureTiming', future
            ) ELSE '{}'::jsonb END ORDER BY family, id), '[]'::jsonb)
        INTO too_many, anchors
        FROM (SELECT * FROM dependencies ORDER BY family, id LIMIT 257) AS bounded;

        proof_input := CASE WHEN too_many THEN jsonb_build_object('overLimit', true)
        ELSE jsonb_build_object(
            'master', (content->'timing') - 'due' - 'duration',
            'recurrence', content->'recurrence',
            'periodStarts', '[]'::jsonb,
            'dependencies', anchors
        ) || CASE WHEN full_horizon THEN jsonb_build_object('masterTiming', content->'timing')
            ELSE '{}'::jsonb END END;
        IF octet_length(proof_input::text) > 98304 THEN
            RAISE EXCEPTION 'Timezone recurring task proof exceeds the bounded input size';
        END IF;
        items := jsonb_build_array(jsonb_build_object(
            'taskId', work.source_id, 'taskRevision', work.source_revision,
            'recurrenceJson', proof_input::text,
            'inputDigest', encode(sha256(convert_to(proof_input::text, 'UTF8')), 'hex')
        ));
        last_task := work.source_id;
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
        'items', items, 'afterTask', after_task, 'nextAfter', next_after
    ) || CASE WHEN full_horizon THEN jsonb_build_object('proofKind', 'recurringTaskHorizon')
        ELSE '{}'::jsonb END;
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_task_originals(
    uuid, bigint, bigint, uuid, boolean
) FROM PUBLIC;

COMMIT;

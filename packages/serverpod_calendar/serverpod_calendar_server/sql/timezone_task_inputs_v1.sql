-- Apply once as schema owner after timezone_task_rule_inventory_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_read_timezone_task_inputs(
    requested_upgrade uuid,
    admitted_generation bigint,
    requested_scope bigint,
    timing_kind text,
    after_task uuid DEFAULT NULL,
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
    items jsonb := '[]'::jsonb;
    last_task uuid;
    next_after uuid;
    proof_flag text;
BEGIN
    IF requested_upgrade IS NULL OR requested_scope IS NULL OR requested_scope <= 0
        OR timing_kind IS NULL OR timing_kind NOT IN ('date', 'zoned')
        OR page_size IS NULL OR page_size NOT BETWEEN 1 AND 64
    THEN
        RAISE EXCEPTION 'Invalid timezone task proof page parameters';
    END IF;
    proof_flag := CASE timing_kind WHEN 'date' THEN 'dateTaskTiming' ELSE 'zonedTaskTiming' END;
    SELECT * INTO activation
    FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 FOR SHARE;
    IF NOT FOUND OR activation.mode <> 'maintenance' OR activation.preparation_aborting
        OR activation.generation IS DISTINCT FROM admitted_generation
        OR activation."pendingUpgradeId" IS DISTINCT FROM requested_upgrade
        OR activation."candidateCalculationProfile" IS DISTINCT FROM activation."activeCalculationProfile"
    THEN
        RAISE EXCEPTION 'Timezone task proof requires the matching closed activation gate';
    END IF;
    SELECT * INTO preparation
    FROM public.serverpod_calendar_timezone_scope_preparation
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope;
    IF NOT FOUND OR NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_source_checkpoint
        WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
            AND family = 'task' AND inventory_complete
    ) THEN
        RAISE EXCEPTION 'Timezone task proof requires a completed task inventory';
    END IF;
    SELECT "scopeKey" INTO scope_key
    FROM public.serverpod_calendar_scope
    WHERE id = requested_scope AND revision = preparation.captured_revision FOR SHARE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Timezone task proof scope revision changed';
    END IF;
    IF after_task IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_source_work
        WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
            AND family = 'task' AND source_id = after_task AND proof_flag = ANY(required_proofs)
            AND NOT ('taskRecurrenceOrHistory' = ANY(required_proofs))
    ) THEN
        RAISE EXCEPTION 'Timezone task proof cursor does not belong to this inventory';
    END IF;

    FOR work IN
        SELECT source_id, source_revision FROM public.serverpod_calendar_timezone_source_work
        WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
            AND family = 'task' AND proof_flag = ANY(required_proofs)
            AND NOT ('taskRecurrenceOrHistory' = ANY(required_proofs))
            AND (after_task IS NULL OR source_id > after_task)
        ORDER BY source_id LIMIT page_size + 1
    LOOP
        IF jsonb_array_length(items) = page_size THEN
            next_after := last_task;
            EXIT;
        END IF;
        SELECT data.content::jsonb->'timing'
        INTO timing
        FROM public.serverpod_calendar_task AS task
        JOIN public.serverpod_calendar_task_data AS data
            ON data."taskId" = task.id AND data."calendarId" = task."calendarId"
        JOIN public.serverpod_calendar_identity AS calendar ON calendar.id = task."calendarId"
        WHERE task.id = work.source_id AND task.revision = work.source_revision
            AND task."deletedAt" IS NULL AND calendar."deletedAt" IS NULL
            AND calendar."scopeKey" = scope_key
            AND data.content::jsonb #>> '{timing,kind}' = timing_kind
            AND coalesce(data.content::jsonb->'recurrence', 'null'::jsonb) = 'null'::jsonb
            AND data."cancelledFrom" IS NULL
            AND NOT EXISTS (
                SELECT 1 FROM public.serverpod_calendar_task_occurrence WHERE "taskId" = task.id
            )
            AND NOT EXISTS (
                SELECT 1 FROM public.serverpod_calendar_task_history WHERE "taskId" = task.id
            );
        IF NOT FOUND OR octet_length(timing::text) > 1024 THEN
            RAISE EXCEPTION 'Timezone task proof task or parent changed or could not be read';
        END IF;
        items := items || jsonb_build_array(jsonb_build_object(
            'taskId', work.source_id, 'taskRevision', work.source_revision,
            'timingJson', timing::text,
            'inputDigest', encode(sha256(convert_to(timing::text, 'UTF8')), 'hex')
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
        'timingKind', timing_kind,
        'items', items, 'afterTask', after_task, 'pageSize', page_size, 'nextAfter', next_after
    );
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_task_inputs(
    uuid, bigint, bigint, text, uuid, integer
) FROM PUBLIC;

COMMIT;

-- Install after the event, task and availability proof recorders.
BEGIN;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_preflight_timezone_source_proofs(
    requested_upgrade uuid, admitted_generation bigint, expected_preparation_revision bigint,
    current_release text, current_digest text, current_profile bigint,
    candidate_release text, candidate_digest text, candidate_profile bigint
) RETURNS TABLE (checked_sources bigint, changed_scopes bigint[])
LANGUAGE plpgsql SET search_path = pg_catalog
AS $preflight$
DECLARE
    captured_scope bigint;
    proof_kind text;
    source_cursor uuid;
    page jsonb;
    item jsonb;
    key_name text;
    revision_name text;
    source_id uuid;
    revision bigint;
    digest bytea;
    outcome text;
    expected_sources bigint;
    scope_changed boolean;
BEGIN
    PERFORM public.serverpod_calendar_lock_timezone_activation_inputs(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile,
        candidate_release, candidate_digest, candidate_profile
    );
    IF EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_scope_preparation AS prep
        CROSS JOIN (VALUES ('task'), ('availability')) AS family(name)
        LEFT JOIN public.serverpod_calendar_timezone_source_checkpoint AS checkpoint
            ON checkpoint.upgrade_id = prep.upgrade_id AND checkpoint.scope_id = prep.scope_id
                AND checkpoint.family = family.name
        WHERE prep.upgrade_id = requested_upgrade AND (
            NOT prep.event_scan_complete OR checkpoint.inventory_complete IS NOT TRUE
        )
    ) THEN
        RAISE EXCEPTION 'Timezone activation requires complete event, task and availability inventories';
    END IF;
    IF EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_event_work AS work
        WHERE work.upgrade_id = requested_upgrade
            AND work.required_proofs && ARRAY['missingEventData', 'invalidTiming']
    ) OR EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_source_work AS work
        WHERE work.upgrade_id = requested_upgrade
            AND work.required_proofs && ARRAY[
                'missingTaskData', 'invalidTaskTiming', 'missingAvailabilityData', 'invalidAvailability'
            ]
    ) THEN
        RAISE EXCEPTION 'Timezone activation has unresolved source inventory blockers';
    END IF;

    checked_sources := 0;
    changed_scopes := ARRAY[]::bigint[];
    FOR captured_scope IN
        SELECT prep.scope_id FROM public.serverpod_calendar_timezone_scope_preparation AS prep
        WHERE prep.upgrade_id = requested_upgrade ORDER BY prep.scope_id
    LOOP
        scope_changed := false;
        FOREACH proof_kind IN ARRAY ARRAY[
            'dateEvent', 'zonedEvent', 'recurringEvent', 'dateTask', 'zonedTask', 'recurringTask', 'availability'
        ]
        LOOP
            source_cursor := NULL;
            LOOP
                CASE proof_kind
                    WHEN 'dateEvent', 'zonedEvent' THEN
                        key_name := 'eventId';
                        revision_name := 'eventRevision';
                        page := public.serverpod_calendar_read_timezone_geometry_inputs(
                            requested_upgrade, admitted_generation, captured_scope,
                            CASE WHEN proof_kind = 'dateEvent' THEN 'date' ELSE 'zoned' END, source_cursor
                        );
                    WHEN 'recurringEvent' THEN
                        key_name := 'eventId';
                        revision_name := 'eventRevision';
                        page := public.serverpod_calendar_read_timezone_event_originals(
                            requested_upgrade, admitted_generation, captured_scope, source_cursor, true, true
                        );
                    WHEN 'dateTask', 'zonedTask' THEN
                        key_name := 'taskId';
                        revision_name := 'taskRevision';
                        page := public.serverpod_calendar_read_timezone_task_inputs(
                            requested_upgrade, admitted_generation, captured_scope,
                            CASE WHEN proof_kind = 'dateTask' THEN 'date' ELSE 'zoned' END, source_cursor
                        );
                    WHEN 'recurringTask' THEN
                        key_name := 'taskId';
                        revision_name := 'taskRevision';
                        page := public.serverpod_calendar_read_timezone_task_originals(
                            requested_upgrade, admitted_generation, captured_scope, source_cursor, true
                        );
                    WHEN 'availability' THEN
                        key_name := 'ruleId';
                        revision_name := 'ruleRevision';
                        page := public.serverpod_calendar_read_timezone_availability_inputs(
                            requested_upgrade, admitted_generation, captured_scope, source_cursor, true
                        );
                END CASE;

                FOR item IN SELECT value FROM jsonb_array_elements(page->'items')
                LOOP
                    source_id := (item->>key_name)::uuid;
                    revision := (item->>revision_name)::bigint;
                    digest := decode(item->>'inputDigest', 'hex');
                    CASE proof_kind
                        WHEN 'dateEvent', 'zonedEvent' THEN
                            SELECT proof.outcome INTO outcome FROM public.serverpod_calendar_timezone_event_geometry AS proof
                            WHERE proof.upgrade_id = requested_upgrade AND proof.scope_id = captured_scope
                                AND proof.event_id = source_id AND proof.event_revision = revision AND proof.input_digest = digest;
                        WHEN 'recurringEvent' THEN
                            SELECT proof.outcome INTO outcome FROM public.serverpod_calendar_timezone_recurring_event_horizon AS proof
                            WHERE proof.upgrade_id = requested_upgrade AND proof.scope_id = captured_scope
                                AND proof.event_id = source_id AND proof.event_revision = revision AND proof.input_digest = digest;
                        WHEN 'dateTask', 'zonedTask' THEN
                            SELECT proof.outcome INTO outcome FROM public.serverpod_calendar_timezone_task_timing AS proof
                            WHERE proof.upgrade_id = requested_upgrade AND proof.scope_id = captured_scope
                                AND proof.task_id = source_id AND proof.task_revision = revision AND proof.input_digest = digest;
                        WHEN 'recurringTask' THEN
                            SELECT proof.outcome INTO outcome FROM public.serverpod_calendar_timezone_recurring_task_horizon AS proof
                            WHERE proof.upgrade_id = requested_upgrade AND proof.scope_id = captured_scope
                                AND proof.task_id = source_id AND proof.task_revision = revision AND proof.input_digest = digest;
                        WHEN 'availability' THEN
                            SELECT proof.outcome INTO outcome FROM public.serverpod_calendar_timezone_availability_horizon AS proof
                            WHERE proof.upgrade_id = requested_upgrade AND proof.scope_id = captured_scope
                                AND proof.rule_id = source_id AND proof.rule_revision = revision AND proof.input_digest = digest;
                    END CASE;
                    IF (outcome IN ('unchanged', 'changed')) IS NOT TRUE THEN
                        RAISE EXCEPTION 'Timezone activation requires a current supported source proof';
                    END IF;
                    checked_sources := checked_sources + 1;
                    scope_changed := scope_changed OR outcome = 'changed';
                END LOOP;
                source_cursor := (page->>'nextAfter')::uuid;
                EXIT WHEN source_cursor IS NULL;
            END LOOP;
        END LOOP;
        IF scope_changed THEN changed_scopes := array_append(changed_scopes, captured_scope); END IF;
    END LOOP;

    SELECT (SELECT count(*) FROM public.serverpod_calendar_timezone_event_work AS work
        WHERE work.upgrade_id = requested_upgrade AND work.required_proofs && ARRAY[
            'dateGeometry', 'zonedGeometry', 'recurrenceOrOverrides'
        ]) + (SELECT count(*) FROM public.serverpod_calendar_timezone_source_work AS work
        WHERE work.upgrade_id = requested_upgrade AND work.required_proofs && ARRAY[
            'dateTaskTiming', 'zonedTaskTiming', 'taskRecurrenceOrHistory', 'availabilityGeometry'
        ]) INTO expected_sources;
    IF checked_sources <> expected_sources THEN
        RAISE EXCEPTION 'Timezone activation requires exact source proof coverage';
    END IF;
    RETURN NEXT;
END;
$preflight$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_preflight_timezone_source_proofs(
    uuid, bigint, bigint, text, text, bigint, text, text, bigint
) FROM PUBLIC;

COMMIT;

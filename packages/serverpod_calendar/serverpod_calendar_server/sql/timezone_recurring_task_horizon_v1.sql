-- Apply once as schema owner after timezone_task_originals_v1.sql
-- and timezone_recurring_event_horizon_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_recurring_task_horizon (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    task_id uuid NOT NULL,
    task_revision bigint NOT NULL CHECK (task_revision BETWEEN 1 AND 9007199254740991),
    input_digest bytea NOT NULL CHECK (octet_length(input_digest) = 32),
    outcome text NOT NULL CHECK (outcome IN ('unchanged', 'changed', 'blocked')),
    evidence jsonb NOT NULL,
    family text NOT NULL DEFAULT 'task' CHECK (family = 'task'),
    PRIMARY KEY (upgrade_id, scope_id, task_id),
    FOREIGN KEY (upgrade_id, scope_id, family, task_id)
        REFERENCES public.serverpod_calendar_timezone_source_work (upgrade_id, scope_id, family, source_id)
);

REVOKE ALL ON public.serverpod_calendar_timezone_recurring_task_horizon FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_record_timezone_recurring_task_horizon(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    after_task uuid, report jsonb
) RETURNS integer
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $record$
DECLARE
    inputs jsonb;
    source jsonb;
    entry jsonb;
    proof jsonb;
    horizon jsonb;
    summaries jsonb;
    before_projection jsonb;
    after_projection jsonb;
    added integer;
    removed integer;
    changed integer;
    retained integer;
    result text;
    digest bytea;
    target_task uuid;
    target_revision bigint;
    inserted integer;
BEGIN
    IF report IS NULL OR octet_length(report::text) > 16384
        OR jsonb_typeof(report->'entries') IS DISTINCT FROM 'array'
    THEN
        RAISE EXCEPTION 'Invalid recurring task horizon report';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    inputs := public.serverpod_calendar_read_timezone_task_originals(
        requested_upgrade, admitted_generation, requested_scope, after_task, true
    );
    IF (report - 'entries') IS DISTINCT FROM (inputs - 'items')
        OR jsonb_array_length(report->'entries') <> jsonb_array_length(inputs->'items')
    THEN
        RAISE EXCEPTION 'Recurring task horizon report does not match the current page';
    END IF;
    IF jsonb_array_length(inputs->'items') = 0 THEN
        RETURN 0;
    END IF;

    source := inputs->'items'->0;
    entry := report->'entries'->0;
    IF entry->'taskId' IS DISTINCT FROM source->'taskId'
        OR entry->'taskRevision' IS DISTINCT FROM source->'taskRevision'
        OR entry->'inputDigest' IS DISTINCT FROM source->'inputDigest'
    THEN
        RAISE EXCEPTION 'Recurring task horizon input changed';
    END IF;
    proof := entry - 'taskId' - 'taskRevision' - 'inputDigest';
    IF proof ? 'reason' THEN
        IF proof->>'reason' IS NULL
            OR proof->>'reason' NOT IN ('invalidRecurringTaskInput', 'recurringTaskInputLimit')
            OR (((source->>'recurrenceJson')::jsonb->>'overLimit') = 'true'
                AND proof->>'reason' <> 'recurringTaskInputLimit')
            OR proof IS DISTINCT FROM jsonb_build_object('outcome', 'blocked', 'reason', proof->>'reason')
        THEN
            RAISE EXCEPTION 'Invalid recurring task horizon blocker';
        END IF;
        result := 'blocked';
    ELSE
        horizon := proof->'horizon';
        before_projection := horizon->'current';
        after_projection := horizon->'candidate';
        IF ((source->>'recurrenceJson')::jsonb->>'overLimit') = 'true'
            OR public.serverpod_calendar_validate_timezone_horizon_summary(before_projection, 'milestoneDigest') IS NOT TRUE
            OR public.serverpod_calendar_validate_timezone_horizon_summary(after_projection, 'milestoneDigest') IS NOT TRUE
        THEN
            RAISE EXCEPTION 'Invalid recurring task horizon summary';
        END IF;
        IF ((source->>'recurrenceJson')::jsonb #>> '{master,kind}') IN ('utc', 'date')
            AND before_projection IS DISTINCT FROM after_projection
        THEN
            RAISE EXCEPTION 'DATE and UTC recurring task horizon summaries must match';
        END IF;
        summaries := jsonb_build_object('current', before_projection, 'candidate', after_projection);
        IF before_projection->>'status' <> 'projected' OR after_projection->>'status' <> 'projected' THEN
            result := 'blocked';
            IF horizon IS DISTINCT FROM summaries THEN
                RAISE EXCEPTION 'Blocked recurring task horizon cannot include change counts';
            END IF;
        ELSE
            IF jsonb_typeof(horizon->'addedOriginals') IS DISTINCT FROM 'number'
                OR jsonb_typeof(horizon->'removedOriginals') IS DISTINCT FROM 'number'
                OR jsonb_typeof(horizon->'changedMilestones') IS DISTINCT FROM 'number'
                OR coalesce(horizon->>'addedOriginals', '') !~ '^(0|[1-9][0-9]{0,4})$'
                OR coalesce(horizon->>'removedOriginals', '') !~ '^(0|[1-9][0-9]{0,4})$'
                OR coalesce(horizon->>'changedMilestones', '') !~ '^(0|[1-9][0-9]{0,4})$'
            THEN
                RAISE EXCEPTION 'Invalid recurring task horizon change counts';
            END IF;
            added := (horizon->>'addedOriginals')::integer;
            removed := (horizon->>'removedOriginals')::integer;
            changed := (horizon->>'changedMilestones')::integer;
            retained := (before_projection->>'occurrences')::integer - removed;
            IF retained < changed OR retained <> (after_projection->>'occurrences')::integer - added
                OR ((added + removed + changed = 0)
                    IS DISTINCT FROM (before_projection->>'milestoneDigest' = after_projection->>'milestoneDigest'))
                OR horizon IS DISTINCT FROM summaries || jsonb_build_object(
                    'addedOriginals', added, 'removedOriginals', removed, 'changedMilestones', changed
                )
            THEN
                RAISE EXCEPTION 'Inconsistent recurring task horizon change counts';
            END IF;
            result := CASE WHEN added + removed + changed = 0 THEN 'unchanged' ELSE 'changed' END;
        END IF;
        IF proof IS DISTINCT FROM jsonb_build_object('outcome', result, 'horizon', horizon) THEN
            RAISE EXCEPTION 'Inconsistent recurring task horizon outcome';
        END IF;
    END IF;

    target_task := (source->>'taskId')::uuid;
    target_revision := (source->>'taskRevision')::bigint;
    digest := decode(source->>'inputDigest', 'hex');
    INSERT INTO public.serverpod_calendar_timezone_recurring_task_horizon
        (upgrade_id, scope_id, task_id, task_revision, input_digest, outcome, evidence)
    VALUES (requested_upgrade, requested_scope, target_task, target_revision, digest, result, proof - 'outcome')
    ON CONFLICT (upgrade_id, scope_id, task_id) DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_recurring_task_horizon AS stored
        WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
            AND stored.task_id = target_task AND stored.task_revision = target_revision
            AND stored.input_digest = digest AND stored.outcome = result AND stored.evidence = proof - 'outcome'
    ) THEN
        RAISE EXCEPTION 'Recurring task horizon conflicts with its recorded result';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_recurring_task_horizon(
    uuid, bigint, bigint, uuid, jsonb
) FROM PUBLIC;

COMMIT;

-- Apply once as schema owner after timezone_task_originals_v1.sql
-- and timezone_event_original_results_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_task_membership (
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

REVOKE ALL ON public.serverpod_calendar_timezone_task_membership FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_record_timezone_task_original_results(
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
    series jsonb;
    proof jsonb;
    membership jsonb;
    originals text[];
    before_projection jsonb;
    after_projection jsonb;
    result text;
    digest bytea;
    target_task uuid;
    target_revision bigint;
    inserted integer;
BEGIN
    IF report IS NULL OR octet_length(report::text) > 262144
        OR jsonb_typeof(report->'entries') IS DISTINCT FROM 'array'
    THEN
        RAISE EXCEPTION 'Invalid recurring task membership report';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    inputs := public.serverpod_calendar_read_timezone_task_originals(
        requested_upgrade, admitted_generation, requested_scope, after_task
    );
    IF (report - 'entries') IS DISTINCT FROM (inputs - 'items')
        OR jsonb_array_length(report->'entries') <> jsonb_array_length(inputs->'items')
    THEN
        RAISE EXCEPTION 'Recurring task membership report does not match the current page';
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
        RAISE EXCEPTION 'Recurring task membership input changed';
    END IF;
    series := (source->>'recurrenceJson')::jsonb;
    proof := entry - 'taskId' - 'taskRevision' - 'inputDigest';
    IF proof ? 'reason' THEN
        IF proof->>'reason' IS NULL
            OR proof->>'reason' NOT IN ('invalidRecurringTaskInput', 'noRetainedOriginals', 'recurringTaskInputLimit')
            OR (proof->>'reason' = 'noRetainedOriginals'
                AND series->'dependencies' IS DISTINCT FROM '[]'::jsonb)
            OR (series->'overLimit' = 'true'::jsonb AND proof->>'reason' <> 'recurringTaskInputLimit')
            OR proof IS DISTINCT FROM jsonb_build_object('outcome', 'blocked', 'reason', proof->>'reason')
        THEN
            RAISE EXCEPTION 'Invalid recurring task membership blocker';
        END IF;
        result := 'blocked';
    ELSE
        IF jsonb_typeof(series->'dependencies') IS DISTINCT FROM 'array'
            OR coalesce(series->'recurrence', 'null'::jsonb) = 'null'::jsonb
        THEN
            RAISE EXCEPTION 'Invalid recurring task membership input';
        END IF;
        -- Charge and validate retained keys before deduplicating identities,
        -- preserving the same first-seen order as the offline comparison.
        WITH original_fields AS (
            SELECT dependency, dependency->'original' AS anchor,
                dependency #> '{original,start}' AS civil, position
            FROM jsonb_array_elements(series->'dependencies') WITH ORDINALITY AS rows(dependency, position)
        ), original_keys AS (
            SELECT CASE WHEN anchor->>'kind' = 'zoned'
                    AND anchor->>'zoneId' = series #>> '{master,zoneId}'
                    AND anchor->>'end' IS NULL AND anchor->>'duration' IS NULL
                    AND coalesce(civil->>'microsecond', '0') = '0'
                    AND (
                        (dependency->>'family' = 'cutoff' AND dependency->>'key' IS NULL)
                        OR (dependency->>'family' IN ('occurrence', 'history')
                            AND dependency->>'key' = replace(jsonb_build_array(
                                anchor->'kind', anchor->'zoneId',
                                civil->'year', civil->'month', civil->'day',
                                coalesce(nullif(civil->'hour', 'null'::jsonb), '0'::jsonb),
                                coalesce(nullif(civil->'minute', 'null'::jsonb), '0'::jsonb),
                                coalesce(nullif(civil->'second', 'null'::jsonb), '0'::jsonb), 0
                            )::text, ', ', ','))
                    )
                THEN lpad(civil->>'year', 4, '0') || '-' || lpad(civil->>'month', 2, '0')
                || '-' || lpad(civil->>'day', 2, '0') || 'T'
                || lpad(coalesce(civil->>'hour', '0'), 2, '0') || ':'
                || lpad(coalesce(civil->>'minute', '0'), 2, '0') || ':'
                || lpad(coalesce(civil->>'second', '0'), 2, '0') END AS identity,
                position
            FROM original_fields
        ), first_occurrence AS (
            SELECT identity, min(position) AS position FROM original_keys GROUP BY identity
        )
        SELECT array_agg(identity ORDER BY position) INTO originals FROM first_occurrence;
        membership := proof->'membership';
        before_projection := membership->'current';
        after_projection := membership->'candidate';
        IF coalesce(cardinality(originals), 0) NOT BETWEEN 1 AND 128
            OR array_position(originals, NULL) IS NOT NULL
            OR membership->>'zone' IS NULL
            OR membership->>'zone' IS DISTINCT FROM series #>> '{master,zoneId}'
            OR membership IS DISTINCT FROM jsonb_build_object(
                'zone', membership->'zone', 'current', before_projection, 'candidate', after_projection)
            OR public.serverpod_calendar_validate_timezone_event_membership(before_projection, originals) IS NOT TRUE
            OR public.serverpod_calendar_validate_timezone_event_membership(after_projection, originals) IS NOT TRUE
        THEN
            RAISE EXCEPTION 'Invalid recurring task membership proof';
        END IF;
        result := CASE
            WHEN before_projection->>'status' <> 'projected' OR after_projection->>'status' <> 'projected'
                OR before_projection->'originals' @> '[{"member":false}]'::jsonb
                OR after_projection->'originals' @> '[{"member":false}]'::jsonb THEN 'blocked'
            WHEN before_projection = after_projection THEN 'unchanged'
            ELSE 'changed'
        END;
        IF proof IS DISTINCT FROM jsonb_build_object('outcome', result, 'membership', membership) THEN
            RAISE EXCEPTION 'Inconsistent recurring task membership outcome';
        END IF;
    END IF;

    target_task := (source->>'taskId')::uuid;
    target_revision := (source->>'taskRevision')::bigint;
    digest := decode(source->>'inputDigest', 'hex');
    INSERT INTO public.serverpod_calendar_timezone_task_membership
        (upgrade_id, scope_id, task_id, task_revision, input_digest, outcome, evidence)
    VALUES (requested_upgrade, requested_scope, target_task, target_revision, digest, result, proof - 'outcome')
    ON CONFLICT (upgrade_id, scope_id, task_id) DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_task_membership AS stored
        WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
            AND stored.task_id = target_task AND stored.task_revision = target_revision
            AND stored.input_digest = digest AND stored.outcome = result AND stored.evidence = proof - 'outcome'
    ) THEN
        RAISE EXCEPTION 'Recurring task membership conflicts with its recorded result';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_task_original_results(
    uuid, bigint, bigint, uuid, jsonb
) FROM PUBLIC;

COMMIT;

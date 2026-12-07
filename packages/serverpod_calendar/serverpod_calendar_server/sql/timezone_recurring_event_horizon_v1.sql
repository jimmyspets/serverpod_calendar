-- Apply once as schema owner after timezone_event_originals_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_recurring_event_horizon (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    event_id uuid NOT NULL,
    event_revision bigint NOT NULL CHECK (event_revision BETWEEN 1 AND 9007199254740991),
    input_digest bytea NOT NULL CHECK (octet_length(input_digest) = 32),
    outcome text NOT NULL CHECK (outcome IN ('unchanged', 'changed', 'blocked')),
    evidence jsonb NOT NULL,
    PRIMARY KEY (upgrade_id, scope_id, event_id),
    FOREIGN KEY (upgrade_id, scope_id, event_id)
        REFERENCES public.serverpod_calendar_timezone_event_work (upgrade_id, scope_id, event_id)
);

REVOKE ALL ON public.serverpod_calendar_timezone_recurring_event_horizon FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_validate_timezone_horizon_summary(
    summary jsonb, digest_field text DEFAULT 'spanDigest'
)
RETURNS boolean
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $check$
DECLARE
    state text := summary->>'status';
    count_text text := summary->>'occurrences';
    digest_text text := summary->>digest_field;
BEGIN
    IF digest_field IS NULL OR digest_field NOT IN ('spanDigest', 'milestoneDigest') THEN
        RETURN false;
    END IF;
    IF state IN ('missing', 'unknown', 'workLimit', 'invalidRecurrence', 'originalMissing', 'invalidBounds') THEN
        RETURN summary = jsonb_build_object('status', state);
    END IF;
    IF state IS DISTINCT FROM 'projected'
        OR jsonb_typeof(summary->'occurrences') IS DISTINCT FROM 'number'
        OR coalesce(count_text, '') !~ '^(0|[1-9][0-9]{0,4})$'
        OR coalesce(digest_text, '') !~ '^[0-9a-f]{64}$'
    THEN
        RETURN false;
    END IF;
    RETURN count_text::integer <= 10000
        AND summary = jsonb_build_object(
            'status', state, 'occurrences', count_text::integer, digest_field, digest_text
        );
END;
$check$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_validate_timezone_horizon_summary(jsonb, text) FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_record_timezone_recurring_event_horizon(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    after_event uuid, report jsonb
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
    removed integer;
    added integer;
    changed integer;
    retained integer;
    before_projection jsonb;
    after_projection jsonb;
    result text;
    digest bytea;
    target_event uuid;
    target_revision bigint;
    inserted integer;
BEGIN
    IF report IS NULL OR octet_length(report::text) > 16384
        OR jsonb_typeof(report->'entries') IS DISTINCT FROM 'array'
    THEN
        RAISE EXCEPTION 'Invalid recurring event horizon report';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    inputs := public.serverpod_calendar_read_timezone_event_originals(
        requested_upgrade, admitted_generation, requested_scope, after_event, true, true
    );
    IF (report - 'entries') IS DISTINCT FROM (inputs - 'items')
        OR jsonb_array_length(report->'entries') <> jsonb_array_length(inputs->'items')
    THEN
        RAISE EXCEPTION 'Recurring event horizon report does not match the current page';
    END IF;
    IF jsonb_array_length(inputs->'items') = 0 THEN
        RETURN 0;
    END IF;

    source := inputs->'items'->0;
    entry := report->'entries'->0;
    IF entry->'eventId' IS DISTINCT FROM source->'eventId'
        OR entry->'eventRevision' IS DISTINCT FROM source->'eventRevision'
        OR entry->'inputDigest' IS DISTINCT FROM source->'inputDigest'
    THEN
        RAISE EXCEPTION 'Recurring event horizon input changed';
    END IF;
    proof := entry - 'eventId' - 'eventRevision' - 'inputDigest';
    IF proof ? 'reason' THEN
        IF proof->>'reason' IS NULL
            OR proof->>'reason' NOT IN ('invalidRecurringEventInput', 'recurringEventInputLimit',
                'invalidRecurringEventGeometry')
            OR proof IS DISTINCT FROM jsonb_build_object('outcome', 'blocked', 'reason', proof->>'reason')
        THEN
            RAISE EXCEPTION 'Invalid recurring event horizon blocker';
        END IF;
        result := 'blocked';
    ELSE
        horizon := proof->'horizon';
        before_projection := horizon->'current';
        after_projection := horizon->'candidate';
        IF public.serverpod_calendar_validate_timezone_horizon_summary(before_projection) IS NOT TRUE
            OR public.serverpod_calendar_validate_timezone_horizon_summary(after_projection) IS NOT TRUE
        THEN
            RAISE EXCEPTION 'Invalid recurring event horizon summary';
        END IF;
        IF ((source->>'recurrenceJson')::jsonb #>> '{master,kind}') = 'utc'
            AND before_projection IS DISTINCT FROM after_projection
        THEN
            RAISE EXCEPTION 'UTC recurring event horizon must have identical summaries';
        END IF;
        summaries := jsonb_build_object('current', before_projection, 'candidate', after_projection);
        IF before_projection->>'status' <> 'projected' OR after_projection->>'status' <> 'projected' THEN
            result := 'blocked';
            IF horizon IS DISTINCT FROM summaries THEN
                RAISE EXCEPTION 'Blocked recurring event horizon cannot include change counts';
            END IF;
        ELSE
            IF jsonb_typeof(horizon->'addedOriginals') IS DISTINCT FROM 'number'
                OR jsonb_typeof(horizon->'removedOriginals') IS DISTINCT FROM 'number'
                OR jsonb_typeof(horizon->'changedSpans') IS DISTINCT FROM 'number'
                OR coalesce(horizon->>'addedOriginals', '') !~ '^(0|[1-9][0-9]{0,4})$'
                OR coalesce(horizon->>'removedOriginals', '') !~ '^(0|[1-9][0-9]{0,4})$'
                OR coalesce(horizon->>'changedSpans', '') !~ '^(0|[1-9][0-9]{0,4})$'
            THEN
                RAISE EXCEPTION 'Invalid recurring event horizon change counts';
            END IF;
            added := (horizon->>'addedOriginals')::integer;
            removed := (horizon->>'removedOriginals')::integer;
            changed := (horizon->>'changedSpans')::integer;
            retained := (before_projection->>'occurrences')::integer - removed;
            IF retained < changed OR retained <> (after_projection->>'occurrences')::integer - added
                OR ((added + removed + changed = 0)
                    IS DISTINCT FROM (before_projection->>'spanDigest' = after_projection->>'spanDigest'))
                OR horizon IS DISTINCT FROM summaries || jsonb_build_object(
                    'addedOriginals', added, 'removedOriginals', removed, 'changedSpans', changed
                )
            THEN
                RAISE EXCEPTION 'Inconsistent recurring event horizon change counts';
            END IF;
            result := CASE WHEN added + removed + changed = 0 THEN 'unchanged' ELSE 'changed' END;
        END IF;
        IF proof IS DISTINCT FROM jsonb_build_object('outcome', result, 'horizon', horizon) THEN
            RAISE EXCEPTION 'Inconsistent recurring event horizon outcome';
        END IF;
    END IF;

    target_event := (source->>'eventId')::uuid;
    target_revision := (source->>'eventRevision')::bigint;
    digest := decode(source->>'inputDigest', 'hex');
    INSERT INTO public.serverpod_calendar_timezone_recurring_event_horizon
        (upgrade_id, scope_id, event_id, event_revision, input_digest, outcome, evidence)
    VALUES (requested_upgrade, requested_scope, target_event, target_revision, digest, result, proof - 'outcome')
    ON CONFLICT (upgrade_id, scope_id, event_id) DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_recurring_event_horizon AS stored
        WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
            AND stored.event_id = target_event AND stored.event_revision = target_revision
            AND stored.input_digest = digest AND stored.outcome = result AND stored.evidence = proof - 'outcome'
    ) THEN
        RAISE EXCEPTION 'Recurring event horizon conflicts with its recorded result';
    END IF;
    RETURN inserted;
END;
$record$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_recurring_event_horizon(
    uuid, bigint, bigint, uuid, jsonb
) FROM PUBLIC;

COMMIT;

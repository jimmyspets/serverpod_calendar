-- Install after the organizer REFRESH disposition stage.
BEGIN;

CREATE TABLE IF NOT EXISTS public.serverpod_calendar_timezone_organizer_refresh_audit (
    delivery_id uuid PRIMARY KEY REFERENCES public.serverpod_calendar_refresh_resend (id) ON DELETE CASCADE,
    upgrade_id uuid NOT NULL,
    input_digest text NOT NULL CHECK (input_digest ~ '^[0-9a-f]{64}$'),
    decision_digest text NOT NULL CHECK (decision_digest ~ '^[0-9a-f]{64}$'),
    authority_digest text NOT NULL CHECK (authority_digest ~ '^[0-9a-f]{64}$'),
    handoff_audit text NOT NULL CHECK (handoff_audit ~ '^[0-9a-f]{64}$'),
    recorded_at timestamp without time zone NOT NULL
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_organizer_refresh_audit FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_organizer_refresh_withdrawal_bytes(
    requested_upgrade uuid, item jsonb, write_time timestamp without time zone
) RETURNS integer
LANGUAGE sql IMMUTABLE SET search_path = pg_catalog
AS $bytes$
    SELECT octet_length(jsonb_build_object(
        'state', 'superseded', 'resultCode', 'superseded', 'terminalAt', write_time,
        'upgradeId', requested_upgrade, 'deliveryId', item->'deliveryId',
        'inputDigest', item->'inputDigest', 'decisionDigest', item->'decisionDigest',
        'authorityDigest', item->'authorityDigest', 'handoffAudit', item->'handoffAudit'
    )::text);
$bytes$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_plan_timezone_organizer_refresh_activation(
    requested_upgrade uuid, admitted_generation bigint,
    authorities jsonb, reviewed_interrupted jsonb
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $plan$
DECLARE
    checked record;
    stage public.serverpod_calendar_timezone_organizer_refresh_stage%ROWTYPE;
    captured jsonb;
    authority jsonb;
    withdrawal jsonb;
    withdrawals jsonb := '[]'::jsonb;
    checked_count integer := 0;
    write_rows integer := 0;
    write_bytes bigint := 0;
    changed_scopes bigint[];
    write_time timestamp without time zone := clock_timestamp() AT TIME ZONE 'UTC';
BEGIN
    IF jsonb_typeof(authorities) IS DISTINCT FROM 'object' OR octet_length(authorities::text) > 8388608 THEN
        RAISE EXCEPTION 'Invalid organizer REFRESH activation authorities';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 AND mode = 'maintenance' AND "pendingUpgradeId" = requested_upgrade
        AND generation = admitted_generation AND NOT preparation_aborting
    FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Organizer REFRESH reconciliation requires the closed activation gate';
    END IF;
    IF EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_scope_preparation AS prep
        LEFT JOIN public.serverpod_calendar_timezone_delivery_checkpoint AS checkpoint
            ON checkpoint.upgrade_id = prep.upgrade_id AND checkpoint.scope_id = prep.scope_id
                AND checkpoint.family = 'organizerRefresh'
        WHERE prep.upgrade_id = requested_upgrade AND (
            checkpoint.inventory_complete IS NOT TRUE OR checkpoint.review_required IS DISTINCT FROM (
                SELECT count(*) FROM public.serverpod_calendar_timezone_delivery_work AS work
                WHERE work.upgrade_id = requested_upgrade AND work.scope_id = prep.scope_id
                    AND work.family = 'organizerRefresh'
            )
        )
    ) THEN
        RAISE EXCEPTION 'Organizer REFRESH activation requires complete delivery inventory';
    END IF;

    FOR checked IN
        SELECT work.scope_id, work.delivery_id, work.classification
        FROM public.serverpod_calendar_timezone_delivery_work AS work
        WHERE work.upgrade_id = requested_upgrade AND work.family = 'organizerRefresh'
            AND NOT (work.classification = 'claimRequiresReview'
                AND reviewed_interrupted->(work.delivery_id::text) IS NOT DISTINCT FROM to_jsonb(work.scope_id))
        ORDER BY work.scope_id, work.delivery_id
    LOOP
        authority := authorities->(checked.delivery_id::text);
        IF checked.classification <> 'pendingRequiresProof'
            OR jsonb_typeof(authority) IS DISTINCT FROM 'object'
            OR authority - ARRAY['authorityDigest', 'currentAuthorityDigest', 'candidateAuthorityDigest', 'handoffAudit'] <> '{}'::jsonb
            OR ((authority->>'authorityDigest') ~ '^[0-9a-f]{64}$'
                AND (authority->>'currentAuthorityDigest') ~ '^[0-9a-f]{64}$') IS NOT TRUE
            OR (CASE WHEN authority ? 'handoffAudit'
                THEN ((authority->>'handoffAudit') ~ '^[0-9a-f]{64}$' AND NOT (authority ? 'candidateAuthorityDigest')) IS NOT TRUE
                ELSE ((authority->>'candidateAuthorityDigest') ~ '^[0-9a-f]{64}$') IS NOT TRUE END)
        THEN
            RAISE EXCEPTION 'Organizer REFRESH requires a disposition for each unattempted resend';
        END IF;
        captured := public.serverpod_calendar_read_timezone_organizer_refresh(
            requested_upgrade, admitted_generation, checked.scope_id, checked.delivery_id
        );
        SELECT * INTO stage FROM public.serverpod_calendar_timezone_organizer_refresh_stage AS saved
        WHERE saved.upgrade_id = requested_upgrade AND saved.scope_id = checked.scope_id
            AND saved.delivery_id = checked.delivery_id AND saved.input_digest = captured->>'inputDigest'
            AND saved.authority_digest = authority->>'authorityDigest'
            AND saved.handoff_audit IS NOT DISTINCT FROM authority->>'handoffAudit';
        IF NOT FOUND OR (SELECT count(*) FROM public.serverpod_calendar_timezone_organizer_refresh_proof AS proof
            WHERE proof.upgrade_id = requested_upgrade AND proof.scope_id = checked.scope_id
                AND proof.delivery_id = checked.delivery_id AND proof.input_digest = stage.input_digest
                AND (proof.side = 'current' AND proof.authority_digest = authority->>'currentAuthorityDigest'
                    OR proof.side = 'candidate' AND proof.authority_digest = authority->>'candidateAuthorityDigest')
        ) <> (CASE WHEN authority ? 'handoffAudit' THEN 1 ELSE 2 END) THEN
            RAISE EXCEPTION 'Organizer REFRESH requires the exact current stage and coordinated authority';
        END IF;
        IF stage.handoff_audit IS NOT NULL THEN
            withdrawal := jsonb_build_object(
                'scopeId', checked.scope_id, 'deliveryId', checked.delivery_id, 'inputDigest', stage.input_digest,
                'decisionDigest', stage.decision_digest, 'authorityDigest', stage.authority_digest,
                'handoffAudit', stage.handoff_audit
            );
            withdrawals := withdrawals || jsonb_build_array(withdrawal);
            write_rows := write_rows + 2;
            write_bytes := write_bytes + public.serverpod_calendar_organizer_refresh_withdrawal_bytes(
                requested_upgrade, withdrawal, write_time
            );
            PERFORM public.serverpod_calendar_check_timezone_activation_write_budget(2 + write_rows, write_bytes);
        END IF;
        checked_count := checked_count + 1;
    END LOOP;
    IF checked_count <> (SELECT count(*) FROM jsonb_object_keys(authorities)) THEN
        RAISE EXCEPTION 'Organizer REFRESH requires exact delivery coverage';
    END IF;
    SELECT ARRAY(
        SELECT DISTINCT (value->>'scopeId')::bigint FROM jsonb_array_elements(withdrawals) ORDER BY 1
    ) INTO changed_scopes;
    RETURN jsonb_build_object(
        'withdrawals', withdrawals, 'writeTime', write_time, 'writeRows', write_rows,
        'rewriteBytes', write_bytes, 'changedScopes', changed_scopes
    );
END;
$plan$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_plan_timezone_organizer_refresh_activation(
    requested_upgrade uuid, admitted_generation bigint, authorities jsonb
) RETURNS jsonb
LANGUAGE sql SET search_path = pg_catalog
AS $plan$
    SELECT public.serverpod_calendar_plan_timezone_organizer_refresh_activation(
        requested_upgrade, admitted_generation, authorities, '{}'::jsonb
    );
$plan$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_apply_timezone_organizer_refresh_plan(
    requested_upgrade uuid, admitted_generation bigint, plan jsonb
) RETURNS void
LANGUAGE plpgsql SET search_path = pg_catalog
AS $write$
DECLARE
    item jsonb;
    write_time timestamp without time zone := (plan->>'writeTime')::timestamp;
    written integer;
    write_rows integer := 0;
    write_bytes bigint := 0;
BEGIN
    PERFORM id FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 AND mode = 'maintenance' AND "pendingUpgradeId" = requested_upgrade
        AND generation = admitted_generation AND NOT preparation_aborting
    FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Organizer REFRESH writes require the pending locked activation';
    END IF;
    PERFORM public.serverpod_calendar_check_timezone_activation_write_budget(
        2 + (plan->>'writeRows')::integer, (plan->>'rewriteBytes')::bigint
    );
    FOR item IN SELECT value FROM jsonb_array_elements(plan->'withdrawals')
    LOOP
        UPDATE public.serverpod_calendar_refresh_resend AS resend
        SET state = 'superseded', "resultCode" = 'superseded', "terminalAt" = write_time
        FROM public.serverpod_calendar_timezone_organizer_refresh_stage AS stage
        WHERE stage.upgrade_id = requested_upgrade AND stage.scope_id = (item->>'scopeId')::bigint
            AND stage.delivery_id = (item->>'deliveryId')::uuid AND stage.input_digest = item->>'inputDigest'
            AND stage.decision_digest = item->>'decisionDigest' AND stage.authority_digest = item->>'authorityDigest'
            AND stage.handoff_audit = item->>'handoffAudit' AND resend.id = stage.delivery_id
            AND resend.state = 'pending' AND resend."terminalAt" IS NULL AND resend."attemptCount" = 0
            AND resend."leaseToken" IS NULL AND resend."leaseUntil" IS NULL AND write_time IS NOT NULL
            AND NOT EXISTS (
                SELECT FROM public.serverpod_calendar_refresh_attempt AS attempt WHERE attempt."resendId" = resend.id
            );
        GET DIAGNOSTICS written = ROW_COUNT;
        IF written <> 1 THEN
            RAISE EXCEPTION 'Organizer REFRESH withdrawal did not match its queued resend plan';
        END IF;
        INSERT INTO public.serverpod_calendar_timezone_organizer_refresh_audit (
            delivery_id, upgrade_id, input_digest, decision_digest, authority_digest, handoff_audit, recorded_at
        ) VALUES (
            (item->>'deliveryId')::uuid, requested_upgrade, item->>'inputDigest',
            item->>'decisionDigest', item->>'authorityDigest', item->>'handoffAudit', write_time
        );
        write_rows := write_rows + 2;
        write_bytes := write_bytes + public.serverpod_calendar_organizer_refresh_withdrawal_bytes(
            requested_upgrade, item, write_time
        );
    END LOOP;
    IF write_rows IS DISTINCT FROM (plan->>'writeRows')::integer
        OR write_bytes IS DISTINCT FROM (plan->>'rewriteBytes')::bigint THEN
        RAISE EXCEPTION 'Organizer REFRESH writes differ from their activation plan';
    END IF;
END;
$write$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_organizer_refresh_withdrawal_bytes(uuid, jsonb, timestamp) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_plan_timezone_organizer_refresh_activation(uuid, bigint, jsonb, jsonb) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_plan_timezone_organizer_refresh_activation(uuid, bigint, jsonb) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_apply_timezone_organizer_refresh_plan(uuid, bigint, jsonb) FROM PUBLIC;

COMMIT;

-- Install after the organizer follow-up capture and before activation.
BEGIN;

CREATE TABLE IF NOT EXISTS public.serverpod_calendar_timezone_followup_proof (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    delivery_id uuid NOT NULL,
    family text NOT NULL,
    side text NOT NULL,
    input_digest text NOT NULL CHECK (input_digest ~ '^[0-9a-f]{64}$'),
    projection_digest text NOT NULL CHECK (projection_digest ~ '^[0-9a-f]{64}$'),
    authority_digest text NOT NULL CHECK (authority_digest ~ '^[0-9a-f]{64}$'),
    PRIMARY KEY (upgrade_id, scope_id, family, delivery_id, side),
    FOREIGN KEY (upgrade_id, scope_id, family, delivery_id)
        REFERENCES public.serverpod_calendar_timezone_delivery_work (upgrade_id, scope_id, family, delivery_id)
);
ALTER TABLE public.serverpod_calendar_timezone_followup_proof
    ADD COLUMN IF NOT EXISTS current_check_transaction xid8,
    ADD COLUMN IF NOT EXISTS withdrawal_projection text,
    ADD COLUMN IF NOT EXISTS withdrawal_audit_digest text,
    DROP CONSTRAINT IF EXISTS serverpod_calendar_timezone_followup_proof_side_check,
    DROP CONSTRAINT IF EXISTS serverpod_calendar_timezone_followup_proof_family_check;
ALTER TABLE public.serverpod_calendar_timezone_followup_proof
    ADD CONSTRAINT serverpod_calendar_timezone_followup_proof_side_check
        CHECK (side IN ('current', 'candidate', 'candidateChange',
            'transportRetryCurrent', 'transportRetryCandidate', 'transportWithdrawCurrent', 'transportWithdrawCandidate')),
    ADD CONSTRAINT serverpod_calendar_timezone_followup_proof_family_check CHECK (
        family IN ('organizerAdd', 'organizerCounterDecline', 'attendeeResponse', 'attendeeSuffixResponse', 'attendeeRefresh', 'attendeeCounter', 'organizerRefresh')
    );
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_followup_proof FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_scheduling_followup(
    requested_upgrade uuid, admitted_generation bigint,
    requested_scope bigint, requested_family text, requested_delivery uuid, interrupted boolean
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $read$
BEGIN
    IF requested_family IN ('attendeeRefresh', 'attendeeCounter') THEN
        RETURN public.serverpod_calendar_read_timezone_attendee_followup(
            requested_upgrade, admitted_generation, requested_scope, requested_delivery, requested_family, interrupted
        );
    ELSIF requested_family IN ('attendeeResponse', 'attendeeSuffixResponse') THEN
        RETURN public.serverpod_calendar_read_timezone_attendee_response(
            requested_upgrade, admitted_generation, requested_scope, requested_delivery,
            requested_family = 'attendeeSuffixResponse', interrupted
        );
    ELSIF requested_family = 'organizerRefresh' AND interrupted THEN
        RETURN public.serverpod_calendar_read_timezone_organizer_refresh(
            requested_upgrade, admitted_generation, requested_scope, requested_delivery, true
        );
    END IF;
    RETURN public.serverpod_calendar_read_timezone_organizer_followup(
        requested_upgrade, admitted_generation, requested_scope, requested_family, requested_delivery, interrupted
    );
END;
$read$;
REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_scheduling_followup(uuid, bigint, bigint, text, uuid, boolean)
FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_scheduling_followup(
    requested_upgrade uuid, admitted_generation bigint,
    requested_scope bigint, requested_family text, requested_delivery uuid
) RETURNS jsonb
LANGUAGE sql SET search_path = pg_catalog
AS $ordinary$
    SELECT public.serverpod_calendar_read_timezone_scheduling_followup(
        requested_upgrade, admitted_generation, requested_scope, requested_family, requested_delivery, false
    );
$ordinary$;
REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_scheduling_followup(uuid, bigint, bigint, text, uuid)
FROM PUBLIC;

-- The caller is the trusted host maintenance transaction using the read-only
-- worker proof under its exact compiled artifact. No runtime worker can claim here.
CREATE OR REPLACE FUNCTION public.serverpod_calendar_record_timezone_followup_proof(
    requested_upgrade uuid, admitted_generation bigint,
    requested_scope bigint, requested_family text, requested_delivery uuid,
    checked_side text, reviewed_digest text, verified_projection text, host_authority text
) RETURNS integer
LANGUAGE plpgsql SET search_path = pg_catalog
AS $record$
DECLARE
    captured jsonb;
    inserted integer;
BEGIN
    IF (checked_side IN ('current', 'candidate', 'candidateChange',
            'transportRetryCurrent', 'transportRetryCandidate', 'transportWithdrawCurrent', 'transportWithdrawCandidate') AND reviewed_digest ~ '^[0-9a-f]{64}$'
        AND verified_projection ~ '^[0-9a-f]{64}$' AND host_authority ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid organizer follow-up worker proof';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    captured := public.serverpod_calendar_read_timezone_scheduling_followup(
        requested_upgrade, admitted_generation, requested_scope, requested_family, requested_delivery,
        checked_side LIKE 'transport%'
    );
    IF captured->>'inputDigest' IS DISTINCT FROM reviewed_digest THEN
        RAISE EXCEPTION 'Scheduling follow-up worker input changed';
    END IF;

    INSERT INTO public.serverpod_calendar_timezone_followup_proof (
        upgrade_id, scope_id, family, delivery_id, side, input_digest, projection_digest, authority_digest,
        current_check_transaction
    ) VALUES (
        requested_upgrade, requested_scope, requested_family, requested_delivery, checked_side,
        reviewed_digest, verified_projection, host_authority,
        CASE WHEN checked_side IN ('current', 'transportRetryCurrent', 'transportWithdrawCurrent')
            THEN pg_current_xact_id() END
    ) ON CONFLICT (upgrade_id, scope_id, family, delivery_id, side) DO UPDATE
    SET current_check_transaction = excluded.current_check_transaction,
        withdrawal_projection = NULL, withdrawal_audit_digest = NULL
    WHERE excluded.current_check_transaction IS NOT NULL
        AND serverpod_calendar_timezone_followup_proof.current_check_transaction
            IS DISTINCT FROM excluded.current_check_transaction
        AND serverpod_calendar_timezone_followup_proof.input_digest = excluded.input_digest
        AND serverpod_calendar_timezone_followup_proof.projection_digest = excluded.projection_digest
        AND serverpod_calendar_timezone_followup_proof.authority_digest = excluded.authority_digest;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_followup_proof AS proof
        WHERE proof.upgrade_id = requested_upgrade AND proof.scope_id = requested_scope
            AND proof.family = requested_family AND proof.delivery_id = requested_delivery AND proof.side = checked_side
            AND proof.input_digest = reviewed_digest AND proof.projection_digest = verified_projection
            AND proof.authority_digest = host_authority
    ) THEN
        RAISE EXCEPTION 'Scheduling follow-up conflicts with its recorded worker proof';
    END IF;
    RETURN inserted;
END;
$record$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_bind_timezone_followup_withdrawal(
    requested_upgrade uuid, admitted_generation bigint,
    requested_scope bigint, requested_family text, requested_delivery uuid,
    reviewed_digest text, current_projection text, no_handoff_audit text
) RETURNS void
LANGUAGE plpgsql SET search_path = pg_catalog
AS $bind$
BEGIN
    IF ((reviewed_digest ~ '^[0-9a-f]{64}$') AND (current_projection ~ '^[0-9a-f]{64}$')
        AND (no_handoff_audit ~ '^[0-9a-f]{64}$')) IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid scheduling follow-up withdrawal evidence';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 AND mode = 'maintenance' AND "pendingUpgradeId" = requested_upgrade
        AND generation = admitted_generation AND NOT preparation_aborting
    FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Scheduling follow-up withdrawal requires the pending locked activation';
    END IF;
    UPDATE public.serverpod_calendar_timezone_followup_proof
    SET withdrawal_projection = current_projection, withdrawal_audit_digest = no_handoff_audit
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
        AND family = requested_family AND delivery_id = requested_delivery
        AND side = 'current' AND input_digest = reviewed_digest
        AND current_check_transaction = pg_current_xact_id()
        AND (withdrawal_projection IS NULL OR withdrawal_projection = current_projection)
        AND (withdrawal_audit_digest IS NULL OR withdrawal_audit_digest = no_handoff_audit);
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Scheduling follow-up withdrawal requires a fresh exact current worker check';
    END IF;
END;
$bind$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_plan_timezone_followups(
    requested_upgrade uuid, admitted_generation bigint, reviewed_authorities jsonb,
    reviewed_withdrawals jsonb, requested_families text[], reviewed_interrupted jsonb
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $check$
DECLARE
    family_name text;
    authorities jsonb;
    withdrawals jsonb;
    actions jsonb := '[]'::jsonb;
    state_ids jsonb;
    write_rows integer := 0;
    rewrite_bytes bigint := 0;
    checked record;
    authority jsonb;
    captured jsonb;
    captured_digest text;
    checked_count integer;
BEGIN
    IF jsonb_typeof(reviewed_authorities) IS DISTINCT FROM 'object'
        OR jsonb_typeof(reviewed_withdrawals) IS DISTINCT FROM 'object'
        OR reviewed_withdrawals - requested_families <> '{}'::jsonb
        OR octet_length(reviewed_withdrawals::text) > 8388608
        OR reviewed_authorities - requested_families <> '{}'::jsonb
        OR (requested_families <@ ARRAY['organizerAdd', 'organizerCounterDecline', 'attendeeResponse', 'attendeeSuffixResponse', 'attendeeRefresh', 'attendeeCounter']) IS NOT TRUE
        OR octet_length(reviewed_authorities::text) > 8388608 THEN
        RAISE EXCEPTION 'Invalid organizer follow-up activation authority';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 AND mode = 'maintenance' AND "pendingUpgradeId" = requested_upgrade
        AND generation = admitted_generation AND NOT preparation_aborting
    FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Scheduling follow-ups require the pending locked activation';
    END IF;

    FOREACH family_name IN ARRAY requested_families
    LOOP
        authorities := coalesce(reviewed_authorities->family_name, '{}'::jsonb);
        withdrawals := coalesce(reviewed_withdrawals->family_name, '{}'::jsonb);
        IF jsonb_typeof(authorities) IS DISTINCT FROM 'object'
            OR jsonb_typeof(withdrawals) IS DISTINCT FROM 'object' THEN
            RAISE EXCEPTION 'Invalid organizer follow-up family authorities';
        END IF;
        IF EXISTS (
            SELECT FROM public.serverpod_calendar_timezone_scope_preparation AS prep
            LEFT JOIN public.serverpod_calendar_timezone_delivery_checkpoint AS checkpoint
                ON checkpoint.upgrade_id = prep.upgrade_id AND checkpoint.scope_id = prep.scope_id
                    AND checkpoint.family = family_name
            WHERE prep.upgrade_id = requested_upgrade AND (
                checkpoint.inventory_complete IS NOT TRUE OR checkpoint.review_required IS DISTINCT FROM (
                    SELECT count(*) FROM public.serverpod_calendar_timezone_delivery_work AS work
                    WHERE work.upgrade_id = requested_upgrade AND work.scope_id = prep.scope_id AND work.family = family_name
                )
            )
        ) THEN
            RAISE EXCEPTION 'Scheduling follow-ups require complete delivery inventories';
        END IF;
        checked_count := 0;
        FOR checked IN
            SELECT work.scope_id, work.delivery_id, work.classification
            FROM public.serverpod_calendar_timezone_delivery_work AS work
            WHERE work.upgrade_id = requested_upgrade AND work.family = family_name
                AND NOT (work.classification = 'claimRequiresReview'
                    AND reviewed_interrupted->family_name->(work.delivery_id::text) IS NOT DISTINCT FROM to_jsonb(work.scope_id))
            ORDER BY work.scope_id, work.delivery_id
        LOOP
            IF checked.classification <> 'pendingRequiresProof' OR (
                authorities ? (checked.delivery_id::text)
                AND withdrawals ? (checked.delivery_id::text)
            ) THEN
                RAISE EXCEPTION 'Scheduling follow-ups require a disposition for each unattempted delivery';
            END IF;
            IF withdrawals ? (checked.delivery_id::text) THEN
                authority := withdrawals->(checked.delivery_id::text);
                IF jsonb_typeof(authority) IS DISTINCT FROM 'object'
                    OR authority - ARRAY['currentAuthorityDigest', 'noHandoffAuditDigest'] <> '{}'::jsonb
                    OR ((authority->>'currentAuthorityDigest') ~ '^[0-9a-f]{64}$'
                        AND (authority->>'noHandoffAuditDigest') ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
                    RAISE EXCEPTION 'Invalid scheduling follow-up withdrawal authority';
                END IF;
            ELSE
                authority := authorities->(checked.delivery_id::text);
                IF jsonb_typeof(authority) IS DISTINCT FROM 'object'
                    OR authority - ARRAY['currentAuthorityDigest', 'candidateAuthorityDigest'] <> '{}'::jsonb
                    OR ((authority->>'currentAuthorityDigest') ~ '^[0-9a-f]{64}$'
                        AND (authority->>'candidateAuthorityDigest') ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
                    RAISE EXCEPTION 'Scheduling follow-ups require a disposition for each unattempted delivery';
                END IF;
            END IF;
            captured := public.serverpod_calendar_read_timezone_scheduling_followup(
                requested_upgrade, admitted_generation, checked.scope_id, family_name, checked.delivery_id
            );
            captured_digest := captured->>'inputDigest';
            IF withdrawals ? (checked.delivery_id::text) THEN
                IF NOT EXISTS (
                    SELECT FROM public.serverpod_calendar_timezone_followup_proof AS previous
                    JOIN public.serverpod_calendar_timezone_followup_proof AS proposed
                        USING (upgrade_id, scope_id, family, delivery_id, input_digest)
                    WHERE previous.upgrade_id = requested_upgrade
                        AND previous.scope_id = checked.scope_id AND previous.family = family_name
                        AND previous.delivery_id = checked.delivery_id AND previous.input_digest = captured_digest
                        AND previous.side = 'current' AND previous.authority_digest = authority->>'currentAuthorityDigest'
                        AND previous.current_check_transaction = pg_current_xact_id()
                        AND previous.withdrawal_audit_digest = authority->>'noHandoffAuditDigest'
                        AND proposed.side = 'candidateChange'
                        AND proposed.projection_digest <> previous.withdrawal_projection
                ) THEN
                    RAISE EXCEPTION 'Follow-up withdrawal requires positive artifact change and fresh no-handoff evidence';
                END IF;
                state_ids := coalesce(captured #> '{facts,responseStateIds}', '[]'::jsonb);
                actions := actions || jsonb_build_array(jsonb_build_object(
                    'family', family_name, 'deliveryId', checked.delivery_id,
                    'scopeId', checked.scope_id, 'stateIds', state_ids
                ));
                write_rows := write_rows + 1 + jsonb_array_length(state_ids);
                rewrite_bytes := rewrite_bytes + 8 + octet_length('timezoneChanged')
                    + CASE WHEN family_name IN ('organizerAdd', 'organizerCounterDecline')
                        THEN octet_length('superseded') ELSE octet_length('withdrawn') END
                    + jsonb_array_length(state_ids) * (8 + octet_length('withdrawn'));
                PERFORM public.serverpod_calendar_check_timezone_activation_write_budget(2 + write_rows, rewrite_bytes);
            ELSIF NOT EXISTS (
                SELECT FROM public.serverpod_calendar_timezone_followup_proof AS previous
                JOIN public.serverpod_calendar_timezone_followup_proof AS proposed
                    USING (upgrade_id, scope_id, family, delivery_id, input_digest, projection_digest)
                WHERE previous.upgrade_id = requested_upgrade AND previous.scope_id = checked.scope_id
                    AND previous.family = family_name AND previous.delivery_id = checked.delivery_id
                    AND previous.input_digest = captured_digest
                    AND previous.side = 'current' AND previous.authority_digest = authority->>'currentAuthorityDigest'
                    AND (family_name NOT IN ('attendeeRefresh', 'attendeeCounter')
                        OR previous.current_check_transaction = pg_current_xact_id())
                    AND proposed.side = 'candidate' AND proposed.authority_digest = authority->>'candidateAuthorityDigest'
            ) THEN
                RAISE EXCEPTION 'Scheduling follow-ups require equivalent artifact projections and current coordinated authority';
            END IF;
            checked_count := checked_count + 1;
        END LOOP;
        IF checked_count <> (SELECT count(*) FROM jsonb_object_keys(authorities))
            + (SELECT count(*) FROM jsonb_object_keys(withdrawals)) THEN
            RAISE EXCEPTION 'Scheduling follow-up authority requires exact delivery coverage';
        END IF;
    END LOOP;
    RETURN jsonb_build_object('actions', actions, 'writeRows', write_rows, 'rewriteBytes', rewrite_bytes);
END;
$check$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_plan_timezone_followups(
    requested_upgrade uuid, admitted_generation bigint, reviewed_authorities jsonb,
    reviewed_withdrawals jsonb, requested_families text[]
) RETURNS jsonb
LANGUAGE sql SET search_path = pg_catalog
AS $plan$
    SELECT public.serverpod_calendar_plan_timezone_followups(
        requested_upgrade, admitted_generation, reviewed_authorities, reviewed_withdrawals, requested_families, '{}'::jsonb
    );
$plan$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_check_timezone_followups(
    requested_upgrade uuid, admitted_generation bigint, reviewed_authorities jsonb, requested_families text[]
) RETURNS void
LANGUAGE plpgsql SET search_path = pg_catalog
AS $check$
BEGIN
    PERFORM public.serverpod_calendar_plan_timezone_followups(
        requested_upgrade, admitted_generation, reviewed_authorities, '{}'::jsonb, requested_families
    );
END;
$check$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_apply_timezone_followup_withdrawals(
    requested_upgrade uuid, admitted_generation bigint, actions jsonb
) RETURNS void
LANGUAGE plpgsql SET search_path = pg_catalog
AS $apply$
DECLARE
    action jsonb;
    delivery_table text;
    planned_state text;
    before_state text;
    delivery_id uuid;
    now_utc timestamp without time zone := clock_timestamp() AT TIME ZONE 'UTC';
    written integer;
BEGIN
    PERFORM id FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 AND mode = 'maintenance' AND "pendingUpgradeId" = requested_upgrade
        AND generation = admitted_generation AND NOT preparation_aborting
    FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Scheduling follow-up withdrawals require the pending locked activation';
    END IF;
    FOR action IN SELECT value FROM jsonb_array_elements(actions)
    LOOP
        delivery_table := CASE action->>'family'
            WHEN 'organizerAdd' THEN 'serverpod_calendar_organizer_add_delivery'
            WHEN 'organizerCounterDecline' THEN 'serverpod_calendar_counter_decline'
            WHEN 'attendeeResponse' THEN 'serverpod_calendar_invitation_response'
            WHEN 'attendeeSuffixResponse' THEN 'calendar_inv_suffix_response'
            WHEN 'attendeeRefresh' THEN 'serverpod_calendar_attendee_refresh'
            WHEN 'attendeeCounter' THEN 'serverpod_calendar_attendee_counter'
        END;
        IF action->>'family' IN ('organizerAdd', 'organizerCounterDecline') THEN
            before_state := 'pending';
            planned_state := 'superseded';
        ELSE
            before_state := 'queued';
            planned_state := 'withdrawn';
        END IF;
        delivery_id := (action->>'deliveryId')::uuid;
        EXECUTE format(
            'UPDATE public.%I SET state = $1, "terminalAt" = $2, "resultCode" = ''timezoneChanged''
             WHERE id = $3 AND state = $4 AND "terminalAt" IS NULL AND "attemptCount" = 0
                AND "leaseToken" IS NULL AND "leaseUntil" IS NULL',
            delivery_table
        ) USING planned_state, now_utc, delivery_id, before_state;
        GET DIAGNOSTICS written = ROW_COUNT;
        IF written <> 1 THEN
            RAISE EXCEPTION 'Scheduling follow-up withdrawal did not match its planned delivery';
        END IF;
        IF jsonb_array_length(action->'stateIds') > 0 THEN
            UPDATE public.serverpod_calendar_invitation_response_state
            SET outcome = 'withdrawn', "updatedAt" = greatest("updatedAt", now_utc)
            WHERE id IN (SELECT value::uuid FROM jsonb_array_elements_text(action->'stateIds'))
                AND "latestResponseId" = delivery_id AND outcome = 'queued';
            GET DIAGNOSTICS written = ROW_COUNT;
            IF written <> jsonb_array_length(action->'stateIds') THEN
                RAISE EXCEPTION 'Scheduling follow-up withdrawal did not match its exact current response state';
            END IF;
        END IF;
    END LOOP;
END;
$apply$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_bind_timezone_followup_withdrawal(
    uuid, bigint, bigint, text, uuid, text, text, text
) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_plan_timezone_followups(uuid, bigint, jsonb, jsonb, text[], jsonb) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_plan_timezone_followups(uuid, bigint, jsonb, jsonb, text[]) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_apply_timezone_followup_withdrawals(uuid, bigint, jsonb) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_followup_proof(
    uuid, bigint, bigint, text, uuid, text, text, text, text
) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_check_timezone_followups(uuid, bigint, jsonb, text[]) FROM PUBLIC;

COMMIT;

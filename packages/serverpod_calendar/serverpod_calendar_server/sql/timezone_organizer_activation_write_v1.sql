-- Install after the organizer activation preflight.
BEGIN;

CREATE TABLE IF NOT EXISTS public.serverpod_calendar_timezone_organizer_acceptance_audit (
    delivery_id uuid PRIMARY KEY REFERENCES public.serverpod_calendar_scheduling_delivery (id) ON DELETE CASCADE,
    upgrade_id uuid NOT NULL,
    attempt_id uuid NOT NULL,
    input_digest text NOT NULL CHECK (input_digest ~ '^[0-9a-f]{64}$'),
    audit_digest text NOT NULL CHECK (audit_digest ~ '^[0-9a-f]{64}$'),
    provider_receipt text NOT NULL CHECK (octet_length(provider_receipt) BETWEEN 1 AND 512 AND provider_receipt !~ '[[:cntrl:]]'),
    recorded_at timestamp without time zone NOT NULL
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_organizer_acceptance_audit FROM PUBLIC;

CREATE TABLE IF NOT EXISTS public.serverpod_calendar_timezone_organizer_withdrawal_audit (
    delivery_id uuid PRIMARY KEY REFERENCES public.serverpod_calendar_scheduling_delivery (id) ON DELETE CASCADE,
    upgrade_id uuid NOT NULL,
    input_digest text NOT NULL CHECK (input_digest ~ '^[0-9a-f]{64}$'),
    authority_digest text NOT NULL CHECK (authority_digest ~ '^[0-9a-f]{64}$'),
    handoff_audit_digest text NOT NULL CHECK (handoff_audit_digest ~ '^[0-9a-f]{64}$'),
    recorded_at timestamp without time zone NOT NULL
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_organizer_withdrawal_audit FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_apply_timezone_organizer_plan(
    requested_upgrade uuid, admitted_generation bigint, plan jsonb
) RETURNS void
LANGUAGE plpgsql SET search_path = pg_catalog
AS $write$
DECLARE
    item jsonb;
    write_time timestamp without time zone := (plan->>'writeTime')::timestamp;
    saved_receipt text;
    written integer;
    write_rows integer := 0;
    rewrite_bytes bigint := 0;
BEGIN
    PERFORM id FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 AND mode = 'maintenance' AND "pendingUpgradeId" = requested_upgrade
        AND generation = admitted_generation AND NOT preparation_aborting
    FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Organizer writes require the pending locked activation';
    END IF;
    PERFORM public.serverpod_calendar_check_timezone_activation_write_budget(
        2 + (plan->>'writeRows')::integer, (plan->>'rewriteBytes')::bigint
    );
    FOR item IN SELECT value FROM jsonb_array_elements(plan->'withdrawals')
    LOOP
        UPDATE public.serverpod_calendar_scheduling_delivery AS delivery
        SET state = 'superseded', "resultCode" = 'superseded', "terminalAt" = write_time
        FROM public.serverpod_calendar_timezone_organizer_carry_forward AS stage
        WHERE stage.upgrade_id = requested_upgrade AND stage.scope_id = (item->>'scopeId')::bigint
            AND stage.delivery_id = (item->>'deliveryId')::uuid
            AND stage.carry_digest = decode(item->>'inputDigest', 'hex')
            AND stage.authority_digest = decode(item->>'authorityDigest', 'hex')
            AND delivery.id = stage.delivery_id AND delivery."publicationId" = (item->>'publicationId')::uuid
            AND delivery.state = 'pending' AND delivery."terminalAt" IS NULL
            AND delivery."attemptCount" = 0 AND delivery."leaseFence" = 0
            AND delivery."leaseOwner" IS NULL AND delivery."leaseToken" IS NULL AND delivery."leaseUntil" IS NULL
            AND NOT EXISTS (
                SELECT FROM public.serverpod_calendar_scheduling_attempt AS attempt WHERE attempt."deliveryId" = delivery.id
            ) AND write_time IS NOT NULL;
        GET DIAGNOSTICS written = ROW_COUNT;
        IF written <> 1 THEN
            RAISE EXCEPTION 'Organizer withdrawal write did not match its plan';
        END IF;
        INSERT INTO public.serverpod_calendar_timezone_organizer_withdrawal_audit (
            delivery_id, upgrade_id, input_digest, authority_digest, handoff_audit_digest, recorded_at
        ) VALUES (
            (item->>'deliveryId')::uuid, requested_upgrade, item->>'inputDigest',
            item->>'authorityDigest', item->>'handoffAuditDigest', write_time
        );
        write_rows := write_rows + 2;
        rewrite_bytes := rewrite_bytes + octet_length(jsonb_build_object(
            'state', 'superseded', 'resultCode', 'superseded', 'terminalAt', write_time
        )::text) + octet_length(public.serverpod_calendar_organizer_withdrawal_audit_values(
            requested_upgrade, item, write_time
        )::text);
    END LOOP;

    FOR item IN SELECT value FROM jsonb_array_elements(plan->'accepted')
    LOOP
        UPDATE public.serverpod_calendar_scheduling_delivery AS delivery
        SET state = 'accepted', "resultCode" = 'accepted', "terminalAt" = write_time,
            "leaseOwner" = NULL, "leaseToken" = NULL, "leaseUntil" = NULL
        FROM public.serverpod_calendar_timezone_organizer_transport AS stage
        WHERE stage.upgrade_id = requested_upgrade AND stage.scope_id = (item->>'scopeId')::bigint
            AND stage.delivery_id = (item->>'deliveryId')::uuid AND stage.disposition = 'accepted'
            AND stage.input_digest = item->>'inputDigest' AND stage.audit_digest = item->>'auditDigest'
            AND delivery.id = stage.delivery_id AND delivery."publicationId" = (item->>'publicationId')::uuid
            AND delivery."leaseFence" = (item->>'leaseFence')::bigint AND delivery."terminalAt" IS NULL
            AND write_time IS NOT NULL AND (
                delivery.state = 'pending' AND delivery."leaseUntil" IS NULL
                    AND delivery."leaseToken" IS NULL AND delivery."leaseOwner" IS NULL
                OR delivery.state = 'claimed' AND delivery."leaseUntil" <= clock_timestamp() AT TIME ZONE 'UTC'
                    AND delivery."leaseToken" IS NOT NULL AND delivery."leaseOwner" IS NOT NULL
            )
        RETURNING stage.provider_receipt INTO saved_receipt;
        GET DIAGNOSTICS written = ROW_COUNT;
        IF written <> 1 THEN
            RAISE EXCEPTION 'Organizer acceptance write did not match its plan';
        END IF;
        INSERT INTO public.serverpod_calendar_timezone_organizer_acceptance_audit (
            delivery_id, upgrade_id, attempt_id, input_digest, audit_digest, provider_receipt, recorded_at
        ) VALUES (
            (item->>'deliveryId')::uuid, requested_upgrade, (item->>'attemptId')::uuid,
            item->>'inputDigest', item->>'auditDigest', saved_receipt, write_time
        );
        write_rows := write_rows + 2;
        rewrite_bytes := rewrite_bytes + octet_length(jsonb_build_object(
            'state', 'accepted', 'resultCode', 'accepted', 'terminalAt', write_time,
            'leaseOwner', NULL, 'leaseToken', NULL, 'leaseUntil', NULL
        )::text) + octet_length(public.serverpod_calendar_organizer_acceptance_audit_values(
            requested_upgrade, item, saved_receipt, write_time
        )::text);
    END LOOP;

    FOR item IN SELECT value FROM jsonb_array_elements(plan->'retries')
    LOOP
        UPDATE public.serverpod_calendar_scheduling_delivery AS delivery
        SET state = 'pending', "leaseOwner" = NULL, "leaseToken" = NULL, "leaseUntil" = NULL
        FROM public.serverpod_calendar_timezone_organizer_transport AS stage
        WHERE stage.upgrade_id = requested_upgrade AND stage.scope_id = (item->>'scopeId')::bigint
            AND stage.delivery_id = (item->>'deliveryId')::uuid AND stage.disposition = 'retry'
            AND stage.input_digest = item->>'inputDigest' AND stage.audit_digest = item->>'auditDigest'
            AND delivery.id = stage.delivery_id AND delivery."publicationId" = (item->>'publicationId')::uuid
            AND delivery."leaseFence" = (item->>'leaseFence')::bigint AND delivery."terminalAt" IS NULL
            AND delivery.state = 'claimed' AND delivery."leaseUntil" <= clock_timestamp() AT TIME ZONE 'UTC'
            AND delivery."leaseToken" IS NOT NULL AND delivery."leaseOwner" IS NOT NULL;
        GET DIAGNOSTICS written = ROW_COUNT;
        IF written <> 1 THEN
            RAISE EXCEPTION 'Organizer retry lease write did not match its plan';
        END IF;
        write_rows := write_rows + 1;
        rewrite_bytes := rewrite_bytes + octet_length(jsonb_build_object(
            'state', 'pending', 'leaseOwner', NULL, 'leaseToken', NULL, 'leaseUntil', NULL
        )::text);
    END LOOP;

    FOR item IN SELECT value FROM jsonb_array_elements(plan->'aggregates')
    LOOP
        UPDATE public.serverpod_calendar_scheduling_publication AS publication
        SET "completedAt" = write_time, outcome = item->>'outcome'
        WHERE publication.id = (item->>'publicationId')::uuid AND publication."completedAt" IS NULL
            AND publication.outcome = 'pending' AND write_time IS NOT NULL
            AND EXISTS (
                SELECT FROM public.serverpod_calendar_scheduling_delivery AS sibling
                WHERE sibling."publicationId" = publication.id
                HAVING count(*) = jsonb_array_length(publication.recipients::jsonb)
                    AND bool_and(sibling."terminalAt" IS NOT NULL)
                    AND (CASE WHEN bool_and(sibling.state = 'accepted') THEN 'accepted'
                        WHEN bool_or(sibling.state = 'accepted') THEN 'partial' ELSE 'notAccepted' END) = item->>'outcome'
            );
        GET DIAGNOSTICS written = ROW_COUNT;
        IF written <> 1 THEN
            RAISE EXCEPTION 'Organizer aggregate write did not match its plan';
        END IF;
        write_rows := write_rows + 1;
        rewrite_bytes := rewrite_bytes + octet_length(jsonb_build_object(
            'completedAt', write_time, 'outcome', item->'outcome'
        )::text);
    END LOOP;

    FOR item IN SELECT value FROM jsonb_array_elements(plan->'historical')
    LOOP
        INSERT INTO public.serverpod_calendar_timezone_organizer_history (publication_id, candidate_digest, evidence)
        SELECT publication.id, item #>> '{candidateArtifact,sha256}', item
        FROM public.serverpod_calendar_scheduling_publication AS publication
        WHERE publication.id = (item->>'publicationId')::uuid AND publication.outcome <> 'pending'
            AND (
                item->'terminalOriginal' = 'true'::jsonb
                    AND publication."completedAt" = (item->>'completedAt')::timestamp
                    AND NOT EXISTS (
                        SELECT FROM public.serverpod_calendar_scheduling_delivery AS sibling
                        WHERE sibling."publicationId" = publication.id AND sibling."terminalAt" IS NULL
                    )
                OR item->'terminalOriginal' = 'false'::jsonb
                    AND publication."completedAt" = write_time
                    AND EXISTS (
                        SELECT FROM public.serverpod_calendar_timezone_organizer_withdrawal_audit AS audit
                        WHERE audit.delivery_id = (item->>'deliveryId')::uuid AND audit.upgrade_id = requested_upgrade
                    )
            );
        GET DIAGNOSTICS written = ROW_COUNT;
        IF written <> 1 THEN
            RAISE EXCEPTION 'Historical organizer checkpoint did not match the committed withdrawals';
        END IF;
        write_rows := write_rows + 1;
        rewrite_bytes := rewrite_bytes + octet_length(item::text) + 80;
    END LOOP;

    IF write_rows IS DISTINCT FROM (plan->>'writeRows')::integer
        OR rewrite_bytes IS DISTINCT FROM (plan->>'rewriteBytes')::bigint THEN
        RAISE EXCEPTION 'Organizer writes differ from their activation plan';
    END IF;
END;
$write$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_apply_timezone_organizer_plan(uuid, bigint, jsonb) FROM PUBLIC;

COMMIT;

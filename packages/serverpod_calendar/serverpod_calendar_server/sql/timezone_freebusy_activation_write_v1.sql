-- Install after the combined free/busy preflight. Use only inside the
-- owner activation transaction, with the locked plan produced by that preflight.
BEGIN;

CREATE TABLE IF NOT EXISTS public.serverpod_calendar_timezone_freebusy_withdrawal_audit (
    delivery_id uuid PRIMARY KEY REFERENCES public.serverpod_calendar_fb_delivery (id) ON DELETE CASCADE,
    upgrade_id uuid NOT NULL,
    reason text NOT NULL CHECK (reason = 'timezoneSnapshotChanged'),
    recorded_at timestamp without time zone NOT NULL,
    input_digest text NOT NULL CHECK (input_digest ~ '^[0-9a-f]{64}$'),
    authority_digest text NOT NULL CHECK (authority_digest ~ '^[0-9a-f]{64}$'),
    handoff_audit_digest text NOT NULL CHECK (handoff_audit_digest ~ '^[0-9a-f]{64}$')
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_freebusy_withdrawal_audit FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_apply_timezone_freebusy_plan(
    requested_upgrade uuid, admitted_generation bigint, plan jsonb
) RETURNS void
LANGUAGE plpgsql SET search_path = pg_catalog
AS $apply$
DECLARE
    item jsonb;
    written integer;
    write_rows integer := 0;
    write_bytes bigint := 0;
    write_time timestamp without time zone := (plan->>'writeTime')::timestamp;
    receipt text;
    target_identity text;
BEGIN
    PERFORM id FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 AND mode = 'maintenance' AND "pendingUpgradeId" = requested_upgrade
        AND generation = admitted_generation AND NOT preparation_aborting
    FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Free/busy writes require the pending locked activation';
    END IF;
    PERFORM public.serverpod_calendar_check_timezone_activation_write_budget(
        2 + (plan->>'writeRows')::integer, (plan->>'rewriteBytes')::bigint
    );

    FOR item IN SELECT value FROM jsonb_array_elements(plan->'acceptedDeliveries')
    LOOP
        UPDATE public.serverpod_calendar_fb_delivery AS delivery
        SET state = 'accepted', "terminalAt" = write_time, "providerReceipt" = saved.provider_receipt,
            "leaseOwner" = NULL, "leaseToken" = NULL, "leaseUntil" = NULL
        FROM public.serverpod_calendar_timezone_freebusy_acceptance AS saved
        WHERE saved.upgrade_id = requested_upgrade AND saved.scope_id = (item->>'scopeId')::bigint
            AND saved.delivery_id = (item->>'deliveryId')::uuid
            AND saved.input_digest = decode(item->>'inputDigest', 'hex')
            AND delivery.id = saved.delivery_id AND delivery."commandId" = (item->>'commandId')::uuid
            AND delivery."leaseFence" = (item->>'leaseFence')::bigint AND delivery."terminalAt" IS NULL
            AND delivery.state IN ('submitting', 'queued') AND delivery."providerReceipt" IS NULL
            AND write_time IS NOT NULL
        RETURNING delivery."providerReceipt" INTO receipt;
        GET DIAGNOSTICS written = ROW_COUNT;
        IF written <> 1 THEN
            RAISE EXCEPTION 'Free/busy accepted delivery write did not match its plan';
        END IF;
        write_rows := write_rows + written;
        write_bytes := write_bytes + octet_length(jsonb_build_object(
            'state', 'accepted', 'terminalAt', write_time, 'providerReceipt', receipt,
            'leaseOwner', NULL, 'leaseToken', NULL, 'leaseUntil', NULL
        )::text);
    END LOOP;

    FOR item IN SELECT value FROM jsonb_array_elements(plan->'retryRewrites')
    LOOP
        UPDATE public.serverpod_calendar_fb_delivery AS delivery
        SET state = 'queued', "leaseOwner" = NULL, "leaseToken" = NULL, "leaseUntil" = NULL
        FROM public.serverpod_calendar_timezone_freebusy_nonacceptance AS saved
        WHERE saved.upgrade_id = requested_upgrade AND saved.scope_id = (item->>'scopeId')::bigint
            AND saved.delivery_id = (item->>'deliveryId')::uuid
            AND saved.input_digest = decode(item->>'inputDigest', 'hex')
            AND delivery.id = saved.delivery_id AND delivery."commandId" = (item->>'commandId')::uuid
            AND delivery."leaseFence" = (item->>'leaseFence')::bigint AND delivery."terminalAt" IS NULL
            AND delivery.state = 'submitting'
            AND delivery."leaseUntil" <= clock_timestamp() AT TIME ZONE 'UTC';
        GET DIAGNOSTICS written = ROW_COUNT;
        IF written <> 1 THEN
            RAISE EXCEPTION 'Free/busy retry lease write did not match its plan';
        END IF;
        write_rows := write_rows + written;
        write_bytes := write_bytes + octet_length(jsonb_build_object(
            'state', 'queued', 'leaseOwner', NULL, 'leaseToken', NULL, 'leaseUntil', NULL
        )::text);
    END LOOP;

    FOR item IN SELECT value FROM jsonb_array_elements(plan->'withdrawals')
    LOOP
        UPDATE public.serverpod_calendar_fb_delivery AS delivery
        SET state = 'withdrawn', "terminalAt" = write_time
        WHERE id = (item->>'deliveryId')::uuid AND "commandId" = (item->>'commandId')::uuid
            AND state = 'queued' AND "terminalAt" IS NULL AND "providerReceipt" IS NULL
            AND "attemptCount" = 0 AND "leaseFence" = 0
            AND "leaseOwner" IS NULL AND "leaseToken" IS NULL AND "leaseUntil" IS NULL
            AND write_time IS NOT NULL;
        GET DIAGNOSTICS written = ROW_COUNT;
        IF written <> 1 THEN
            RAISE EXCEPTION 'Free/busy withdrawal did not match its queued delivery plan';
        END IF;
        INSERT INTO public.serverpod_calendar_timezone_freebusy_withdrawal_audit (
            delivery_id, upgrade_id, reason, recorded_at, input_digest, authority_digest, handoff_audit_digest
        ) VALUES (
            (item->>'deliveryId')::uuid, requested_upgrade, 'timezoneSnapshotChanged', write_time,
            item->>'carryForwardDigest', item->>'hostAuthorityDigest', item->>'withdrawalAuditDigest'
        );
        write_rows := write_rows + 2;
        write_bytes := write_bytes + octet_length(jsonb_build_object('state', 'withdrawn', 'terminalAt', write_time)::text)
            + octet_length(jsonb_build_object(
                'deliveryId', item->'deliveryId', 'upgradeId', requested_upgrade,
                'reason', 'timezoneSnapshotChanged', 'recordedAt', write_time,
                'inputDigest', item->'carryForwardDigest', 'authorityDigest', item->'hostAuthorityDigest',
                'handoffAuditDigest', item->'withdrawalAuditDigest'
            )::text);
    END LOOP;

    FOR item IN SELECT value FROM jsonb_array_elements(plan->'terminalCommands')
    LOOP
        UPDATE public.serverpod_calendar_fb_command AS command
        SET "terminalAt" = write_time
        FROM public.serverpod_calendar_scope AS scope
        WHERE scope.id = (item->>'scopeId')::bigint AND command."scopeKey" = scope."scopeKey"
            AND command.id = (item->>'commandId')::uuid AND command."terminalAt" IS NULL
            AND command."scrubbedAt" IS NULL AND write_time IS NOT NULL
            AND NOT EXISTS (
                SELECT FROM public.serverpod_calendar_fb_delivery AS sibling
                WHERE sibling."commandId" = command.id AND sibling."terminalAt" IS NULL
            );
        GET DIAGNOSTICS written = ROW_COUNT;
        IF written <> 1 THEN
            RAISE EXCEPTION 'Free/busy terminal command write did not match its plan';
        END IF;
        write_rows := write_rows + written;
        write_bytes := write_bytes + octet_length(jsonb_build_object('terminalAt', write_time)::text);
    END LOOP;

    FOR item IN SELECT value FROM jsonb_array_elements(plan->'commandRewrites')
    LOOP
        UPDATE public.serverpod_calendar_fb_command AS command
        SET "timezoneIdentity" = saved.target_identity
        FROM public.serverpod_calendar_timezone_freebusy_command_binding AS saved
        WHERE saved.upgrade_id = requested_upgrade AND saved.scope_id = (item->>'scopeId')::bigint
            AND command.id = saved.command_id AND command.id = (item->>'commandId')::uuid
            AND command."timezoneIdentity" = saved.old_identity AND saved.old_identity = item->>'oldIdentity'
            AND saved.target_identity = item->>'targetIdentity' AND command."terminalAt" IS NULL
            AND command."scrubbedAt" IS NULL AND EXISTS (
                SELECT FROM public.serverpod_calendar_fb_delivery AS sibling
                WHERE sibling."commandId" = command.id AND sibling."terminalAt" IS NULL
            )
        RETURNING command."timezoneIdentity" INTO target_identity;
        GET DIAGNOSTICS written = ROW_COUNT;
        IF written <> 1 THEN
            RAISE EXCEPTION 'Free/busy command identity write did not match its plan';
        END IF;
        write_rows := write_rows + written;
        write_bytes := write_bytes + octet_length(target_identity);
    END LOOP;

    IF write_rows IS DISTINCT FROM (plan->>'writeRows')::integer
        OR write_bytes IS DISTINCT FROM (plan->>'rewriteBytes')::bigint THEN
        RAISE EXCEPTION 'Free/busy activation writes exceeded or differed from their plan';
    END IF;
END;
$apply$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_apply_timezone_freebusy_plan(uuid, bigint, jsonb) FROM PUBLIC;

COMMIT;

-- Apply once as schema owner after timezone_scope_preparation_v1.sql.
BEGIN;

CREATE OR REPLACE VIEW public.serverpod_calendar_timezone_delivery_sources AS
    SELECT 'organizerScheduling'::text AS family, d.id,
        d."scopeKey" AS scope_key,
        d.state AS state, d."attemptCount" AS attempts,
        d."leaseFence" AS lease_fence,
        (d."leaseUntil" IS NOT NULL OR d."leaseOwner" IS NOT NULL OR d."leaseToken" IS NOT NULL) AS has_claim, d."leaseUntil" AS lease_until,
        d."terminalAt" AS terminal_at, NULL::timestamp AS expires_at,
        false AS has_receipt
    FROM public.serverpod_calendar_scheduling_delivery AS d
    UNION ALL
    SELECT 'organizerAdd'::text AS family, d.id,
        d."scopeKey" AS scope_key,
        d.state AS state, d."attemptCount" AS attempts,
        NULL::bigint AS lease_fence,
        (d."leaseUntil" IS NOT NULL OR d."leaseToken" IS NOT NULL) AS has_claim, d."leaseUntil" AS lease_until,
        d."terminalAt" AS terminal_at, d."expiresAt" AS expires_at,
        false AS has_receipt
    FROM public.serverpod_calendar_organizer_add_delivery AS d
    UNION ALL
    SELECT 'organizerRefresh'::text AS family, d.id,
        d."scopeKey" AS scope_key,
        d.state AS state, d."attemptCount" AS attempts,
        NULL::bigint AS lease_fence,
        (d."leaseUntil" IS NOT NULL OR d."leaseToken" IS NOT NULL) AS has_claim, d."leaseUntil" AS lease_until,
        d."terminalAt" AS terminal_at, d."expiresAt" AS expires_at,
        false AS has_receipt
    FROM public.serverpod_calendar_refresh_resend AS d
    UNION ALL
    SELECT 'organizerCounterDecline'::text AS family, d.id,
        d."scopeKey" AS scope_key,
        d.state AS state, d."attemptCount" AS attempts,
        NULL::bigint AS lease_fence,
        (d."leaseUntil" IS NOT NULL OR d."leaseToken" IS NOT NULL) AS has_claim, d."leaseUntil" AS lease_until,
        d."terminalAt" AS terminal_at, d."expiresAt" AS expires_at,
        false AS has_receipt
    FROM public.serverpod_calendar_counter_decline AS d
    UNION ALL
    SELECT 'attendeeResponse'::text AS family, d.id,
        d."scopeKey" AS scope_key,
        d.state AS state, d."attemptCount" AS attempts,
        d."leaseFence" AS lease_fence,
        (d."leaseUntil" IS NOT NULL OR d."leaseOwner" IS NOT NULL OR d."leaseToken" IS NOT NULL) AS has_claim, d."leaseUntil" AS lease_until,
        d."terminalAt" AS terminal_at, d."expiresAt" AS expires_at,
        false AS has_receipt
    FROM public.serverpod_calendar_invitation_response AS d
    UNION ALL
    SELECT 'attendeeSuffixResponse'::text AS family, d.id,
        d."scopeKey" AS scope_key,
        d.state AS state, d."attemptCount" AS attempts,
        d."leaseFence" AS lease_fence,
        (d."leaseUntil" IS NOT NULL OR d."leaseOwner" IS NOT NULL OR d."leaseToken" IS NOT NULL) AS has_claim, d."leaseUntil" AS lease_until,
        d."terminalAt" AS terminal_at, d."expiresAt" AS expires_at,
        false AS has_receipt
    FROM public.calendar_inv_suffix_response AS d
    UNION ALL
    SELECT 'attendeeRefresh'::text AS family, d.id,
        d."scopeKey" AS scope_key,
        d.state AS state, d."attemptCount" AS attempts,
        NULL::bigint AS lease_fence,
        (d."leaseUntil" IS NOT NULL OR d."leaseToken" IS NOT NULL) AS has_claim, d."leaseUntil" AS lease_until,
        d."terminalAt" AS terminal_at, d."expiresAt" AS expires_at,
        false AS has_receipt
    FROM public.serverpod_calendar_attendee_refresh AS d
    UNION ALL
    SELECT 'attendeeCounter'::text AS family, d.id,
        d."scopeKey" AS scope_key,
        d.state AS state, d."attemptCount" AS attempts,
        NULL::bigint AS lease_fence,
        (d."leaseUntil" IS NOT NULL OR d."leaseToken" IS NOT NULL) AS has_claim, d."leaseUntil" AS lease_until,
        d."terminalAt" AS terminal_at, d."expiresAt" AS expires_at,
        false AS has_receipt
    FROM public.serverpod_calendar_attendee_counter AS d
    UNION ALL
    SELECT 'freeBusy'::text AS family, d.id,
        d."scopeKey" AS scope_key,
        d.state AS state, d."attemptCount" AS attempts,
        d."leaseFence" AS lease_fence,
        (d."leaseUntil" IS NOT NULL OR d."leaseOwner" IS NOT NULL OR d."leaseToken" IS NOT NULL) AS has_claim, d."leaseUntil" AS lease_until,
        d."terminalAt" AS terminal_at, d."expiresAt" AS expires_at,
        d."providerReceipt" IS NOT NULL AS has_receipt
    FROM public.serverpod_calendar_fb_delivery AS d
    UNION ALL
    SELECT 'alarmPlan'::text AS family, d.id,
        d."scopeKey" AS scope_key,
        d.status AS state, NULL::bigint AS attempts,
        d."leaseFence" AS lease_fence,
        (d."leaseUntil" IS NOT NULL OR d."leaseOwner" IS NOT NULL) AS has_claim, d."leaseUntil" AS lease_until,
        NULL::timestamp AS terminal_at, NULL::timestamp AS expires_at,
        false AS has_receipt
    FROM public.serverpod_calendar_alarm_plan AS d
    UNION ALL
    SELECT 'alarmFiring'::text AS family, d.id,
        alarm."scopeKey" AS scope_key,
        d.state AS state, d."attemptCount" AS attempts,
        d."leaseFence" AS lease_fence,
        (d."leaseUntil" IS NOT NULL OR d."leaseOwner" IS NOT NULL) AS has_claim, d."leaseUntil" AS lease_until,
        d."terminalAt" AS terminal_at, d."expiresAt" AS expires_at,
        d."acceptedAt" IS NOT NULL AS has_receipt
    FROM public.serverpod_calendar_alarm_firing AS d JOIN public.serverpod_calendar_alarm AS alarm ON alarm.id = d."alarmId";

REVOKE ALL ON TABLE public.serverpod_calendar_timezone_delivery_sources FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_timezone_delivery_families()
RETURNS text[]
LANGUAGE sql IMMUTABLE
SET search_path = pg_catalog
AS $families$
    SELECT ARRAY[
        'organizerScheduling', 'organizerAdd', 'organizerRefresh', 'organizerCounterDecline',
        'attendeeResponse', 'attendeeSuffixResponse', 'attendeeRefresh', 'attendeeCounter',
        'freeBusy', 'alarmPlan', 'alarmFiring'
    ]::text[];
$families$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_timezone_delivery_families() FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_require_terminal_subject_freebusy(
    requested_scope_key text DEFAULT NULL
) RETURNS void
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $subject$
BEGIN
    IF EXISTS (
        SELECT FROM public.serverpod_calendar_fb_command AS command
        LEFT JOIN public.serverpod_calendar_fb_delivery AS delivery
            ON delivery."commandId" = command.id
        WHERE (requested_scope_key IS NULL OR command."scopeKey" = requested_scope_key)
            AND (command.action = 'publishSubject'
                 OR to_jsonb(command)->>'subjectBindingRef' IS NOT NULL)
            AND (command.action <> 'publishSubject'
                 OR command.method <> 'publish'
                 OR command."calendarId" IS NOT NULL
                 OR command."sourceId" IS NOT NULL
                 OR CASE WHEN command."scrubbedAt" IS NULL THEN
                     to_jsonb(command)->>'subjectBindingRef' IS NULL
                     OR (command.arguments::jsonb->>'kind') IS DISTINCT FROM 'publishSubject'
                     OR (command.arguments::jsonb->'version') IS DISTINCT FROM '1'::jsonb
                     OR (command.arguments::jsonb->'subjectMailbox'->>'binding')
                        IS DISTINCT FROM (to_jsonb(command)->>'subjectBindingRef')
                 ELSE command.arguments IS NOT NULL END
                 OR delivery.id IS NULL
                 OR command."terminalAt" IS NULL
                 OR delivery."terminalAt" IS NULL
                 OR delivery."leaseToken" IS NOT NULL
                 OR delivery."leaseOwner" IS NOT NULL
                 OR delivery."leaseUntil" IS NOT NULL
                 OR (delivery.state <> 'accepted' AND EXISTS (
                     SELECT FROM public.serverpod_calendar_fb_attempt AS attempt
                     WHERE attempt."deliveryId" = delivery.id
                         AND attempt."reasonCode" IS DISTINCT FROM 'subjectHandoffVerified'
                         AND (attempt."finishedAt" IS NULL
                              OR attempt.outcome IS NULL
                              OR attempt.outcome IN ('uncertain', 'superseded'))
                 )))
    ) THEN
        RAISE EXCEPTION 'Subject free/busy publication has unresolved delivery work';
    END IF;
END;
$subject$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_require_terminal_subject_freebusy(text) FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_delivery_inventory(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_family text, after_delivery uuid DEFAULT NULL, page_size integer DEFAULT 64,
    requested_delivery uuid DEFAULT NULL
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    activation public.serverpod_calendar_timezone_activation%ROWTYPE;
    prep public.serverpod_calendar_timezone_scope_preparation%ROWTYPE;
    captured_scope_key text;
    source record;
    projection jsonb;
    items jsonb := '[]'::jsonb;
    classification text;
    active_states text[];
    terminal_states text[];
    last_delivery uuid;
    next_after uuid;
BEGIN
    IF requested_upgrade IS NULL OR requested_scope IS NULL OR requested_scope <= 0
        OR page_size IS NULL OR page_size NOT BETWEEN 1 AND 64 OR requested_family IS NULL
        OR (requested_delivery IS NOT NULL AND (after_delivery IS NOT NULL OR page_size <> 1))
        OR NOT (requested_family = ANY(public.serverpod_calendar_timezone_delivery_families()))
    THEN
        RAISE EXCEPTION 'Invalid timezone delivery inventory parameters';
    END IF;
    SELECT * INTO activation
    FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR SHARE;
    IF NOT FOUND OR activation.mode <> 'maintenance' OR activation.preparation_aborting
        OR activation.generation IS DISTINCT FROM admitted_generation
        OR activation."pendingUpgradeId" IS DISTINCT FROM requested_upgrade
        OR activation."candidateCalculationProfile" IS DISTINCT FROM activation."activeCalculationProfile"
    THEN
        RAISE EXCEPTION 'Timezone delivery inventory requires the matching closed activation gate';
    END IF;
    SELECT * INTO prep FROM public.serverpod_calendar_timezone_scope_preparation
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Timezone delivery inventory requires a captured scope';
    END IF;
    SELECT "scopeKey" INTO captured_scope_key FROM public.serverpod_calendar_scope
    WHERE id = requested_scope AND revision = prep.captured_revision FOR SHARE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Timezone delivery inventory scope revision changed';
    END IF;
    IF after_delivery IS NOT NULL AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_delivery_sources AS work
        WHERE work.scope_key = captured_scope_key AND work.family = requested_family AND work.id = after_delivery
    ) THEN
        RAISE EXCEPTION 'Timezone delivery inventory cursor does not belong to this family and scope';
    END IF;

    CASE
        WHEN requested_family = 'alarmPlan' THEN
            active_states := ARRAY['pending', 'ready', 'needsAttention', 'unavailable'];
            terminal_states := ARRAY[]::text[];
        WHEN requested_family = 'alarmFiring' THEN
            active_states := ARRAY['pending'];
            terminal_states := ARRAY['accepted', 'expired', 'suppressed'];
        WHEN requested_family = 'freeBusy' THEN
            active_states := ARRAY['queued', 'submitting', 'uncertain', 'unavailable'];
            terminal_states := ARRAY['accepted', 'failed', 'expired', 'superseded', 'withdrawn'];
        WHEN requested_family IN ('attendeeResponse', 'attendeeSuffixResponse', 'attendeeRefresh', 'attendeeCounter') THEN
            active_states := ARRAY['queued', 'retrying', 'claimed'];
            terminal_states := ARRAY['accepted', 'withdrawn', 'expired', 'failed'];
        ELSE
            active_states := ARRAY['pending', 'claimed'];
            terminal_states := ARRAY['accepted', 'failed', 'expired', 'superseded', 'blocked'];
    END CASE;

    IF requested_family = 'freeBusy' THEN
        PERFORM public.serverpod_calendar_require_terminal_subject_freebusy(captured_scope_key);
    END IF;

    FOR source IN
        SELECT work.* FROM public.serverpod_calendar_timezone_delivery_sources AS work
        WHERE work.scope_key = captured_scope_key AND work.family = requested_family
            AND (after_delivery IS NULL OR work.id > after_delivery)
            AND (requested_delivery IS NULL OR work.id = requested_delivery)
        ORDER BY work.id LIMIT page_size + 1
    LOOP
        IF jsonb_array_length(items) = page_size THEN
            next_after := last_delivery;
            EXIT;
        END IF;
        classification := CASE
            WHEN (source.state = ANY(active_states || terminal_states)) IS NOT TRUE THEN 'unknownState'
            WHEN requested_family = 'alarmPlan' THEN CASE
                WHEN source.has_claim THEN 'claimRequiresReview'
                ELSE 'alarmPlanRequiresProof' END
            WHEN source.state = ANY(terminal_states) THEN
                CASE WHEN source.has_claim THEN 'claimRequiresReview' ELSE 'terminal' END
            WHEN source.state = 'uncertain' THEN 'claimRequiresReview'
            WHEN source.terminal_at IS NOT NULL OR source.has_receipt THEN 'inconsistentState'
            WHEN source.has_claim OR source.state IN ('claimed', 'submitting') OR source.attempts > 0
                THEN 'claimRequiresReview'
            ELSE 'pendingRequiresProof'
        END;
        projection := jsonb_build_object(
            'deliveryId', source.id, 'family', requested_family,
            'state', CASE WHEN classification = 'unknownState' THEN NULL ELSE source.state END,
            'classification', classification, 'attemptCount', source.attempts,
            'leaseFence', source.lease_fence, 'hasClaim', source.has_claim,
            'hasReceipt', source.has_receipt, 'leaseUntil', source.lease_until,
            'terminalAt', source.terminal_at, 'expiresAt', source.expires_at
        );
        items := items || jsonb_build_array(projection || jsonb_build_object(
            'inputDigest', encode(sha256(convert_to(projection::text, 'UTF8')), 'hex')
        ));
        last_delivery := source.id;
    END LOOP;

    RETURN jsonb_build_object(
        'upgradeId', requested_upgrade, 'generation', admitted_generation, 'scopeId', requested_scope,
        'scopeRevision', prep.captured_revision, 'preparationRevision', activation.preparation_revision,
        'currentArtifact', jsonb_build_object('iana', activation."activeIanaRelease",
                                             'sha256', activation."activeArtifactDigest"),
        'candidateArtifact', jsonb_build_object('iana', activation."candidateIanaRelease",
                                               'sha256', activation."candidateArtifactDigest"),
        'profile', activation."activeCalculationProfile", 'family', requested_family,
        'afterDelivery', after_delivery, 'nextAfter', next_after, 'items', items
    );
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_delivery_inventory(uuid, bigint, bigint, text, uuid, integer, uuid)
FROM PUBLIC;

COMMIT;

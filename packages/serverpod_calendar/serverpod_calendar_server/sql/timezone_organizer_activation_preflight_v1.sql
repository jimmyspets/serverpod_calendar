-- Install after the organizer transport and source stages and final activation guards.
BEGIN;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_organizer_acceptance_audit_values(
    requested_upgrade uuid, item jsonb, receipt text, write_time timestamp without time zone
) RETURNS jsonb
LANGUAGE sql IMMUTABLE SET search_path = pg_catalog
AS $values$
    SELECT jsonb_build_object(
        'upgradeId', requested_upgrade, 'deliveryId', item->'deliveryId', 'attemptId', item->'attemptId',
        'inputDigest', item->'inputDigest', 'auditDigest', item->'auditDigest',
        'receipt', receipt, 'recordedAt', write_time
    );
$values$;
REVOKE ALL ON FUNCTION public.serverpod_calendar_organizer_acceptance_audit_values(uuid, jsonb, text, timestamp) FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_organizer_withdrawal_audit_values(
    requested_upgrade uuid, item jsonb, write_time timestamp without time zone
) RETURNS jsonb
LANGUAGE sql IMMUTABLE SET search_path = pg_catalog
AS $values$
    SELECT jsonb_build_object(
        'upgradeId', requested_upgrade, 'deliveryId', item->'deliveryId',
        'inputDigest', item->'inputDigest', 'authorityDigest', item->'authorityDigest',
        'handoffAuditDigest', item->'handoffAuditDigest', 'recordedAt', write_time
    );
$values$;
REVOKE ALL ON FUNCTION public.serverpod_calendar_organizer_withdrawal_audit_values(uuid, jsonb, timestamp) FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_plan_timezone_organizer_activation(
    requested_upgrade uuid, admitted_generation bigint, expected_preparation_revision bigint,
    current_release text, current_digest text, current_profile bigint,
    candidate_release text, candidate_digest text, candidate_profile bigint,
    authorized_deliveries jsonb, terminal_history jsonb DEFAULT '{}'::jsonb
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $preflight$
DECLARE
    scope_checkpoint record;
    checked record;
    authority jsonb;
    transport jsonb;
    publication public.serverpod_calendar_scheduling_publication%ROWTYPE;
    sibling public.serverpod_calendar_scheduling_delivery%ROWTYPE;
    roster text[];
    seen text[];
    checked_publications uuid[] := ARRAY[]::uuid[];
    checked_count integer := 0;
    write_rows integer := 0;
    rewrite_bytes bigint := 0;
    write_time timestamp without time zone;
    retry_limit integer;
    pending_count integer;
    accepted_count integer;
    final_outcome text;
    provider_receipt text;
    accepted jsonb := '[]'::jsonb;
    retries jsonb := '[]'::jsonb;
    withdrawals jsonb := '[]'::jsonb;
    withdrawal jsonb;
    historical jsonb := '[]'::jsonb;
    history_item jsonb;
    archived jsonb;
    terminal_entry record;
    terminal_scope bigint;
    terminal_publications uuid[] := ARRAY[]::uuid[];
    withdrawn_publications uuid[] := ARRAY[]::uuid[];
    aggregates jsonb := '[]'::jsonb;
    changed_scopes bigint[];
BEGIN
    IF jsonb_typeof(authorized_deliveries) IS DISTINCT FROM 'object'
        OR octet_length(authorized_deliveries::text) > 8388608
        OR jsonb_typeof(terminal_history) IS DISTINCT FROM 'object'
        OR octet_length(terminal_history::text) > 8388608 THEN
        RAISE EXCEPTION 'Invalid organizer activation authority inputs';
    END IF;
    PERFORM public.serverpod_calendar_lock_timezone_activation_inputs(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile,
        candidate_release, candidate_digest, candidate_profile
    );
    write_time := clock_timestamp() AT TIME ZONE 'UTC';

    FOR scope_checkpoint IN
        SELECT prep.scope_id, checkpoint.inventory_complete, checkpoint.review_required
        FROM public.serverpod_calendar_timezone_scope_preparation AS prep
        LEFT JOIN public.serverpod_calendar_timezone_delivery_checkpoint AS checkpoint
            ON checkpoint.upgrade_id = prep.upgrade_id AND checkpoint.scope_id = prep.scope_id
                AND checkpoint.family = 'organizerScheduling'
        WHERE prep.upgrade_id = requested_upgrade ORDER BY prep.scope_id
    LOOP
        IF scope_checkpoint.inventory_complete IS NOT TRUE OR scope_checkpoint.review_required IS DISTINCT FROM (
            SELECT count(*) FROM public.serverpod_calendar_timezone_delivery_work AS work
            WHERE work.upgrade_id = requested_upgrade AND work.scope_id = scope_checkpoint.scope_id
                AND work.family = 'organizerScheduling'
        ) THEN
            RAISE EXCEPTION 'Organizer activation requires complete delivery inventory';
        END IF;
    END LOOP;

    FOR checked IN
        SELECT work.scope_id, work.delivery_id, work.classification
        FROM public.serverpod_calendar_timezone_delivery_work AS work
        WHERE work.upgrade_id = requested_upgrade AND work.family = 'organizerScheduling'
        ORDER BY work.scope_id, work.delivery_id
    LOOP
        authority := authorized_deliveries->(checked.delivery_id::text);
        IF checked.classification = 'pendingRequiresProof' AND jsonb_typeof(authority) = 'object' THEN
            IF ((authority->>'withdrawalAuditDigest') ~ '^[0-9a-f]{64}$'
                AND (authority->>'authorityDigest') ~ '^[0-9a-f]{64}$') IS NOT TRUE
                OR authority - ARRAY['withdrawalAuditDigest', 'authorityDigest', 'historicalCheckpoint'] <> '{}'::jsonb THEN
                RAISE EXCEPTION 'Invalid organizer withdrawal activation authority';
            END IF;
            withdrawal := public.serverpod_calendar_read_timezone_organizer_withdrawal(
                requested_upgrade, admitted_generation, checked.scope_id, checked.delivery_id,
                authority->>'withdrawalAuditDigest'
            );
            IF NOT EXISTS (
                SELECT FROM public.serverpod_calendar_timezone_organizer_carry_forward AS stage
                WHERE stage.upgrade_id = requested_upgrade AND stage.scope_id = checked.scope_id
                    AND stage.delivery_id = checked.delivery_id
                    AND stage.carry_digest = decode(withdrawal->>'inputDigest', 'hex')
                    AND stage.authority_digest = decode(authority->>'authorityDigest', 'hex')
            ) THEN
                RAISE EXCEPTION 'Organizer withdrawal requires a current disposition and authority binding';
            END IF;
            withdrawal := withdrawal || jsonb_build_object('authorityDigest', authority->'authorityDigest');
            withdrawals := withdrawals || jsonb_build_array(withdrawal);
            IF authority ? 'historicalCheckpoint' THEN
                history_item := public.serverpod_calendar_check_timezone_organizer_history(
                    requested_upgrade, admitted_generation, checked.scope_id, checked.delivery_id,
                    authority->'historicalCheckpoint', false
                );
                IF historical @> jsonb_build_array(jsonb_build_object('publicationId', history_item->'publicationId')) THEN
                    RAISE EXCEPTION 'Organizer activation requires one historical checkpoint per publication';
                END IF;
                historical := historical || jsonb_build_array(history_item);
                write_rows := write_rows + 1;
                rewrite_bytes := rewrite_bytes + octet_length(history_item::text) + 80;
            END IF;

            write_rows := write_rows + 2;
            rewrite_bytes := rewrite_bytes + octet_length(jsonb_build_object(
                'state', 'superseded', 'resultCode', 'superseded', 'terminalAt', write_time
            )::text) + octet_length(public.serverpod_calendar_organizer_withdrawal_audit_values(
                requested_upgrade, withdrawal, write_time
            )::text);
            PERFORM public.serverpod_calendar_check_timezone_activation_write_budget(2 + write_rows, rewrite_bytes);
            IF NOT ((withdrawal->>'publicationId')::uuid = ANY(withdrawn_publications)) THEN
                withdrawn_publications := array_append(withdrawn_publications, (withdrawal->>'publicationId')::uuid);
            END IF;
        ELSIF checked.classification = 'pendingRequiresProof' THEN
            IF jsonb_typeof(authority) IS DISTINCT FROM 'string' THEN
                RAISE EXCEPTION 'Organizer activation requires exact staged delivery coverage';
            END IF;
            PERFORM public.serverpod_calendar_check_timezone_organizer_carry_forward(
                requested_upgrade, admitted_generation, checked.scope_id, checked.delivery_id,
                authorized_deliveries->>(checked.delivery_id::text)
            );
        ELSIF checked.classification = 'claimRequiresReview' AND jsonb_typeof(authority) = 'object' THEN
            retry_limit := NULL;
            IF authority ? 'retryLimit' THEN
                IF (jsonb_typeof(authority->'retryLimit') = 'number'
                    AND (authority->>'retryLimit') ~ '^([1-9]|[12][0-9]|3[012])$'
                    AND (authority->>'authorityDigest') ~ '^[0-9a-f]{64}$') IS NOT TRUE
                    OR authority - ARRAY['auditDigest', 'authorityDigest', 'retryLimit'] <> '{}'::jsonb THEN
                    RAISE EXCEPTION 'Invalid organizer retry activation authority';
                END IF;
                retry_limit := (authority->>'retryLimit')::integer;
            ELSIF authority - 'auditDigest' <> '{}'::jsonb THEN
                RAISE EXCEPTION 'Invalid organizer acceptance activation authority';
            END IF;
            IF ((authority->>'auditDigest') ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
                RAISE EXCEPTION 'Invalid organizer transport activation audit';
            END IF;
            transport := public.serverpod_calendar_check_timezone_organizer_transport(
                requested_upgrade, admitted_generation, checked.scope_id, checked.delivery_id,
                authority->>'auditDigest', retry_limit
            );
            IF retry_limit IS NOT NULL THEN
                PERFORM public.serverpod_calendar_check_timezone_organizer_carry_forward(
                    requested_upgrade, admitted_generation, checked.scope_id, checked.delivery_id,
                    authority->>'authorityDigest', retry_limit, authority->>'auditDigest'
                );
                IF transport->'requiresLeaseReset' = 'true'::jsonb THEN
                    retries := retries || jsonb_build_array(transport);
                    write_rows := write_rows + 1;
                    rewrite_bytes := rewrite_bytes + octet_length(jsonb_build_object(
                        'state', 'pending', 'leaseOwner', NULL, 'leaseToken', NULL, 'leaseUntil', NULL
                    )::text);
                END IF;
            ELSE
                SELECT saved.provider_receipt INTO STRICT provider_receipt
                FROM public.serverpod_calendar_timezone_organizer_transport AS saved
                WHERE saved.upgrade_id = requested_upgrade AND saved.scope_id = checked.scope_id
                    AND saved.delivery_id = checked.delivery_id;
                accepted := accepted || jsonb_build_array(transport);
                write_rows := write_rows + 2;
                rewrite_bytes := rewrite_bytes + octet_length(jsonb_build_object(
                    'state', 'accepted', 'resultCode', 'accepted', 'terminalAt', write_time,
                    'leaseOwner', NULL, 'leaseToken', NULL, 'leaseUntil', NULL
                )::text) + octet_length(public.serverpod_calendar_organizer_acceptance_audit_values(
                    requested_upgrade, transport, provider_receipt, write_time
                )::text);
            END IF;
            PERFORM public.serverpod_calendar_check_timezone_activation_write_budget(2 + write_rows, rewrite_bytes);
            IF NOT ((transport->>'publicationId')::uuid = ANY(checked_publications)) THEN
                checked_publications := array_append(checked_publications, (transport->>'publicationId')::uuid);
            END IF;
        ELSE
            RAISE EXCEPTION 'Organizer activation has unresolved transport or delivery state';
        END IF;
        checked_count := checked_count + 1;
    END LOOP;
    IF checked_count <> (SELECT count(*) FROM jsonb_object_keys(authorized_deliveries)) THEN
        RAISE EXCEPTION 'Organizer activation requires exact staged delivery coverage';
    END IF;

    FOR publication IN
        SELECT * FROM public.serverpod_calendar_scheduling_publication
        WHERE id = ANY(checked_publications || withdrawn_publications) ORDER BY id
    LOOP
        IF publication."completedAt" IS NOT NULL OR publication.outcome <> 'pending'
            OR jsonb_typeof(publication.recipients::jsonb) IS DISTINCT FROM 'array'
            OR jsonb_array_length(publication.recipients::jsonb) NOT BETWEEN 1 AND 64 THEN
            RAISE EXCEPTION 'Organizer activation requires the current published roster';
        END IF;
        roster := ARRAY(SELECT value FROM jsonb_array_elements_text(publication.recipients::jsonb));
        seen := ARRAY[]::text[];
        pending_count := 0;
        accepted_count := 0;
        FOR sibling IN
            SELECT * FROM public.serverpod_calendar_scheduling_delivery
            WHERE "publicationId" = publication.id ORDER BY id LIMIT 65
        LOOP
            IF sibling."scopeKey" IS DISTINCT FROM publication."scopeKey"
                OR (sibling."recipientAddress" = ANY(roster)) IS NOT TRUE OR sibling."recipientAddress" = ANY(seen) THEN
                RAISE EXCEPTION 'Organizer activation requires the current published roster';
            END IF;
            seen := array_append(seen, sibling."recipientAddress");
            IF sibling."terminalAt" IS NOT NULL THEN
                IF sibling.state NOT IN ('accepted', 'failed', 'expired', 'superseded', 'blocked')
                    OR sibling."leaseOwner" IS NOT NULL OR sibling."leaseToken" IS NOT NULL OR sibling."leaseUntil" IS NOT NULL THEN
                    RAISE EXCEPTION 'Organizer activation has inconsistent terminal sibling state';
                END IF;
                IF sibling.state = 'accepted' THEN accepted_count := accepted_count + 1; END IF;
            ELSIF accepted @> jsonb_build_array(jsonb_build_object('deliveryId', sibling.id)) THEN
                accepted_count := accepted_count + 1;
            ELSIF NOT (withdrawals @> jsonb_build_array(jsonb_build_object('deliveryId', sibling.id))) THEN
                IF NOT (authorized_deliveries ? sibling.id::text) THEN
                    RAISE EXCEPTION 'Organizer activation requires every pending publication sibling';
                END IF;
                pending_count := pending_count + 1;
            END IF;
        END LOOP;
        IF cardinality(seen) <> cardinality(roster) THEN
            RAISE EXCEPTION 'Organizer activation requires the current published roster';
        END IF;
        IF pending_count <> 0 AND publication.id = ANY(withdrawn_publications) THEN
            RAISE EXCEPTION 'Organizer withdrawal cannot leave a changed packet eligible for delivery';
        END IF;
        IF pending_count = 0 THEN
            final_outcome := CASE WHEN accepted_count = cardinality(roster) THEN 'accepted'
                WHEN accepted_count > 0 THEN 'partial' ELSE 'notAccepted' END;
            aggregates := aggregates || jsonb_build_array(jsonb_build_object(
                'publicationId', publication.id, 'outcome', final_outcome
            ));
            write_rows := write_rows + 1;
            rewrite_bytes := rewrite_bytes + octet_length(jsonb_build_object(
                'completedAt', write_time, 'outcome', final_outcome
            )::text);
            PERFORM public.serverpod_calendar_check_timezone_activation_write_budget(2 + write_rows, rewrite_bytes);
        END IF;
    END LOOP;
    FOR terminal_entry IN SELECT key, value FROM jsonb_each(terminal_history) ORDER BY key
    LOOP
        authority := terminal_entry.value;
        IF terminal_entry.key !~ '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
            OR jsonb_typeof(authority) IS DISTINCT FROM 'object'
            OR authority - ARRAY['scopeId', 'historicalCheckpoint', 'candidateCheckpoint'] <> '{}'::jsonb
            OR ((authority->>'scopeId') ~ '^[1-9][0-9]{0,17}$') IS NOT TRUE
            OR authority->'candidateCheckpoint' IS DISTINCT FROM
                ((authority->'historicalCheckpoint') - ARRAY['outcome', 'historical', 'validatedArtifact'])
                || jsonb_build_object(
                    'validatedArtifact', 'candidate', 'outcome', 'blocked', 'reason', 'invalidRetainedCheckpoint'
                )
        THEN
            RAISE EXCEPTION 'Terminal organizer history requires matching old and candidate proof reports';
        END IF;
        terminal_scope := (authority->>'scopeId')::bigint;
        history_item := public.serverpod_calendar_check_timezone_organizer_history(
            requested_upgrade, admitted_generation, terminal_scope, terminal_entry.key::uuid,
            authority->'historicalCheckpoint', true
        );
        IF (history_item->>'publicationId')::uuid = ANY(terminal_publications)
            OR historical @> jsonb_build_array(jsonb_build_object('publicationId', history_item->'publicationId'))
        THEN
            RAISE EXCEPTION 'Organizer activation requires one historical checkpoint per publication';
        END IF;
        terminal_publications := array_append(terminal_publications, (history_item->>'publicationId')::uuid);
        SELECT saved.evidence INTO archived
        FROM public.serverpod_calendar_timezone_organizer_history AS saved
        WHERE saved.publication_id = (history_item->>'publicationId')::uuid
            AND saved.candidate_digest = history_item #>> '{candidateArtifact,sha256}';
        IF FOUND THEN
            IF NOT (archived @> jsonb_build_object(
                'historical', history_item->'historical', 'candidateArtifact', history_item->'candidateArtifact',
                'profile', history_item->'profile', 'publicationId', history_item->'publicationId',
                'payloadDigest', history_item->'payloadDigest', 'eventId', history_item->'eventId',
                'calendarId', history_item->'calendarId', 'meetingId', history_item->'meetingId',
                'method', history_item->'method'
            )) OR archived->'recipients' IS DISTINCT FROM history_item->'recipients' THEN
                RAISE EXCEPTION 'Terminal organizer history conflicts with the retained artifact proof';
            END IF;
        ELSE
            historical := historical || jsonb_build_array(history_item);
            write_rows := write_rows + 1;
            rewrite_bytes := rewrite_bytes + octet_length(history_item::text) + 80;
            PERFORM public.serverpod_calendar_check_timezone_activation_write_budget(2 + write_rows, rewrite_bytes);
        END IF;
    END LOOP;

    SELECT ARRAY(
        SELECT DISTINCT (value->>'scopeId')::bigint
        FROM jsonb_array_elements(accepted || retries || withdrawals || historical) ORDER BY 1
    ) INTO changed_scopes;
    RETURN jsonb_build_object(
        'checkedDeliveries', checked_count, 'writeRows', write_rows, 'rewriteBytes', rewrite_bytes,
        'writeTime', write_time, 'changedScopes', changed_scopes,
        'accepted', accepted, 'retries', retries, 'withdrawals', withdrawals, 'historical', historical, 'aggregates', aggregates
    );
END;
$preflight$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_plan_timezone_organizer_activation(
    uuid, bigint, bigint, text, text, bigint, text, text, bigint, jsonb, jsonb
) FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_preflight_timezone_organizer_carry_forward(
    requested_upgrade uuid, admitted_generation bigint, expected_preparation_revision bigint,
    current_release text, current_digest text, current_profile bigint,
    candidate_release text, candidate_digest text, candidate_profile bigint,
    authorized_deliveries jsonb
) RETURNS integer
LANGUAGE plpgsql SET search_path = pg_catalog
AS $preflight$
DECLARE
    plan jsonb;
BEGIN
    plan := public.serverpod_calendar_plan_timezone_organizer_activation(
        requested_upgrade, admitted_generation, expected_preparation_revision,
        current_release, current_digest, current_profile,
        candidate_release, candidate_digest, candidate_profile, authorized_deliveries, '{}'::jsonb
    );
    IF (plan->>'writeRows')::integer <> 0 THEN
        RAISE EXCEPTION 'Organizer carry-forward preflight requires a zero-write plan';
    END IF;
    RETURN (plan->>'checkedDeliveries')::integer;
END;
$preflight$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_preflight_timezone_organizer_carry_forward(
    uuid, bigint, bigint, text, text, bigint, text, text, bigint, jsonb
) FROM PUBLIC;

COMMIT;

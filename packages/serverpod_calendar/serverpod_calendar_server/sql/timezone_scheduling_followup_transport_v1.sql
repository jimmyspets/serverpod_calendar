-- Install after delivery inventories and before the scheduling follow-up proofs.
BEGIN;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_timezone_followup_family(requested_family text)
RETURNS TABLE (delivery_table text, attempt_table text, attempt_parent text, pending_state text)
LANGUAGE sql IMMUTABLE SET search_path = pg_catalog
AS $family$
    SELECT delivery_table, attempt_table, attempt_parent, pending_state
    FROM (VALUES
        ('organizerRefresh', 'serverpod_calendar_refresh_resend', 'serverpod_calendar_refresh_attempt', 'resendId', 'pending'),
        ('organizerAdd', 'serverpod_calendar_organizer_add_delivery', 'serverpod_calendar_organizer_add_attempt', 'deliveryId', 'pending'),
        ('organizerCounterDecline', 'serverpod_calendar_counter_decline', 'serverpod_calendar_counter_attempt', 'declineId', 'pending'),
        ('attendeeResponse', 'serverpod_calendar_invitation_response', 'serverpod_calendar_invitation_response_attempt', 'responseId', 'queued'),
        ('attendeeSuffixResponse', 'calendar_inv_suffix_response', 'calendar_inv_suffix_attempt', 'responseId', 'queued'),
        ('attendeeRefresh', 'serverpod_calendar_attendee_refresh', 'serverpod_calendar_attendee_refresh_attempt', 'deliveryId', 'queued'),
        ('attendeeCounter', 'serverpod_calendar_attendee_counter', 'serverpod_calendar_attendee_counter_attempt', 'deliveryId', 'queued')
    ) AS family(name, delivery_table, attempt_table, attempt_parent, pending_state)
    WHERE family.name = requested_family;
$family$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_followup_attempts(
    requested_upgrade uuid, admitted_generation bigint,
    requested_scope bigint, requested_family text, requested_delivery uuid
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $attempts$
DECLARE
    family record;
    inventory jsonb;
    captured_digest text;
    delivery jsonb;
    attempt jsonb;
    latest jsonb;
    ledger jsonb := '[]'::jsonb;
    outcomes jsonb := '{}'::jsonb;
    binding jsonb;
    ordinal integer := 0;
    count_expected integer;
    prior_fence bigint := 0;
    observed_fence bigint;
    leased boolean;
    now_utc timestamp without time zone := clock_timestamp() AT TIME ZONE 'UTC';
BEGIN
    SELECT * INTO STRICT family FROM public.serverpod_calendar_timezone_followup_family(requested_family);
    inventory := public.serverpod_calendar_read_timezone_delivery_inventory(
        requested_upgrade, admitted_generation, requested_scope, requested_family, NULL, 1, requested_delivery
    );
    SELECT encode(work.input_digest, 'hex') INTO captured_digest
    FROM public.serverpod_calendar_timezone_delivery_work AS work
    JOIN public.serverpod_calendar_timezone_delivery_checkpoint AS checkpoint USING (upgrade_id, scope_id, family)
    WHERE work.upgrade_id = requested_upgrade AND work.scope_id = requested_scope
        AND work.family = requested_family AND work.delivery_id = requested_delivery
        AND work.classification = 'claimRequiresReview' AND checkpoint.inventory_complete;
    IF captured_digest IS NULL OR inventory #>> '{items,0,inputDigest}' IS DISTINCT FROM captured_digest THEN
        RAISE EXCEPTION 'Scheduling follow-up transport requires the exact interrupted inventory observation';
    END IF;
    EXECUTE format('SELECT to_jsonb(row) FROM public.%I AS row WHERE id = $1', family.delivery_table)
        INTO STRICT delivery USING requested_delivery;
    leased := delivery->>'state' = 'claimed';
    count_expected := (delivery->>'attemptCount')::integer;
    IF count_expected NOT BETWEEN 1 AND 32
        OR delivery->>'terminalAt' IS NOT NULL OR delivery->>'declinedAt' IS NOT NULL
        OR (CASE WHEN leased THEN (
                delivery->>'leaseToken' IS NOT NULL
                AND (delivery->>'leaseUntil')::timestamp <= now_utc
                AND (NOT (delivery ? 'leaseOwner') OR delivery->>'leaseOwner' IS NOT NULL)
            ) ELSE (
                delivery->>'state' = family.pending_state
                AND delivery->>'leaseToken' IS NULL AND delivery->>'leaseUntil' IS NULL
                AND delivery->>'leaseOwner' IS NULL
            ) END) IS NOT TRUE THEN
        RAISE EXCEPTION 'Scheduling follow-up transport requires a drained and nonterminal delivery';
    END IF;
    FOR attempt IN EXECUTE format(
        'SELECT to_jsonb(row) FROM public.%I AS row WHERE %I = $1 ORDER BY "attemptNumber" LIMIT 33',
        family.attempt_table, family.attempt_parent
    ) USING requested_delivery LOOP
        ordinal := ordinal + 1;
        observed_fence := (attempt->>'leaseFence')::bigint;
        IF ordinal > count_expected OR (attempt->>'attemptNumber')::integer <> ordinal
            OR attempt->>'leaseToken' IS NULL
            OR (observed_fence IS NOT NULL AND observed_fence <= prior_fence)
            OR (ordinal < count_expected AND (
                (attempt->>'finishedAt' IS NULL OR attempt->>'outcome' NOT IN ('uncertain', 'notSubmitted', 'transientFailure', 'unavailable'))
                AND NOT EXISTS (
                    SELECT FROM public.serverpod_calendar_tz_followup_transport_audit AS audit
                    WHERE audit.family = requested_family AND audit.delivery_id = requested_delivery
                        AND audit.attempt_id = (attempt->>'id')::uuid AND audit.disposition = 'retry'
                        AND audit.attempt_digest = encode(sha256(convert_to(attempt::text, 'UTF8')), 'hex')
                )
            ))
            OR (attempt->>'adapterReceipt' IS NOT NULL AND octet_length(attempt->>'adapterReceipt') > 512)
            OR (attempt->>'resultCode' IS NOT NULL AND octet_length(attempt->>'resultCode') > 256)
        THEN
            RAISE EXCEPTION 'Scheduling follow-up transport has an incomplete or conflicting attempt ledger';
        END IF;
        ledger := ledger || jsonb_build_array(attempt);
        outcomes := outcomes || jsonb_build_object(attempt->>'id', 'notAccepted');
        latest := attempt;
        prior_fence := coalesce(observed_fence, prior_fence);
    END LOOP;
    IF ordinal <> count_expected OR latest IS NULL
        OR latest->>'leaseFence' IS DISTINCT FROM delivery->>'leaseFence'
        OR (leased AND latest->>'leaseToken' IS DISTINCT FROM delivery->>'leaseToken')
        OR (
            latest->>'finishedAt' IS NULL AND latest->>'outcome' = 'claimed' AND leased
            OR latest->>'finishedAt' IS NOT NULL AND latest->>'outcome' IN (
                'uncertain', 'notSubmitted', 'transientFailure', 'unavailable'
            )
        ) IS NOT TRUE THEN
        RAISE EXCEPTION 'Scheduling follow-up transport requires the exact interrupted latest attempt';
    END IF;
    binding := (inventory - ARRAY['items', 'afterDelivery', 'nextAfter']) || jsonb_build_object(
        'deliveryId', requested_delivery, 'inventoryDigest', captured_digest,
        'attemptId', latest->'id', 'attemptCount', count_expected, 'leaseFence', delivery->'leaseFence',
        'requiresLeaseReset', leased, 'outcomes', outcomes,
        'ledgerDigest', encode(sha256(convert_to(ledger::text, 'UTF8')), 'hex'),
        'deliveryDigest', encode(sha256(convert_to(delivery::text, 'UTF8')), 'hex')
    );
    RETURN jsonb_build_object(
        'facts', binding, 'inputDigest', encode(sha256(convert_to(binding::text, 'UTF8')), 'hex'),
        'delivery', delivery, 'latest', latest, 'ledger', ledger
    );
END;
$attempts$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_timezone_followup_family(text) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_followup_attempts(uuid, bigint, bigint, text, uuid)
FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_followup_transport_packet(
    requested_upgrade uuid, admitted_generation bigint,
    requested_scope bigint, requested_family text, requested_delivery uuid
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $packet$
DECLARE
    transport jsonb;
    delivery jsonb;
    source record;
    selected_id uuid;
    selection record;
    pin record;
    pin_digests jsonb := '[]'::jsonb;
    pin_bytes integer := 0;
    response_states jsonb := '[]'::jsonb;
    binding jsonb;
BEGIN
    transport := public.serverpod_calendar_read_timezone_followup_attempts(
        requested_upgrade, admitted_generation, requested_scope, requested_family, requested_delivery
    );
    delivery := transport->'delivery';
    CASE requested_family
        WHEN 'organizerRefresh' THEN
            SELECT coalesce(delivery->>'instancePayload', publication.payload) AS wire,
                coalesce(delivery->>'instancePayloadDigest', publication."payloadDigest") AS digest,
                jsonb_build_array(to_jsonb(request), to_jsonb(publication)) AS pinned_source,
                delivery->>'recipientAddress' AS recipient
            INTO source
            FROM public.serverpod_calendar_scheduling_publication AS publication
            JOIN public.serverpod_calendar_refresh_request AS request
                ON request.id = (delivery->>'requestId')::uuid
                AND request."scopeKey" = publication."scopeKey" AND request."meetingId" = publication."meetingId"
            WHERE publication.id = (delivery->>'publicationId')::uuid
                AND publication."scopeKey" = delivery->>'scopeKey'
                AND publication."meetingId" = (delivery->>'meetingId')::uuid
                AND publication.generation = (delivery->>'generation')::bigint
                AND publication."payloadDigest" = delivery->>'payloadDigest'
                AND request."attendeeAddress" = delivery->>'recipientAddress'
                AND ((request."originalStart" IS NULL) = (delivery->>'instancePayload' IS NULL))
                AND ((delivery->>'instancePayload' IS NULL) = (delivery->>'instancePayloadDigest' IS NULL));
        WHEN 'organizerAdd' THEN
            SELECT addition.payload AS wire, addition."payloadDigest" AS digest,
                jsonb_build_array(to_jsonb(addition), to_jsonb(publication)) AS pinned_source,
                delivery->>'recipientAddress' AS recipient
            INTO source
            FROM public.serverpod_calendar_organizer_add AS addition
            JOIN public.serverpod_calendar_scheduling_publication AS publication
                ON publication.id = addition."basisId" AND publication."scopeKey" = addition."scopeKey"
                AND publication."meetingId" = addition."meetingId" AND publication.generation = addition.generation
            WHERE addition.id = (delivery->>'additionId')::uuid AND addition."scopeKey" = delivery->>'scopeKey'
                AND publication.recipients::jsonb ? (delivery->>'recipientAddress');
        WHEN 'organizerCounterDecline' THEN
            SELECT delivery->>'payload' AS wire, delivery->>'payloadDigest' AS digest,
                jsonb_build_array(to_jsonb(proposal), to_jsonb(publication)) AS pinned_source,
                delivery->>'attendeeAddress' AS recipient
            INTO source
            FROM public.serverpod_calendar_counter_proposal AS proposal
            JOIN public.serverpod_calendar_scheduling_publication AS publication
                ON publication.id = proposal."publicationId" AND publication."scopeKey" = proposal."scopeKey"
                AND publication."meetingId" = proposal."meetingId" AND publication.generation = proposal.generation
            WHERE proposal.id = (delivery->>'proposalId')::uuid AND proposal."scopeKey" = delivery->>'scopeKey'
                AND proposal."declineId" = requested_delivery AND proposal.disposition = 'declined'
                AND proposal."publicationId" = (delivery->>'publicationId')::uuid
                AND proposal."attendeeAddress" = delivery->>'attendeeAddress'
                AND proposal.generation = (delivery->>'generation')::bigint;
        ELSE
            SELECT delivery->>'payload' AS wire, delivery->>'payloadDigest' AS digest,
                jsonb_build_array(to_jsonb(invitation), to_jsonb(accepted)) AS pinned_source,
                delivery->>'organizerAddress' AS recipient, invitation."correlationDigest" AS correlation
            INTO source
            FROM public.serverpod_calendar_invitation AS invitation
            JOIN public.serverpod_calendar_invitation_source AS accepted
                ON accepted.id = (delivery->>'sourceId')::uuid AND accepted."entryId" = invitation.id
            WHERE invitation.id = (delivery->>'entryId')::uuid
                AND invitation."scopeKey" = delivery->>'scopeKey'
                AND invitation."recipientKey" = delivery->>'recipientKey'
                AND invitation.organizer = delivery->>'organizerAddress'
                AND (NOT (delivery ? 'sourceDigest') OR
                    requested_family = 'attendeeResponse' AND delivery->>'selectionEvidenceId' IS NOT NULL
                    OR accepted.digest = delivery->>'sourceDigest');
    END CASE;
    IF NOT FOUND OR source.recipient IS NULL OR delivery->>'routeRef' IS NULL OR (
        octet_length(source.wire) BETWEEN 1 AND 524288
        AND source.digest = encode(sha256(convert_to(source.wire, 'UTF8')), 'hex')
    ) IS NOT TRUE THEN
        RAISE EXCEPTION 'Interrupted scheduling follow-up requires the exact retained packet, source and route';
    END IF;

    IF requested_family IN ('attendeeResponse', 'attendeeSuffixResponse') THEN
        selected_id := coalesce(delivery->>'selectionEvidenceId', delivery->>'evidenceId')::uuid;
    END IF;
    IF selected_id IS NOT NULL THEN
        SELECT to_jsonb(evidence) AS evidence, to_jsonb(head) AS head
        INTO selection
        FROM public.calendar_inv_response_selection_evidence AS evidence
        JOIN public.calendar_inv_response_selection_head AS head ON head.id = evidence."headId"
            AND head."masterEntryId" = (delivery->>'entryId')::uuid
            AND head."scopeKey" = delivery->>'scopeKey' AND head."recipientKey" = delivery->>'recipientKey'
            AND head."correlationDigest" = source.correlation
        WHERE evidence.id = selected_id AND evidence."byteCount" = octet_length(evidence."evidenceJson")
            AND evidence."byteCount" BETWEEN 1 AND 4194304
            AND (requested_family <> 'attendeeResponse' OR evidence.digest = delivery->>'sourceDigest');
        IF NOT FOUND THEN
            RAISE EXCEPTION 'Interrupted attendee response lost its exact retained selection';
        END IF;
        FOR pin IN
            SELECT p."sourceId" AS id, to_jsonb(p) AS pin_data, to_jsonb(saved) AS source_data,
                to_jsonb(invitation) AS invitation_data, saved."byteCount" AS bytes
            FROM public.calendar_inv_response_selection_pin AS p
            JOIN public.serverpod_calendar_invitation_source AS saved ON saved.id = p."sourceId"
            JOIN public.serverpod_calendar_invitation AS invitation ON invitation.id = saved."entryId"
            WHERE p."evidenceId" = selected_id
            ORDER BY p."sourceId" LIMIT 66
        LOOP
            IF pin.invitation_data->>'scopeKey' IS DISTINCT FROM delivery->>'scopeKey'
                OR pin.invitation_data->>'recipientKey' IS DISTINCT FROM delivery->>'recipientKey'
                OR pin.invitation_data->>'correlationDigest' IS DISTINCT FROM source.correlation
                OR pin.bytes NOT BETWEEN 1 AND 262144
                OR jsonb_array_length(pin_digests) >= 65 THEN
                RAISE EXCEPTION 'Interrupted attendee response pins cross a source boundary or exceed their limit';
            END IF;
            pin_bytes := pin_bytes + pin.bytes;
            IF pin_bytes > 262144 THEN
                RAISE EXCEPTION 'Interrupted attendee response pinned sources exceed their byte limit';
            END IF;
            pin_digests := pin_digests || jsonb_build_array(jsonb_build_object(
                'sourceId', pin.id, 'digest', encode(sha256(convert_to(jsonb_build_array(
                    pin.pin_data, pin.source_data, pin.invitation_data
                )::text, 'UTF8')), 'hex')
            ));
        END LOOP;
        IF NOT (pin_digests @> jsonb_build_array(jsonb_build_object('sourceId', delivery->'sourceId'))) THEN
            RAISE EXCEPTION 'Interrupted attendee response lost its original source pin';
        END IF;
        source.pinned_source := source.pinned_source || jsonb_build_array(selection.evidence, selection.head, pin_digests);
    END IF;

    IF requested_family = 'attendeeResponse' THEN
        SELECT coalesce(jsonb_agg(state.id ORDER BY state.id), '[]'::jsonb) INTO response_states
        FROM public.serverpod_calendar_invitation_response_state AS state
        WHERE state.id = (delivery->>'stateId')::uuid AND state."scopeKey" = delivery->>'scopeKey'
            AND state."recipientKey" = delivery->>'recipientKey' AND state."recipientAddress" = delivery->>'recipientAddress'
            AND state."entryId" = (delivery->>'entryId')::uuid AND state."targetKey" = delivery->>'targetKey'
            AND state."latestResponseId" = requested_delivery AND state.revision = (delivery->>'generation')::bigint;
    ELSIF requested_family = 'attendeeSuffixResponse' THEN
        IF jsonb_typeof(delivery #> '{receipt,targets}') IS DISTINCT FROM 'array'
            OR jsonb_array_length(delivery #> '{receipt,targets}') NOT BETWEEN 2 AND 64 THEN
            RAISE EXCEPTION 'Interrupted finite-suffix delivery requires its exact ordered receipt';
        END IF;
        SELECT coalesce(jsonb_agg(DISTINCT state.id ORDER BY state.id), '[]'::jsonb) INTO response_states
        FROM jsonb_array_elements(delivery #> '{receipt,targets}') AS target
        JOIN public.serverpod_calendar_invitation_response_state AS state
            ON state."scopeKey" = delivery->>'scopeKey' AND state."recipientKey" = delivery->>'recipientKey'
            AND state."recipientAddress" = delivery->>'recipientAddress' AND state."entryId" = (delivery->>'entryId')::uuid
            AND state."latestResponseId" = requested_delivery AND to_jsonb(state.revision) = target->'revision'
            AND (state."responseOriginalStart"::jsonb - '__className__') = (target->'originalStart') - '__className__';
    END IF;
    binding := (transport->'facts') || jsonb_build_object(
        'attemptInputDigest', transport->'inputDigest',
        'wireDigest', source.digest, 'routeDigest', encode(sha256(convert_to(jsonb_build_array(
            source.recipient, delivery->>'routeRef'
        )::text, 'UTF8')), 'hex'),
        'sourceDigest', encode(sha256(convert_to(source.pinned_source::text, 'UTF8')), 'hex'),
        'responseStateIds', response_states
    );
    RETURN jsonb_build_object(
        'facts', binding, 'inputDigest', encode(sha256(convert_to(binding::text, 'UTF8')), 'hex'),
        'payload', source.wire, 'recipient', source.recipient, 'route', delivery->'routeRef',
        'delivery', delivery, 'latest', transport->'latest', 'ledger', transport->'ledger'
    );
END;
$packet$;
REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_followup_transport_packet(uuid, bigint, bigint, text, uuid)
FROM PUBLIC;


CREATE TABLE IF NOT EXISTS public.serverpod_calendar_tz_followup_transport_stage (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    family text NOT NULL,
    delivery_id uuid NOT NULL,
    report jsonb NOT NULL,
    audit_digest text NOT NULL CHECK (audit_digest ~ '^[0-9a-f]{64}$'),
    checked_transaction xid8 NOT NULL,
    PRIMARY KEY (upgrade_id, scope_id, family, delivery_id),
    FOREIGN KEY (upgrade_id, scope_id, family, delivery_id)
        REFERENCES public.serverpod_calendar_timezone_delivery_work (upgrade_id, scope_id, family, delivery_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_tz_followup_transport_stage FROM PUBLIC;

CREATE TABLE IF NOT EXISTS public.serverpod_calendar_tz_followup_transport_audit (
    family text NOT NULL,
    delivery_id uuid NOT NULL,
    upgrade_id uuid NOT NULL,
    attempt_id uuid NOT NULL,
    input_digest text NOT NULL CHECK (input_digest ~ '^[0-9a-f]{64}$'),
    attempt_digest text NOT NULL CHECK (attempt_digest ~ '^[0-9a-f]{64}$'),
    audit_digest text NOT NULL CHECK (audit_digest ~ '^[0-9a-f]{64}$'),
    disposition text NOT NULL CHECK (disposition IN ('accepted', 'retry', 'withdraw')),
    receipt text CHECK (octet_length(receipt) BETWEEN 1 AND 512 AND receipt !~ '[[:cntrl:]]'),
    recorded_at timestamp without time zone NOT NULL,
    CHECK ((disposition = 'accepted') = (receipt IS NOT NULL)),
    PRIMARY KEY (family, delivery_id, upgrade_id)
) PARTITION BY LIST (family);
REVOKE ALL ON TABLE public.serverpod_calendar_tz_followup_transport_audit FROM PUBLIC;

DO $partitions$
DECLARE
    spec record;
    partition_name text;
BEGIN
    FOR spec IN
        SELECT name, family.delivery_table
        FROM unnest(ARRAY['organizerRefresh', 'organizerAdd', 'organizerCounterDecline',
            'attendeeResponse', 'attendeeSuffixResponse', 'attendeeRefresh', 'attendeeCounter']) AS name
        CROSS JOIN LATERAL public.serverpod_calendar_timezone_followup_family(name) AS family
    LOOP
        partition_name := 'calendar_tz_transport_' || lower(spec.name);
        IF to_regclass('public.' || partition_name) IS NULL THEN
            EXECUTE format(
                'CREATE TABLE public.%I PARTITION OF public.serverpod_calendar_tz_followup_transport_audit
                 (FOREIGN KEY (delivery_id) REFERENCES public.%I (id) ON DELETE CASCADE) FOR VALUES IN (%L)',
                partition_name, spec.delivery_table, spec.name
            );
        END IF;
        EXECUTE format('REVOKE ALL ON TABLE public.%I FROM PUBLIC', partition_name);
    END LOOP;
END;
$partitions$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_stage_timezone_followup_transport(
    requested_upgrade uuid, admitted_generation bigint,
    requested_scope bigint, requested_family text, requested_delivery uuid,
    verified_report jsonb, host_audit text
) RETURNS void
LANGUAGE plpgsql SET search_path = pg_catalog
AS $stage$
DECLARE
    captured jsonb;
    latest jsonb;
    decision text := verified_report->>'disposition';
BEGIN
    IF jsonb_typeof(verified_report) IS DISTINCT FROM 'object'
        OR octet_length(verified_report::text) > 8192
        OR ((host_audit ~ '^[0-9a-f]{64}$') AND (decision IN ('accepted', 'retry', 'withdraw'))
            AND (verified_report->>'currentAuthorityDigest') ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid scheduling follow-up transport audit';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 AND mode = 'maintenance' AND "pendingUpgradeId" = requested_upgrade
        AND generation = admitted_generation AND NOT preparation_aborting
    FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Scheduling follow-up transport requires the pending locked activation';
    END IF;
    captured := public.serverpod_calendar_read_timezone_followup_transport_packet(
        requested_upgrade, admitted_generation, requested_scope, requested_family, requested_delivery
    );
    latest := captured->'latest';
    IF verified_report->>'inputDigest' IS DISTINCT FROM captured->>'inputDigest' THEN
        RAISE EXCEPTION 'Scheduling follow-up transport report does not match the captured packet and ledger';
    END IF;
    IF decision = 'accepted' THEN
        IF verified_report - ARRAY['disposition', 'inputDigest', 'currentAuthorityDigest', 'attemptId', 'receipt'] <> '{}'::jsonb
            OR verified_report->'attemptId' IS DISTINCT FROM latest->'id'
            OR jsonb_typeof(verified_report->'receipt') IS DISTINCT FROM 'string'
            OR (octet_length(verified_report->>'receipt') BETWEEN 1 AND 512
                AND verified_report->>'receipt' !~ '[[:cntrl:]]') IS NOT TRUE
            OR latest->>'outcome' NOT IN ('claimed', 'uncertain')
            OR (requested_family = 'attendeeCounter' AND latest->>'submissionEligibleAt' IS NULL)
            OR (latest->>'adapterReceipt' IS NOT NULL
                AND latest->>'adapterReceipt' IS DISTINCT FROM verified_report->>'receipt') THEN
            RAISE EXCEPTION 'Scheduling follow-up acceptance requires the exact submitted attempt and receipt';
        END IF;
    ELSE
        IF verified_report - ARRAY['disposition', 'inputDigest', 'currentAuthorityDigest',
                'candidateAuthorityDigest', 'sourceInputDigest', 'attempts'] <> '{}'::jsonb
            OR verified_report->'attempts' IS DISTINCT FROM captured #> '{facts,outcomes}'
            OR ((verified_report->>'sourceInputDigest') ~ '^[0-9a-f]{64}$') IS NOT TRUE
            OR (decision = 'retry' AND ((verified_report->>'candidateAuthorityDigest') ~ '^[0-9a-f]{64}$') IS NOT TRUE)
            OR (decision = 'withdraw' AND verified_report ? 'candidateAuthorityDigest') THEN
            RAISE EXCEPTION 'Scheduling follow-up requires definitive non-acceptance for the entire exact ledger';
        END IF;
    END IF;
    INSERT INTO public.serverpod_calendar_tz_followup_transport_stage (
        upgrade_id, scope_id, family, delivery_id, report, audit_digest, checked_transaction
    ) VALUES (
        requested_upgrade, requested_scope, requested_family, requested_delivery, verified_report, host_audit,
        pg_current_xact_id()
    ) ON CONFLICT (upgrade_id, scope_id, family, delivery_id) DO UPDATE
    SET checked_transaction = excluded.checked_transaction
    WHERE serverpod_calendar_tz_followup_transport_stage.report = excluded.report
        AND serverpod_calendar_tz_followup_transport_stage.audit_digest = excluded.audit_digest;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Scheduling follow-up transport conflicts with its recorded audit';
    END IF;
END;
$stage$;
REVOKE ALL ON FUNCTION public.serverpod_calendar_stage_timezone_followup_transport(
    uuid, bigint, bigint, text, uuid, jsonb, text
) FROM PUBLIC;


CREATE OR REPLACE FUNCTION public.serverpod_calendar_plan_timezone_followup_transport(
    requested_upgrade uuid, admitted_generation bigint, reviewed_audits jsonb
) RETURNS jsonb
LANGUAGE plpgsql SET search_path = pg_catalog
AS $plan$
DECLARE
    family record;
    entry record;
    staged public.serverpod_calendar_tz_followup_transport_stage%ROWTYPE;
    packet jsonb;
    captured_source jsonb;
    decision text;
    planned_state text;
    from_state text;
    source_digest text;
    retry boolean;
    action jsonb;
    actions jsonb := '[]'::jsonb;
    state_ids jsonb;
    write_rows integer := 0;
    write_bytes bigint := 0;
    now_utc timestamp without time zone := clock_timestamp() AT TIME ZONE 'UTC';
BEGIN
    IF jsonb_typeof(reviewed_audits) IS DISTINCT FROM 'object' OR octet_length(reviewed_audits::text) > 8388608 THEN
        RAISE EXCEPTION 'Invalid scheduling follow-up transport approvals';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 AND mode = 'maintenance' AND "pendingUpgradeId" = requested_upgrade
        AND generation = admitted_generation AND NOT preparation_aborting
    FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Scheduling follow-up transport plan requires locked activation';
    END IF;
    FOR family IN
        SELECT approval.key AS name, approval.value AS entries, config.pending_state
        FROM jsonb_each(reviewed_audits) AS approval
        LEFT JOIN LATERAL public.serverpod_calendar_timezone_followup_family(approval.key) AS config ON true
    LOOP
        IF family.pending_state IS NULL OR jsonb_typeof(family.entries) IS DISTINCT FROM 'object' THEN
            RAISE EXCEPTION 'Invalid scheduling follow-up transport family';
        END IF;
        FOR entry IN SELECT key AS delivery_id, value AS audit_digest FROM jsonb_each_text(family.entries)
        LOOP
            SELECT * INTO staged
            FROM public.serverpod_calendar_tz_followup_transport_stage AS stage
            WHERE stage.upgrade_id = requested_upgrade AND stage.family = family.name
                AND stage.delivery_id = entry.delivery_id::uuid AND stage.audit_digest = entry.audit_digest
                AND stage.checked_transaction = pg_current_xact_id();
            IF NOT FOUND THEN
                RAISE EXCEPTION 'Scheduling follow-up transport requires a fresh exact coordinated audit';
            END IF;
            packet := public.serverpod_calendar_read_timezone_followup_transport_packet(
                requested_upgrade, admitted_generation, staged.scope_id, family.name, staged.delivery_id
            );
            IF staged.report->>'inputDigest' IS DISTINCT FROM packet->>'inputDigest' THEN
                RAISE EXCEPTION 'Scheduling follow-up transport packet or attempt history changed';
            END IF;
            decision := staged.report->>'disposition';
            retry := decision = 'retry';
            IF retry AND (
                ((packet #>> '{facts,leaseFence}')::bigint >= 9007199254740991)
                OR (family.name NOT IN ('attendeeResponse', 'attendeeSuffixResponse')
                    AND (packet #>> '{facts,attemptCount}')::integer >= 8)
            ) THEN
                RAISE EXCEPTION 'Scheduling follow-up transport retry is exhausted';
            END IF;
            IF decision <> 'accepted' THEN
                captured_source := public.serverpod_calendar_read_timezone_scheduling_followup(
                    requested_upgrade, admitted_generation, staged.scope_id, family.name, staged.delivery_id, true
                );
                source_digest := captured_source->>'inputDigest';
                IF source_digest IS DISTINCT FROM staged.report->>'sourceInputDigest'
                    OR captured_source #>> '{facts,transportInputDigest}' IS DISTINCT FROM packet #>> '{facts,attemptInputDigest}'
                    OR captured_source #>> '{facts,wireDigest}' IS DISTINCT FROM packet #>> '{facts,wireDigest}'
                    OR NOT EXISTS (
                        SELECT FROM public.serverpod_calendar_timezone_followup_proof AS previous
                        JOIN public.serverpod_calendar_timezone_followup_proof AS candidate
                            USING (upgrade_id, scope_id, family, delivery_id, input_digest)
                        WHERE previous.upgrade_id = requested_upgrade AND previous.scope_id = staged.scope_id
                            AND previous.family = family.name AND previous.delivery_id = staged.delivery_id
                            AND previous.input_digest = source_digest
                            AND previous.side = CASE WHEN retry THEN 'transportRetryCurrent' ELSE 'transportWithdrawCurrent' END
                            AND candidate.side = CASE WHEN retry THEN 'transportRetryCandidate' ELSE 'transportWithdrawCandidate' END
                            AND previous.authority_digest = staged.report->>'currentAuthorityDigest'
                            AND previous.current_check_transaction = pg_current_xact_id()
                            AND CASE WHEN retry
                                THEN candidate.projection_digest = previous.projection_digest
                                    AND candidate.authority_digest = staged.report->>'candidateAuthorityDigest'
                                ELSE candidate.projection_digest <> previous.projection_digest
                                END
                    ) THEN
                    RAISE EXCEPTION 'Scheduling follow-up transport requires the exact paired source proof and fresh authority';
                END IF;
            END IF;
            planned_state := CASE WHEN decision = 'accepted' THEN 'accepted'
                WHEN retry THEN family.pending_state
                WHEN family.pending_state = 'pending' THEN 'superseded' ELSE 'withdrawn' END;
            from_state := packet #>> '{delivery,state}';
            state_ids := packet #> '{facts,responseStateIds}';
            action := jsonb_build_object(
                'scopeId', staged.scope_id, 'family', family.name, 'deliveryId', staged.delivery_id,
                'inputDigest', staged.report->'inputDigest', 'auditDigest', staged.audit_digest,
                'attemptId', packet #> '{latest,id}', 'attemptDigest', encode(sha256(convert_to((packet->'latest')::text, 'UTF8')), 'hex'),
                'deliveryDigest', packet #> '{facts,deliveryDigest}', 'decision', decision,
                'receipt', staged.report->'receipt', 'terminalAt', CASE WHEN NOT retry THEN now_utc END,
                'writeTime', now_utc, 'state', planned_state, 'fromState', from_state, 'stateIds', state_ids
            );
            actions := actions || jsonb_build_array(action);
            write_rows := write_rows + 2 + jsonb_array_length(state_ids);
            write_bytes := write_bytes + octet_length(action::text) + jsonb_array_length(state_ids) * (8 + octet_length(planned_state));
            PERFORM public.serverpod_calendar_check_timezone_activation_write_budget(2 + write_rows, write_bytes);
        END LOOP;
    END LOOP;
    RETURN jsonb_build_object('actions', actions, 'writeRows', write_rows, 'rewriteBytes', write_bytes);
END;
$plan$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_apply_timezone_followup_transport(
    requested_upgrade uuid, admitted_generation bigint, actions jsonb
) RETURNS void
LANGUAGE plpgsql SET search_path = pg_catalog
AS $apply$
DECLARE
    action jsonb;
    config record;
    delivery_id uuid;
    owner_reset text;
    written integer;
BEGIN
    PERFORM id FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 AND mode = 'maintenance' AND "pendingUpgradeId" = requested_upgrade
        AND generation = admitted_generation AND NOT preparation_aborting
    FOR UPDATE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Scheduling follow-up transport writes require locked activation';
    END IF;
    FOR action IN SELECT value FROM jsonb_array_elements(actions)
    LOOP
        SELECT * INTO STRICT config FROM public.serverpod_calendar_timezone_followup_family(action->>'family');
        delivery_id := (action->>'deliveryId')::uuid;
        owner_reset := CASE WHEN action->>'family' IN ('attendeeResponse', 'attendeeSuffixResponse')
            THEN ', "leaseOwner" = NULL' ELSE '' END;
        EXECUTE format(
            'UPDATE public.%I AS delivery SET state = $1, "terminalAt" = $2, "leaseToken" = NULL, "leaseUntil" = NULL,
                "resultCode" = coalesce($3, "resultCode") %s
             WHERE id = $4 AND encode(sha256(convert_to(to_jsonb(delivery)::text, ''UTF8'')), ''hex'') = $5',
            config.delivery_table, owner_reset
        ) USING action->>'state', (action->>'terminalAt')::timestamp,
            CASE action->>'decision' WHEN 'accepted' THEN 'accepted' WHEN 'withdraw' THEN 'timezoneChanged' END,
            delivery_id, action->>'deliveryDigest';
        GET DIAGNOSTICS written = ROW_COUNT;
        IF written <> 1 THEN
            RAISE EXCEPTION 'Scheduling follow-up transport write did not match its planned delivery';
        END IF;
        IF jsonb_array_length(action->'stateIds') > 0 THEN
            UPDATE public.serverpod_calendar_invitation_response_state
            SET outcome = action->>'state', "updatedAt" = greatest("updatedAt", (action->>'writeTime')::timestamp)
            WHERE id IN (SELECT value::uuid FROM jsonb_array_elements_text(action->'stateIds'))
                AND "latestResponseId" = delivery_id AND outcome = action->>'fromState';
            GET DIAGNOSTICS written = ROW_COUNT;
            IF written <> jsonb_array_length(action->'stateIds') THEN
                RAISE EXCEPTION 'Scheduling follow-up transport write did not match its current response state';
            END IF;
        END IF;
        INSERT INTO public.serverpod_calendar_tz_followup_transport_audit (
            family, delivery_id, upgrade_id, attempt_id, input_digest, attempt_digest,
            audit_digest, disposition, receipt, recorded_at
        ) VALUES (
            action->>'family', delivery_id, requested_upgrade, (action->>'attemptId')::uuid,
            action->>'inputDigest', action->>'attemptDigest', action->>'auditDigest',
            action->>'decision', action->>'receipt', (action->>'writeTime')::timestamp
        );
    END LOOP;
END;
$apply$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_plan_timezone_followup_transport(uuid, bigint, jsonb) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_apply_timezone_followup_transport(uuid, bigint, jsonb) FROM PUBLIC;


COMMIT;

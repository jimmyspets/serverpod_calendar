-- Install after the organizer follow-up capture and before activation.
BEGIN;

CREATE TABLE IF NOT EXISTS public.serverpod_calendar_timezone_followup_proof (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    delivery_id uuid NOT NULL,
    family text NOT NULL,
    side text NOT NULL CHECK (side IN ('current', 'candidate')),
    input_digest text NOT NULL CHECK (input_digest ~ '^[0-9a-f]{64}$'),
    projection_digest text NOT NULL CHECK (projection_digest ~ '^[0-9a-f]{64}$'),
    authority_digest text NOT NULL CHECK (authority_digest ~ '^[0-9a-f]{64}$'),
    PRIMARY KEY (upgrade_id, scope_id, family, delivery_id, side),
    FOREIGN KEY (upgrade_id, scope_id, family, delivery_id)
        REFERENCES public.serverpod_calendar_timezone_delivery_work (upgrade_id, scope_id, family, delivery_id)
);
ALTER TABLE public.serverpod_calendar_timezone_followup_proof
    ADD COLUMN IF NOT EXISTS current_check_transaction xid8,
    DROP CONSTRAINT IF EXISTS serverpod_calendar_timezone_followup_proof_family_check;
ALTER TABLE public.serverpod_calendar_timezone_followup_proof
    ADD CONSTRAINT serverpod_calendar_timezone_followup_proof_family_check CHECK (
        family IN ('organizerAdd', 'organizerCounterDecline', 'attendeeResponse', 'attendeeSuffixResponse', 'attendeeRefresh', 'attendeeCounter')
    );
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_followup_proof FROM PUBLIC;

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
    IF (checked_side IN ('current', 'candidate') AND reviewed_digest ~ '^[0-9a-f]{64}$'
        AND verified_projection ~ '^[0-9a-f]{64}$' AND host_authority ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid organizer follow-up worker proof';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    IF requested_family IN ('attendeeRefresh', 'attendeeCounter') THEN
        captured := public.serverpod_calendar_read_timezone_attendee_followup(
            requested_upgrade, admitted_generation, requested_scope, requested_delivery, requested_family
        );
    ELSIF requested_family IN ('attendeeResponse', 'attendeeSuffixResponse') THEN
        captured := public.serverpod_calendar_read_timezone_attendee_response(
            requested_upgrade, admitted_generation, requested_scope, requested_delivery,
            requested_family = 'attendeeSuffixResponse'
        );
    ELSE
        captured := public.serverpod_calendar_read_timezone_organizer_followup(
            requested_upgrade, admitted_generation, requested_scope, requested_family, requested_delivery
        );
    END IF;
    IF captured->>'inputDigest' IS DISTINCT FROM reviewed_digest THEN
        RAISE EXCEPTION 'Scheduling follow-up worker input changed';
    END IF;

    INSERT INTO public.serverpod_calendar_timezone_followup_proof (
        upgrade_id, scope_id, family, delivery_id, side, input_digest, projection_digest, authority_digest,
        current_check_transaction
    ) VALUES (
        requested_upgrade, requested_scope, requested_family, requested_delivery, checked_side,
        reviewed_digest, verified_projection, host_authority,
        CASE WHEN checked_side = 'current' AND requested_family IN ('attendeeRefresh', 'attendeeCounter')
            THEN pg_current_xact_id() END
    ) ON CONFLICT (upgrade_id, scope_id, family, delivery_id, side) DO UPDATE
    SET current_check_transaction = excluded.current_check_transaction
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

CREATE OR REPLACE FUNCTION public.serverpod_calendar_check_timezone_followups(
    requested_upgrade uuid, admitted_generation bigint, reviewed_authorities jsonb, requested_families text[]
) RETURNS void
LANGUAGE plpgsql SET search_path = pg_catalog
AS $check$
DECLARE
    family_name text;
    authorities jsonb;
    checked record;
    authority jsonb;
    captured jsonb;
    captured_digest text;
    checked_count integer;
BEGIN
    IF jsonb_typeof(reviewed_authorities) IS DISTINCT FROM 'object'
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
        IF jsonb_typeof(authorities) IS DISTINCT FROM 'object' THEN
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
            ORDER BY work.scope_id, work.delivery_id
        LOOP
            authority := authorities->(checked.delivery_id::text);
            IF checked.classification <> 'pendingRequiresProof'
                OR jsonb_typeof(authority) IS DISTINCT FROM 'object'
                OR authority - ARRAY['currentAuthorityDigest', 'candidateAuthorityDigest'] <> '{}'::jsonb
                OR ((authority->>'currentAuthorityDigest') ~ '^[0-9a-f]{64}$'
                    AND (authority->>'candidateAuthorityDigest') ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
                RAISE EXCEPTION 'Scheduling follow-ups require a disposition for each unattempted delivery';
            END IF;
            IF family_name IN ('attendeeRefresh', 'attendeeCounter') THEN
                captured := public.serverpod_calendar_read_timezone_attendee_followup(
                    requested_upgrade, admitted_generation, checked.scope_id, checked.delivery_id, family_name
                );
            ELSIF family_name IN ('attendeeResponse', 'attendeeSuffixResponse') THEN
                captured := public.serverpod_calendar_read_timezone_attendee_response(
                    requested_upgrade, admitted_generation, checked.scope_id, checked.delivery_id,
                    family_name = 'attendeeSuffixResponse'
                );
            ELSE
                captured := public.serverpod_calendar_read_timezone_organizer_followup(
                    requested_upgrade, admitted_generation, checked.scope_id, family_name, checked.delivery_id
                );
            END IF;
            captured_digest := captured->>'inputDigest';
            IF NOT EXISTS (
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
        IF checked_count <> (SELECT count(*) FROM jsonb_object_keys(authorities)) THEN
            RAISE EXCEPTION 'Scheduling follow-up authority requires exact delivery coverage';
        END IF;
    END LOOP;
END;
$check$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_followup_proof(
    uuid, bigint, bigint, text, uuid, text, text, text, text
) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_check_timezone_followups(uuid, bigint, jsonb, text[]) FROM PUBLIC;

COMMIT;

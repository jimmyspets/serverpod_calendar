-- Install after the organizer REFRESH capture.
BEGIN;

CREATE TABLE IF NOT EXISTS public.serverpod_calendar_timezone_organizer_refresh_proof (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    delivery_id uuid NOT NULL,
    family text NOT NULL DEFAULT 'organizerRefresh' CHECK (family = 'organizerRefresh'),
    input_digest text NOT NULL CHECK (input_digest ~ '^[0-9a-f]{64}$'),
    side text NOT NULL CHECK (side IN ('current', 'candidate')),
    authority_digest text NOT NULL CHECK (authority_digest ~ '^[0-9a-f]{64}$'),
    PRIMARY KEY (upgrade_id, scope_id, delivery_id, side),
    FOREIGN KEY (upgrade_id, scope_id, family, delivery_id)
        REFERENCES public.serverpod_calendar_timezone_delivery_work (upgrade_id, scope_id, family, delivery_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_organizer_refresh_proof FROM PUBLIC;

CREATE TABLE IF NOT EXISTS public.serverpod_calendar_timezone_organizer_refresh_stage (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    delivery_id uuid NOT NULL,
    family text NOT NULL DEFAULT 'organizerRefresh' CHECK (family = 'organizerRefresh'),
    input_digest text NOT NULL CHECK (input_digest ~ '^[0-9a-f]{64}$'),
    decision_digest text NOT NULL CHECK (decision_digest ~ '^[0-9a-f]{64}$'),
    authority_digest text NOT NULL CHECK (authority_digest ~ '^[0-9a-f]{64}$'),
    handoff_audit text CHECK (handoff_audit ~ '^[0-9a-f]{64}$'),
    PRIMARY KEY (upgrade_id, scope_id, delivery_id),
    FOREIGN KEY (upgrade_id, scope_id, family, delivery_id)
        REFERENCES public.serverpod_calendar_timezone_delivery_work (upgrade_id, scope_id, family, delivery_id)
);
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_organizer_refresh_stage FROM PUBLIC;

-- The host entry point records its read-only worker proof and coordinated
-- authority for the exact compiled artifact within this locked transaction.
CREATE OR REPLACE FUNCTION public.serverpod_calendar_record_timezone_organizer_refresh_source(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid, checked_side text, reviewed_digest text, host_authority text
) RETURNS integer
LANGUAGE plpgsql SET search_path = pg_catalog
AS $record$
DECLARE
    captured jsonb;
    inserted integer;
BEGIN
    IF (checked_side IN ('current', 'candidate') AND reviewed_digest ~ '^[0-9a-f]{64}$'
        AND host_authority ~ '^[0-9a-f]{64}$') IS NOT TRUE THEN
        RAISE EXCEPTION 'Invalid organizer REFRESH worker proof';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    captured := public.serverpod_calendar_read_timezone_organizer_refresh(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    IF captured->>'inputDigest' IS DISTINCT FROM reviewed_digest THEN
        RAISE EXCEPTION 'The organizer REFRESH worker proof input changed';
    END IF;
    INSERT INTO public.serverpod_calendar_timezone_organizer_refresh_proof (
        upgrade_id, scope_id, delivery_id, input_digest, side, authority_digest
    ) VALUES (requested_upgrade, requested_scope, requested_delivery, reviewed_digest, checked_side, host_authority)
    ON CONFLICT DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_organizer_refresh_proof AS proof
        WHERE proof.upgrade_id = requested_upgrade AND proof.scope_id = requested_scope
            AND proof.delivery_id = requested_delivery AND proof.side = checked_side
            AND proof.input_digest = reviewed_digest AND proof.authority_digest = host_authority
    ) THEN
        RAISE EXCEPTION 'Organizer REFRESH worker proof conflicts with its recorded result';
    END IF;
    RETURN inserted;
END;
$record$;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_stage_timezone_organizer_refresh(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid, wire_report jsonb, host_authority text, verified_handoff text DEFAULT NULL
) RETURNS integer
LANGUAGE plpgsql SET search_path = pg_catalog
AS $stage$
DECLARE
    captured jsonb;
    captured_input text;
    reviewed_decision text;
    inserted integer;
BEGIN
    IF jsonb_typeof(wire_report) IS DISTINCT FROM 'object' OR octet_length(wire_report::text) > 1024
        OR wire_report - ARRAY['inputDigest', 'wireDigest', 'outcome', 'zoneCount'] <> '{}'::jsonb
        OR (host_authority ~ '^[0-9a-f]{64}$') IS NOT TRUE
        OR ((wire_report->>'zoneCount') ~ '^(0|[1-9][0-9]?)$'
            AND jsonb_typeof(wire_report->'zoneCount') = 'number') IS NOT TRUE
        OR (wire_report->>'outcome') IS DISTINCT FROM (CASE
            WHEN verified_handoff IS NULL THEN 'wireEquivalent' ELSE 'wireChanged' END)
        OR (verified_handoff IS NOT NULL AND (
            verified_handoff !~ '^[0-9a-f]{64}$' OR wire_report->'zoneCount' = '0'::jsonb
        ))
    THEN
        RAISE EXCEPTION 'Invalid organizer REFRESH wire or no-handoff evidence';
    END IF;
    IF (wire_report->>'zoneCount')::integer > 64 THEN
        RAISE EXCEPTION 'Organizer REFRESH wire zone count exceeds its bound';
    END IF;
    PERFORM id FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    captured := public.serverpod_calendar_read_timezone_organizer_refresh(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    captured_input := captured->>'inputDigest';
    IF wire_report->>'inputDigest' IS DISTINCT FROM captured_input
        OR wire_report->>'wireDigest' IS DISTINCT FROM (captured->>'factsJson')::jsonb->>'wireDigest'
    THEN
        RAISE EXCEPTION 'Organizer REFRESH wire report does not match the capture';
    END IF;
    IF (SELECT count(*) FROM public.serverpod_calendar_timezone_organizer_refresh_proof AS proof
        WHERE proof.upgrade_id = requested_upgrade AND proof.scope_id = requested_scope
            AND proof.delivery_id = requested_delivery AND proof.input_digest = captured_input
            AND (proof.side = 'current' OR verified_handoff IS NULL)
    ) <> (CASE WHEN verified_handoff IS NULL THEN 2 ELSE 1 END) THEN
        RAISE EXCEPTION 'Organizer REFRESH requires current coordinated worker proofs';
    END IF;
    reviewed_decision := encode(sha256(convert_to(jsonb_build_array(wire_report, verified_handoff)::text, 'UTF8')), 'hex');
    INSERT INTO public.serverpod_calendar_timezone_organizer_refresh_stage (
        upgrade_id, scope_id, delivery_id, input_digest, decision_digest, authority_digest, handoff_audit
    ) VALUES (requested_upgrade, requested_scope, requested_delivery, captured_input, reviewed_decision, host_authority, verified_handoff)
    ON CONFLICT DO NOTHING;
    GET DIAGNOSTICS inserted = ROW_COUNT;
    IF inserted = 0 AND NOT EXISTS (
        SELECT FROM public.serverpod_calendar_timezone_organizer_refresh_stage AS stage
        WHERE stage.upgrade_id = requested_upgrade AND stage.scope_id = requested_scope
            AND stage.delivery_id = requested_delivery AND stage.input_digest = captured_input
            AND stage.decision_digest = reviewed_decision AND stage.authority_digest = host_authority
            AND stage.handoff_audit IS NOT DISTINCT FROM verified_handoff
    ) THEN
        RAISE EXCEPTION 'Organizer REFRESH conflicts with the staged decision';
    END IF;
    RETURN inserted;
END;
$stage$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_record_timezone_organizer_refresh_source(
    uuid, bigint, bigint, uuid, text, text, text
) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.serverpod_calendar_stage_timezone_organizer_refresh(
    uuid, bigint, bigint, uuid, jsonb, text, text
) FROM PUBLIC;

COMMIT;

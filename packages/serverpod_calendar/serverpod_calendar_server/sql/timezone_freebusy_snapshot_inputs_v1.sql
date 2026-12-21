-- Apply once as schema owner after timezone_freebusy_delivery_evidence_v1.sql
-- and timezone_combined_coverage_v1.sql.
BEGIN;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_read_timezone_freebusy_snapshot_inputs(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_delivery uuid
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    evidence jsonb;
    coverage jsonb;
    command public.serverpod_calendar_fb_command%ROWTYPE;
    delivery public.serverpod_calendar_fb_delivery%ROWTYPE;
BEGIN
    evidence := public.serverpod_calendar_read_timezone_freebusy_delivery_evidence(
        requested_upgrade, admitted_generation, requested_scope, requested_delivery
    );
    IF evidence->>'sourceRequirement' IS DISTINCT FROM 'snapshotProofRequired' THEN
        RAISE EXCEPTION 'Free/busy delivery does not have a captured snapshot command';
    END IF;
    SELECT * INTO delivery FROM public.serverpod_calendar_fb_delivery WHERE id = requested_delivery;
    SELECT * INTO command FROM public.serverpod_calendar_fb_command
    WHERE id = delivery."commandId" AND "scopeKey" = delivery."scopeKey" AND "ownerKey" = delivery."ownerKey";
    IF command."calendarId" IS NULL OR command.action = 'publishSubject'
        OR to_jsonb(command)->>'subjectBindingRef' IS NOT NULL THEN
        RAISE EXCEPTION 'Free/busy snapshot command has no captured calendar';
    END IF;
    coverage := public.serverpod_calendar_read_timezone_combined_coverage(
        requested_upgrade, admitted_generation, requested_scope, command."calendarId"
    );
    -- The wire stays in the private owner-tool input. The report carries
    -- its digest and bound delivery facts, and no new payload is produced.
    RETURN jsonb_build_object(
        'deliveryEvidence', evidence, 'coverage', coverage, 'calendarId', command."calendarId",
        'action', command.action, 'method', command.method,
        'payloadDigest', command."payloadDigest", 'payload', command.payload
    );
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_freebusy_snapshot_inputs(uuid, bigint, bigint, uuid)
FROM PUBLIC;

COMMIT;

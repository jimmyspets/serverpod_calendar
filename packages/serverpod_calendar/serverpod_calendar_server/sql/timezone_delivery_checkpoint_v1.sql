-- Apply once as schema owner after timezone_delivery_inventory_v1.sql and
-- timezone_task_rule_inventory_v1.sql.
BEGIN;

CREATE TABLE public.serverpod_calendar_timezone_delivery_checkpoint (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    family text NOT NULL CHECK (family = ANY(public.serverpod_calendar_timezone_delivery_families())),
    revision bigint NOT NULL DEFAULT 0 CHECK (revision BETWEEN 0 AND 65537),
    last_page_size integer CHECK (last_page_size BETWEEN 1 AND 64),
    cursor uuid,
    scanned bigint NOT NULL DEFAULT 0 CHECK (scanned BETWEEN 0 AND 65536),
    review_required bigint NOT NULL DEFAULT 0 CHECK (review_required BETWEEN 0 AND scanned),
    inventory_complete boolean NOT NULL DEFAULT false,
    PRIMARY KEY (upgrade_id, scope_id, family),
    FOREIGN KEY (upgrade_id, scope_id)
        REFERENCES public.serverpod_calendar_timezone_scope_preparation (upgrade_id, scope_id)
);

CREATE TABLE public.serverpod_calendar_timezone_delivery_work (
    upgrade_id uuid NOT NULL,
    scope_id bigint NOT NULL,
    family text NOT NULL,
    delivery_id uuid NOT NULL,
    input_digest bytea NOT NULL CHECK (octet_length(input_digest) = 32),
    classification text NOT NULL CHECK (classification IN (
        'pendingRequiresProof', 'claimRequiresReview', 'alarmPlanRequiresProof', 'unknownState', 'inconsistentState'
    )),
    PRIMARY KEY (upgrade_id, scope_id, family, delivery_id),
    FOREIGN KEY (upgrade_id, scope_id, family)
        REFERENCES public.serverpod_calendar_timezone_delivery_checkpoint (upgrade_id, scope_id, family)
);

REVOKE ALL ON TABLE public.serverpod_calendar_timezone_delivery_checkpoint FROM PUBLIC;
REVOKE ALL ON TABLE public.serverpod_calendar_timezone_delivery_work FROM PUBLIC;

CREATE FUNCTION public.serverpod_calendar_capture_timezone_delivery_inventory(
    requested_upgrade uuid, admitted_generation bigint, requested_scope bigint,
    requested_family text, expected_revision bigint, page_size integer DEFAULT 64
) RETURNS TABLE (checkpoint_revision bigint, scanned bigint, review_required bigint, scan_complete boolean)
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $capture$
DECLARE
    activation public.serverpod_calendar_timezone_activation%ROWTYPE;
    prep public.serverpod_calendar_timezone_scope_preparation%ROWTYPE;
    checkpoint public.serverpod_calendar_timezone_delivery_checkpoint%ROWTYPE;
    observed jsonb;
    items jsonb;
    item_count integer;
    review_count integer;
    shared_count bigint;
BEGIN
    IF requested_upgrade IS NULL OR requested_scope IS NULL OR requested_scope <= 0
        OR requested_family IS NULL
        OR NOT (requested_family = ANY(public.serverpod_calendar_timezone_delivery_families()))
        OR expected_revision IS NULL OR expected_revision NOT BETWEEN 0 AND 65537
        OR page_size IS NULL OR page_size NOT BETWEEN 1 AND 64
    THEN
        RAISE EXCEPTION 'Invalid timezone delivery checkpoint parameters';
    END IF;
    SELECT * INTO activation
    FROM public.serverpod_calendar_timezone_activation WHERE id = 1 FOR UPDATE;
    IF NOT FOUND OR activation.mode <> 'maintenance' OR activation.preparation_aborting
        OR activation.generation IS DISTINCT FROM admitted_generation
        OR activation."pendingUpgradeId" IS DISTINCT FROM requested_upgrade
        OR activation."candidateCalculationProfile" IS DISTINCT FROM activation."activeCalculationProfile"
    THEN
        RAISE EXCEPTION 'Timezone delivery checkpoint requires the matching closed activation gate';
    END IF;
    SELECT * INTO prep FROM public.serverpod_calendar_timezone_scope_preparation
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope;
    IF NOT FOUND OR NOT prep.event_scan_complete OR (
        SELECT count(*) FROM public.serverpod_calendar_timezone_source_checkpoint AS source
        WHERE source.upgrade_id = requested_upgrade AND source.scope_id = requested_scope
            AND source.family IN ('task', 'availability') AND source.inventory_complete
    ) <> 2 THEN
        RAISE EXCEPTION 'Timezone delivery checkpoint requires completed source inventories';
    END IF;
    PERFORM id FROM public.serverpod_calendar_scope
    WHERE id = requested_scope AND revision = prep.captured_revision FOR SHARE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Timezone delivery checkpoint scope revision changed';
    END IF;

    INSERT INTO public.serverpod_calendar_timezone_delivery_checkpoint (upgrade_id, scope_id, family)
    VALUES (requested_upgrade, requested_scope, requested_family)
    ON CONFLICT (upgrade_id, scope_id, family) DO NOTHING;
    SELECT * INTO checkpoint FROM public.serverpod_calendar_timezone_delivery_checkpoint
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope AND family = requested_family;

    -- A process that lost the last committed response can retrieve it once
    -- the database has rechecked the scope and preparation identity.
    IF checkpoint.revision = expected_revision + 1 THEN
        IF checkpoint.last_page_size IS DISTINCT FROM page_size THEN
            RAISE EXCEPTION 'Timezone delivery checkpoint retry changed the page size';
        END IF;
        RETURN QUERY SELECT checkpoint.revision, checkpoint.scanned, checkpoint.review_required,
            checkpoint.inventory_complete;
        RETURN;
    END IF;
    IF checkpoint.revision <> expected_revision THEN
        RAISE EXCEPTION 'Timezone delivery checkpoint revision does not match';
    END IF;
    IF checkpoint.inventory_complete THEN
        RETURN QUERY SELECT checkpoint.revision, checkpoint.scanned, checkpoint.review_required, true;
        RETURN;
    END IF;

    observed := public.serverpod_calendar_read_timezone_delivery_inventory(
        requested_upgrade, admitted_generation, requested_scope, requested_family, checkpoint.cursor, page_size
    );
    items := observed->'items';
    item_count := jsonb_array_length(items);
    SELECT coalesce(sum(calendar_scanned + event_scanned + source_scanned), 0) INTO shared_count
    FROM public.serverpod_calendar_timezone_scope_preparation
    WHERE upgrade_id = requested_upgrade;
    IF shared_count + item_count > 65536 THEN
        RAISE EXCEPTION 'Timezone delivery checkpoint exceeded the shared row limit';
    END IF;
    INSERT INTO public.serverpod_calendar_timezone_delivery_work
        (upgrade_id, scope_id, family, delivery_id, input_digest, classification)
    SELECT requested_upgrade, requested_scope, requested_family, (item->>'deliveryId')::uuid,
        decode(item->>'inputDigest', 'hex'), item->>'classification'
    FROM jsonb_array_elements(items) AS page(item)
    WHERE item->>'classification' <> 'terminal';
    GET DIAGNOSTICS review_count = ROW_COUNT;

    UPDATE public.serverpod_calendar_timezone_scope_preparation
    SET source_scanned = source_scanned + item_count
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope;
    UPDATE public.serverpod_calendar_timezone_delivery_checkpoint AS stored
    SET revision = checkpoint.revision + 1,
        last_page_size = page_size,
        cursor = coalesce((items->-1->>'deliveryId')::uuid, checkpoint.cursor),
        scanned = checkpoint.scanned + item_count,
        review_required = checkpoint.review_required + review_count,
        inventory_complete = observed->>'nextAfter' IS NULL
    WHERE stored.upgrade_id = requested_upgrade AND stored.scope_id = requested_scope
        AND stored.family = requested_family
    RETURNING stored.* INTO checkpoint;
    RETURN QUERY SELECT checkpoint.revision, checkpoint.scanned, checkpoint.review_required,
        checkpoint.inventory_complete;
END;
$capture$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_capture_timezone_delivery_inventory(uuid, bigint, bigint, text, bigint, integer)
FROM PUBLIC;

COMMIT;

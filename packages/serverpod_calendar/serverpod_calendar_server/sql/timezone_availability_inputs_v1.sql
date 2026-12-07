-- Apply once as schema owner after timezone_task_rule_inventory_v1.sql.
BEGIN;

CREATE FUNCTION public.serverpod_calendar_read_timezone_availability_inputs(
    requested_upgrade uuid,
    admitted_generation bigint,
    requested_scope bigint,
    after_rule uuid DEFAULT NULL,
    full_horizon boolean DEFAULT false
) RETURNS jsonb
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $read$
DECLARE
    activation public.serverpod_calendar_timezone_activation%ROWTYPE;
    preparation public.serverpod_calendar_timezone_scope_preparation%ROWTYPE;
    scope_key text;
    work record;
    content jsonb;
    overrides jsonb;
    geometry jsonb;
    opening_edits jsonb;
    items jsonb := '[]'::jsonb;
    last_rule uuid;
    next_after uuid;
BEGIN
    IF requested_upgrade IS NULL OR requested_scope IS NULL OR requested_scope <= 0 OR full_horizon IS NULL
    THEN
        RAISE EXCEPTION 'Invalid timezone availability proof page parameters';
    END IF;
    SELECT * INTO activation
    FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 FOR SHARE;
    IF NOT FOUND OR activation.mode <> 'maintenance' OR activation.preparation_aborting
        OR activation.generation IS DISTINCT FROM admitted_generation
        OR activation."pendingUpgradeId" IS DISTINCT FROM requested_upgrade
        OR activation."candidateCalculationProfile" IS DISTINCT FROM activation."activeCalculationProfile"
    THEN
        RAISE EXCEPTION 'Timezone availability proof requires the matching closed activation gate';
    END IF;
    SELECT * INTO preparation
    FROM public.serverpod_calendar_timezone_scope_preparation
    WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope;
    IF NOT FOUND OR NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_source_checkpoint
        WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
            AND family = 'availability' AND inventory_complete
    ) THEN
        RAISE EXCEPTION 'Timezone availability proof requires a completed availability inventory';
    END IF;
    SELECT "scopeKey" INTO scope_key
    FROM public.serverpod_calendar_scope
    WHERE id = requested_scope AND revision = preparation.captured_revision FOR SHARE;
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Timezone availability proof scope revision changed';
    END IF;
    IF after_rule IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_source_work
        WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
            AND family = 'availability' AND source_id = after_rule AND 'availabilityGeometry' = ANY(required_proofs)
    ) THEN
        RAISE EXCEPTION 'Timezone availability proof cursor does not belong to this inventory';
    END IF;

    FOR work IN
        SELECT source_id, source_revision FROM public.serverpod_calendar_timezone_source_work
        WHERE upgrade_id = requested_upgrade AND scope_id = requested_scope
            AND family = 'availability' AND 'availabilityGeometry' = ANY(required_proofs)
            AND (after_rule IS NULL OR source_id > after_rule)
        ORDER BY source_id LIMIT 2
    LOOP
        IF last_rule IS NOT NULL THEN
            next_after := last_rule;
            EXIT;
        END IF;
        SELECT data.content::jsonb, data."timingOverrides"::jsonb
        INTO content, overrides
        FROM public.serverpod_calendar_availability AS rule
        JOIN public.serverpod_calendar_availability_data AS data
            ON data."availabilityId" = rule.id AND data."calendarId" = rule."calendarId"
        JOIN public.serverpod_calendar_identity AS calendar ON calendar.id = rule."calendarId"
        WHERE rule.id = work.source_id AND rule.revision = work.source_revision
            AND rule."deletedAt" IS NULL AND calendar."deletedAt" IS NULL
            AND calendar."scopeKey" = scope_key;
        IF NOT FOUND OR jsonb_typeof(content->'openings') IS DISTINCT FROM 'array' THEN
            RAISE EXCEPTION 'Timezone availability proof rule or parent changed or could not be read';
        END IF;
        IF jsonb_array_length(content->'openings') > 128 THEN
            RAISE EXCEPTION 'Timezone availability proof exceeds the opening limit';
        END IF;

        -- The offline proof needs geometry and opening identity only.
        -- Retain array order. Export recurrence timing only for horizon proofs.
        geometry := jsonb_build_object(
            'validFrom', content->'validFrom',
            'validUntil', content->'validUntil',
            'validDuration', content->'validDuration',
            'hasOverrides', coalesce(overrides, '[]'::jsonb) <> '[]'::jsonb,
            'openings', (
                SELECT coalesce(jsonb_agg(jsonb_build_object(
                    'uid', opening->'uid',
                    'timing', opening->'timing',
                    'hasRecurrence', coalesce(opening->'recurrence', 'null'::jsonb) <> 'null'::jsonb
                        OR coalesce(opening->'periods', 'null'::jsonb) NOT IN ('null'::jsonb, '[]'::jsonb)
                ) || CASE WHEN full_horizon THEN jsonb_build_object(
                    'recurrence', opening->'recurrence',
                    'periods', opening->'periods'
                ) ELSE '{}'::jsonb END ORDER BY position), '[]'::jsonb)
                FROM jsonb_array_elements(content->'openings') WITH ORDINALITY AS entry(opening, position)
            )
        );
        IF full_horizon THEN
            geometry := geometry || jsonb_build_object('proofKind', 'availabilityHorizonCoverage');
        END IF;
        IF full_horizon AND geometry->'hasOverrides' = 'true'::jsonb THEN
            -- Only project opening identities, recurrence anchors, timing,
            -- and the cancellation bit. Hold back any dependent content.
            opening_edits := NULL;
            IF jsonb_typeof(overrides) = 'array' THEN
                IF jsonb_array_length(overrides) <= 128 AND (
                    SELECT coalesce(sum(
                        CASE WHEN jsonb_typeof(edit #> '{overrides,singles}') = 'array'
                            THEN jsonb_array_length(edit #> '{overrides,singles}') ELSE 0 END
                        + CASE WHEN jsonb_typeof(edit #> '{overrides,future}') = 'array'
                            THEN jsonb_array_length(edit #> '{overrides,future}') ELSE 0 END
                    ), 0)
                    FROM jsonb_array_elements(overrides) AS item(edit)
                ) <= 128 THEN
                    SELECT jsonb_agg(jsonb_build_object(
                        'openingUid', edit->'openingUid',
                        'hasCutoff', edit #>> '{overrides,cancelledFrom}' IS NOT NULL,
                        'singles', (
                            SELECT jsonb_agg(jsonb_build_object(
                                'originalStart', row->'originalStart',
                                'replacement', row->'replacement',
                                'cancelled', row->'cancelled',
                                'hasDependentContent', row->>'contentOverrides' IS NOT NULL
                                    OR row->>'sourceMetadata' IS NOT NULL
                            ) ORDER BY n)
                            FROM jsonb_array_elements(CASE
                                WHEN jsonb_typeof(edit #> '{overrides,singles}') = 'array'
                                THEN edit #> '{overrides,singles}' ELSE '[]'::jsonb END
                            ) WITH ORDINALITY AS item(row, n)
                        ),
                        'future', (
                            SELECT jsonb_agg(jsonb_build_object(
                                'originalStart', row->'originalStart',
                                'replacement', row->'replacement',
                                'hasDependentContent', row->>'contentOverrides' IS NOT NULL
                                    OR row->>'sourceMetadata' IS NOT NULL
                            ) ORDER BY n)
                            FROM jsonb_array_elements(CASE
                                WHEN jsonb_typeof(edit #> '{overrides,future}') = 'array'
                                THEN edit #> '{overrides,future}' ELSE '[]'::jsonb END
                            ) WITH ORDINALITY AS item(row, n)
                        ),
                        'hasInvalidShape', jsonb_typeof(edit #> '{overrides,singles}') IS DISTINCT FROM 'array'
                            OR jsonb_typeof(edit #> '{overrides,future}') IS DISTINCT FROM 'array'
                    ) ORDER BY position) INTO opening_edits
                    FROM jsonb_array_elements(overrides) WITH ORDINALITY AS items(edit, position);
                END IF;
            END IF;
            geometry := geometry || jsonb_build_object('openingEdits', opening_edits);
        END IF;
        IF octet_length(geometry::text) > 65536 THEN
            RAISE EXCEPTION 'Timezone availability proof exceeds the geometry size limit';
        END IF;
        items := jsonb_build_array(jsonb_build_object(
            'ruleId', work.source_id, 'ruleRevision', work.source_revision,
            'geometryJson', geometry::text,
            'inputDigest', encode(sha256(convert_to(geometry::text, 'UTF8')), 'hex')
        ));
        last_rule := work.source_id;
    END LOOP;

    RETURN jsonb_build_object(
        'upgradeId', requested_upgrade, 'generation', admitted_generation,
        'scopeId', requested_scope, 'scopeRevision', preparation.captured_revision,
        'preparationRevision', activation.preparation_revision,
        'current', jsonb_build_object('iana', activation."activeIanaRelease",
                                    'sha256', activation."activeArtifactDigest"),
        'candidate', jsonb_build_object('iana', activation."candidateIanaRelease",
                                      'sha256', activation."candidateArtifactDigest"),
        'profile', activation."activeCalculationProfile",
        'items', items, 'afterRule', after_rule, 'nextAfter', next_after
    );
END;
$read$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_read_timezone_availability_inputs(
    uuid, bigint, bigint, uuid, boolean
) FROM PUBLIC;

COMMIT;

-- Apply as schema owner after timezone_calendar_zone_scan_v1.sql.
-- Reapply before installing final activation cleanup if abort was installed earlier.
BEGIN;

-- Internal page deletion shared by pre-switch abort and post-switch cleanup.
-- Callers hold the exclusive activation lock and authorize the upgrade first.
CREATE OR REPLACE FUNCTION public.serverpod_calendar_discard_timezone_preparation_page(
    requested_upgrade uuid, page_size integer
) RETURNS integer
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $discard$
DECLARE
    removed integer;
    remaining integer;
    source_removed integer;
    event_removed integer;
    calendar_removed integer;
BEGIN
    removed := 0;
    IF to_regclass('public.serverpod_calendar_timezone_task_timing') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, task_id FROM public.serverpod_calendar_timezone_task_timing
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, task_id LIMIT page_size
        )
        DELETE FROM public.serverpod_calendar_timezone_task_timing AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.task_id = page.task_id;
        GET DIAGNOSTICS removed = ROW_COUNT;
    END IF;
    remaining := page_size - removed;
    IF to_regclass('public.serverpod_calendar_timezone_availability_geometry') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, rule_id FROM public.serverpod_calendar_timezone_availability_geometry
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, rule_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_availability_geometry AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.rule_id = page.rule_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_availability_horizon') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, rule_id FROM public.serverpod_calendar_timezone_availability_horizon
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, rule_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_availability_horizon AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.rule_id = page.rule_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_calendar_availability') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, calendar_id FROM public.serverpod_calendar_timezone_calendar_availability
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, calendar_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_calendar_availability AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.calendar_id = page.calendar_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_booking_group_review') IS NOT NULL THEN
        WITH page AS (
            SELECT grouping_digest FROM public.serverpod_calendar_timezone_booking_group_review
            WHERE upgrade_id = requested_upgrade ORDER BY grouping_digest LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_booking_group_review AS row USING page
        WHERE row.upgrade_id = requested_upgrade AND row.grouping_digest = page.grouping_digest;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_booking_review') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, calendar_id FROM public.serverpod_calendar_timezone_booking_review
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, calendar_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_booking_review AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.calendar_id = page.calendar_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_booking_overlap') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, calendar_id FROM public.serverpod_calendar_timezone_booking_overlap
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, calendar_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_booking_overlap AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.calendar_id = page.calendar_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_calendar_booking_coverage') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, calendar_id FROM public.serverpod_calendar_timezone_calendar_booking_coverage
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, calendar_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_calendar_booking_coverage AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.calendar_id = page.calendar_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_combined_coverage') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, calendar_id FROM public.serverpod_calendar_timezone_combined_coverage
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, calendar_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_combined_coverage AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.calendar_id = page.calendar_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_task_membership') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, task_id FROM public.serverpod_calendar_timezone_task_membership
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, task_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_task_membership AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.task_id = page.task_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_recurring_task_horizon') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, task_id FROM public.serverpod_calendar_timezone_recurring_task_horizon
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, task_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_recurring_task_horizon AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.task_id = page.task_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_alarm_plan_projection') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, delivery_id FROM public.serverpod_calendar_timezone_alarm_plan_projection
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, delivery_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_alarm_plan_projection AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.delivery_id = page.delivery_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_relative_alarm_evidence') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, delivery_id FROM public.serverpod_calendar_timezone_relative_alarm_evidence
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, delivery_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_relative_alarm_evidence AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.delivery_id = page.delivery_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_fixed_alarm_evidence') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, delivery_id FROM public.serverpod_calendar_timezone_fixed_alarm_evidence
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, delivery_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_fixed_alarm_evidence AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.delivery_id = page.delivery_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_organizer_transport') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, delivery_id FROM public.serverpod_calendar_timezone_organizer_transport
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, delivery_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_organizer_transport AS row USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.delivery_id = page.delivery_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_tz_followup_transport_stage') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, family, delivery_id FROM public.serverpod_calendar_tz_followup_transport_stage
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, family, delivery_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_tz_followup_transport_stage AS row USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.family = page.family
            AND row.delivery_id = page.delivery_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_followup_proof') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, family, delivery_id, side FROM public.serverpod_calendar_timezone_followup_proof
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, family, delivery_id, side LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_followup_proof AS row USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.family = page.family
            AND row.delivery_id = page.delivery_id AND row.side = page.side;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_organizer_refresh_stage') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, delivery_id FROM public.serverpod_calendar_timezone_organizer_refresh_stage
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, delivery_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_organizer_refresh_stage AS row USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.delivery_id = page.delivery_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_organizer_refresh_proof') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, delivery_id, side FROM public.serverpod_calendar_timezone_organizer_refresh_proof
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, delivery_id, side LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_organizer_refresh_proof AS row USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.delivery_id = page.delivery_id AND row.side = page.side;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_organizer_carry_forward') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, delivery_id FROM public.serverpod_calendar_timezone_organizer_carry_forward
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, delivery_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_organizer_carry_forward AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.delivery_id = page.delivery_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_organizer_checkpoint_evidence') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, delivery_id FROM public.serverpod_calendar_timezone_organizer_checkpoint_evidence
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, delivery_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_organizer_checkpoint_evidence AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.delivery_id = page.delivery_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_organizer_wire_evidence') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, delivery_id FROM public.serverpod_calendar_timezone_organizer_wire_evidence
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, delivery_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_organizer_wire_evidence AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.delivery_id = page.delivery_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_freebusy_command_binding') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, command_id FROM public.serverpod_calendar_timezone_freebusy_command_binding
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, command_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_freebusy_command_binding AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.command_id = page.command_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_freebusy_nonacceptance') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, delivery_id FROM public.serverpod_calendar_timezone_freebusy_nonacceptance
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, delivery_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_freebusy_nonacceptance AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.delivery_id = page.delivery_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_freebusy_acceptance') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, delivery_id FROM public.serverpod_calendar_timezone_freebusy_acceptance
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, delivery_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_freebusy_acceptance AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.delivery_id = page.delivery_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_freebusy_data_free') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, delivery_id FROM public.serverpod_calendar_timezone_freebusy_data_free
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, delivery_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_freebusy_data_free AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.delivery_id = page.delivery_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_freebusy_source_ref_evidence') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, delivery_id FROM public.serverpod_calendar_timezone_freebusy_source_ref_evidence
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, delivery_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_freebusy_source_ref_evidence AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.delivery_id = page.delivery_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_freebusy_snapshot_evidence') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, delivery_id FROM public.serverpod_calendar_timezone_freebusy_snapshot_evidence
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, delivery_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_freebusy_snapshot_evidence AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.delivery_id = page.delivery_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_delivery_work') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, family, delivery_id FROM public.serverpod_calendar_timezone_delivery_work
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, family, delivery_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_delivery_work AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.family = page.family AND row.delivery_id = page.delivery_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
        WITH page AS (
            SELECT checkpoint.scope_id, checkpoint.family
            FROM public.serverpod_calendar_timezone_delivery_checkpoint AS checkpoint
            WHERE checkpoint.upgrade_id = requested_upgrade AND NOT EXISTS (
                SELECT FROM public.serverpod_calendar_timezone_delivery_work AS work
                WHERE work.upgrade_id = checkpoint.upgrade_id AND work.scope_id = checkpoint.scope_id
                    AND work.family = checkpoint.family
            )
            ORDER BY checkpoint.scope_id, checkpoint.family LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_delivery_checkpoint AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.family = page.family;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_baseline_stage') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, family, source_id FROM public.serverpod_calendar_timezone_baseline_stage
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, family, source_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_baseline_stage AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.family = page.family AND row.source_id = page.source_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_retained_source_evidence') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, family, source_id FROM public.serverpod_calendar_timezone_retained_source_evidence
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, family, source_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_retained_source_evidence AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.family = page.family AND row.source_id = page.source_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_source_work') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, family, source_id
            FROM public.serverpod_calendar_timezone_source_work
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, family, source_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_source_work AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.family = page.family AND row.source_id = page.source_id;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
        remaining := page_size - removed;
        WITH page AS (
            SELECT checkpoint.scope_id, checkpoint.family
            FROM public.serverpod_calendar_timezone_source_checkpoint AS checkpoint
            WHERE checkpoint.upgrade_id = requested_upgrade AND NOT EXISTS (
                SELECT 1 FROM public.serverpod_calendar_timezone_source_work AS work
                WHERE work.upgrade_id = checkpoint.upgrade_id AND work.scope_id = checkpoint.scope_id
                    AND work.family = checkpoint.family
            )
            ORDER BY checkpoint.scope_id, checkpoint.family LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_source_checkpoint AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id AND row.family = page.family;
        GET DIAGNOSTICS source_removed = ROW_COUNT;
        removed := removed + source_removed;
    END IF;
    remaining := page_size - removed;
    IF to_regclass('public.serverpod_calendar_timezone_event_geometry') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, event_id FROM public.serverpod_calendar_timezone_event_geometry
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, event_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_event_geometry AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.event_id = page.event_id;
        GET DIAGNOSTICS event_removed = ROW_COUNT;
        removed := removed + event_removed;
    END IF;
    remaining := page_size - removed;
    IF to_regclass('public.serverpod_calendar_timezone_event_membership') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, event_id FROM public.serverpod_calendar_timezone_event_membership
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, event_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_event_membership AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.event_id = page.event_id;
        GET DIAGNOSTICS event_removed = ROW_COUNT;
        removed := removed + event_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_recurring_event_spans') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, event_id FROM public.serverpod_calendar_timezone_recurring_event_spans
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, event_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_recurring_event_spans AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.event_id = page.event_id;
        GET DIAGNOSTICS event_removed = ROW_COUNT;
        removed := removed + event_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_recurring_event_horizon') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, event_id FROM public.serverpod_calendar_timezone_recurring_event_horizon
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, event_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_recurring_event_horizon AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.event_id = page.event_id;
        GET DIAGNOSTICS event_removed = ROW_COUNT;
        removed := removed + event_removed;
        remaining := page_size - removed;
    END IF;
    IF to_regclass('public.serverpod_calendar_timezone_event_work') IS NOT NULL THEN
        WITH page AS (
            SELECT scope_id, event_id FROM public.serverpod_calendar_timezone_event_work
            WHERE upgrade_id = requested_upgrade ORDER BY scope_id, event_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_event_work AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
            AND row.event_id = page.event_id;
        GET DIAGNOSTICS event_removed = ROW_COUNT;
        removed := removed + event_removed;
    END IF;
    remaining := page_size - removed;

    WITH page AS (
        SELECT scope_id, calendar_id, reason
        FROM public.serverpod_calendar_timezone_calendar_findings
        WHERE upgrade_id = requested_upgrade
        ORDER BY scope_id, calendar_id, reason LIMIT remaining
    )
    DELETE FROM public.serverpod_calendar_timezone_calendar_findings AS row
    USING page
    WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id
        AND row.calendar_id = page.calendar_id AND row.reason = page.reason;
    GET DIAGNOSTICS calendar_removed = ROW_COUNT;
    removed := removed + calendar_removed;
    remaining := page_size - removed;

    IF remaining > 0 AND NOT EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_calendar_findings
        WHERE upgrade_id = requested_upgrade
    ) THEN
        WITH page AS (
            SELECT scope_id
            FROM public.serverpod_calendar_timezone_scope_preparation
            WHERE upgrade_id = requested_upgrade
            ORDER BY scope_id LIMIT remaining
        )
        DELETE FROM public.serverpod_calendar_timezone_scope_preparation AS row
        USING page
        WHERE row.upgrade_id = requested_upgrade AND row.scope_id = page.scope_id;
        GET DIAGNOSTICS remaining = ROW_COUNT;
        removed := removed + remaining;
    END IF;

    RETURN removed;
END;
$discard$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_discard_timezone_preparation_page(uuid, integer) FROM PUBLIC;

CREATE OR REPLACE FUNCTION public.serverpod_calendar_abort_timezone_preparation(
    requested_upgrade uuid,
    admitted_generation bigint,
    expected_preparation_revision bigint,
    page_size integer DEFAULT 64
) RETURNS TABLE (discarded integer, abort_complete boolean, preparation_revision bigint)
LANGUAGE plpgsql
SET search_path = pg_catalog
AS $abort$
DECLARE
    activation public.serverpod_calendar_timezone_activation%ROWTYPE;
    removed integer;
BEGIN
    IF requested_upgrade IS NULL OR expected_preparation_revision IS NULL
        OR expected_preparation_revision NOT BETWEEN 1 AND 9007199254740990
        OR page_size IS NULL OR page_size NOT BETWEEN 1 AND 64
    THEN
        RAISE EXCEPTION 'Invalid timezone preparation abort parameters';
    END IF;

    SELECT * INTO activation
    FROM public.serverpod_calendar_timezone_activation
    WHERE id = 1 FOR UPDATE;
    IF NOT FOUND OR activation.mode <> 'maintenance'
        OR activation.generation IS DISTINCT FROM admitted_generation
    THEN
        RAISE EXCEPTION 'Timezone preparation abort requires the matching closed activation gate';
    END IF;
    IF activation.last_aborted_upgrade = requested_upgrade
        AND activation.preparation_revision = expected_preparation_revision + 1
    THEN
        RETURN QUERY SELECT 0, true, activation.preparation_revision;
        RETURN;
    END IF;
    IF activation."pendingUpgradeId" IS DISTINCT FROM requested_upgrade
        OR activation.preparation_revision <> expected_preparation_revision
    THEN
        RAISE EXCEPTION 'Timezone preparation abort does not match the pending preparation';
    END IF;

    UPDATE public.serverpod_calendar_timezone_activation
    SET preparation_aborting = true,
        "updatedAt" = clock_timestamp() AT TIME ZONE 'UTC'
    WHERE id = 1 AND NOT preparation_aborting;

    removed := public.serverpod_calendar_discard_timezone_preparation_page(requested_upgrade, page_size);

    IF EXISTS (
        SELECT 1 FROM public.serverpod_calendar_timezone_scope_preparation
        WHERE upgrade_id = requested_upgrade
    ) THEN
        RETURN QUERY SELECT removed, false, activation.preparation_revision;
        RETURN;
    END IF;

    UPDATE public.serverpod_calendar_timezone_activation
    SET "pendingUpgradeId" = NULL,
        "candidateIanaRelease" = NULL,
        "candidateArtifactDigest" = NULL,
        "candidateCalculationProfile" = NULL,
        preparation_aborting = false,
        preparation_revision = activation.preparation_revision + 1,
        last_aborted_upgrade = requested_upgrade,
        "updatedAt" = clock_timestamp() AT TIME ZONE 'UTC'
    WHERE id = 1;
    RETURN QUERY SELECT removed, true, activation.preparation_revision + 1;
END;
$abort$;

REVOKE ALL ON FUNCTION public.serverpod_calendar_abort_timezone_preparation(
    uuid, bigint, bigint, integer
) FROM PUBLIC;

COMMIT;

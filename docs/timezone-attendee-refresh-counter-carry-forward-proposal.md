# Timezone activation for unchanged attendee REFRESH and COUNTER

PR #396 approved this extension of [ADR 0209](adr/0209-transactional-timezone-data-upgrade.md)
for outgoing attendee REFRESH and COUNTER deliveries. The implementation covers never-attempted commands whose exact packet and
required invitation source can be validated under both builds.

- Capture complete delivery inventories under the closed gate.
  Bind the actual private attendee, immutable command, exact saved
  route and organizer, current invitation and pinned source, original
  occurrence where present, and original retry and expiry window.
  Require an empty attempt ledger and no held or historical lease.
- Use the existing method-specific worker checks under both builds
  to reproduce the exact submission. REFRESH preserves the selected
  invitation version and exact occurrence requested. COUNTER preserves
  the proposed timing, selected source version, command and exact
  original where present. Check the relevant named zones and source
  projections without adopting or editing the invitation.
- Require fresh actor-free coordinated authority for the private
  source and the actual organizer route. Repeat the current decision
  inside the locked owner activation transaction. A successful keep
  leaves the delivery, private command, source, versions and attempts
  untouched. The candidate worker rechecks ordinary eligibility
  before using the exact retained message and delivery key.
- Changed or inconclusive packets, stale source or routes, previous
  attempts, and unresolved handoffs remain blocked until a separate
  disposition is implemented.

## Maintenance entry points

The [capture SQL](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_attendee_response_inputs_v1.sql)
binds the private retained row, selected invitation and source. Both builds
call `CalendarModule.checkTimezoneAttendeeFollowup` in a trusted
transaction under the closed gate. The host supplies the exact reviewed
input digest and its coordinated authority digest for each side. Both
sides load the invitation and route from the saved private command and
repeat the existing worker checks. The extra source authorization uses an
actor-free read-source decision under the same coordinated transaction.

The owner calls the current build again in the same transaction that
invokes the [activation procedure](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_final_activation_v1.sql).
The `attendeeFollowups` input maps `attendeeRefresh` and `attendeeCounter`
to exact delivery IDs and their current and candidate authority digests.
The preflight compares both recorded projections and requires the current
proof to have been checked in the activation transaction. It rejects
unreviewed or extra entries. The regular workers continue using the same
packet, delivery ID and expiry after reopen.

## Validation scope

The PostgreSQL fixtures cover ordinary and detached capture, an exact
source pin, stale route or source, retained attempt history, transaction
freshness and zero delivery writes. The existing worker integration tests
cover ordinary and recurring eligibility, synthetic transport, retry and
withdrawal. A live handoff of these queued rows during a two-host timezone
switch remains open.

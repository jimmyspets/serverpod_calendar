# Timezone activation withdrawal of changed free/busy snapshots

This proposal implements the changed-packet withdrawal rule in
[ADR 0209](adr/0209-transactional-timezone-data-upgrade.md) for a queued
free/busy publish or share snapshot. It requires positive evidence that
the saved UTC snapshot is no longer equivalent under the candidate. The
maintainer approved the design in PR #373.

- Recheck the complete captured recipient set and exact immutable
  command, published packet, method, source references and retained
  snapshot proof under the closed gate. Require a current changed
  outcome on both exact-build inputs and an explicit coordinated host
  decision to withdraw the affected snapshot. Missing source evidence,
  inconsistent saved values and unknown outcomes block this action.
- A pending sibling may be withdrawn only after exact evidence confirms
  it was never claimed, attempted or handed off. Existing terminal
  siblings keep their accepted receipts and exact history. A staged
  verified acceptance uses the separately approved acceptance action in
  the same transaction. An active claim, prior unverified attempt, or
  ambiguous provider outcome blocks the entire command.
- Mark the exact affected pending siblings withdrawn with a private
  timezone-change reason, preserve their keys and immutable packet, and
  write one shared command terminal timestamp when no pending sibling
  remains. Avoid any validation identity rewrite or new delivery intent
  for this snapshot. Count each changed row and scope once and apply the
  checked disposition in the same activation transaction. Abort
  discards the private stages and leaves live state untouched.
- A replacement needs a new explicit ordinary publish or share action
  after reopen. The new action checks candidate sources, current
  authority and route through the ordinary service. The old attempt
  history and packet remain subject to the existing retention policy.

Use `withdrawalAuditDigests` on
`CalendarModule.timezoneFreeBusyCommandBinding` with the exact no-handoff
audit digest for every affected pending sibling. Maintenance rechecks
the existing host withdrawal policy against the actual packet, source
and route. The combined preflight counts each withdrawal and its audit
row, plus one command closure. The owner-only
[free/busy write step](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_freebusy_activation_write_v1.sql)
stores the reason and opaque audit references in a private row keyed by
delivery. The receipt contains no packet or recipient data and is
deleted when normal retention removes its delivery.

Use synthetic transport and test complete withdraw, mixed verified
acceptance, changed snapshot with missing host authority, stale proof,
unresolved handoff, terminal sibling preservation and rollback after a
later write fails. The candidate must never dispatch the withdrawn
packet.

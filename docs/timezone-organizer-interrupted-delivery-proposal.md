# Timezone activation for interrupted organizer deliveries

This proposal covers interrupted organizer invitation and information
delivery under [ADR 0209](adr/0209-transactional-timezone-data-upgrade.md).
Use exact transport evidence to resolve the existing delivery. Keep
unknown or conflicting outcomes blocked. The maintainer approved the
design in PR #377.

## Proposed dispositions

- Capture the current publication, exact saved packet and route, delivery
  key, lease fence and complete bounded attempt ledger. Require a drained
  or expired claim with an interrupted latest attempt. Each stage binds
  its coordinated host verification to both artifacts and those exact
  facts. Staging and replay leave live work untouched.
- Verified acceptance requires a receipt for the exact interrupted
  attempt and a confirmed delivery key and packet. Mark the existing
  delivery accepted in the activation transaction, clear the drained
  lease and preserve the original attempt observations. Retain the
  verified receipt as a separate private audit tied to the delivery and
  its existing retention.
- Verified non-acceptance requires a positive result for every observed
  attempt and retry time and attempts remaining. Rerun the existing
  organizer wire, both checkpoint and current host source and route
  checks. Retry the same delivery key, packet and route, preserve the
  attempt count and fence, and clear only the drained lease if needed.
  A changed or unprovable packet needs a separate withdrawal action.
- Reconcile the complete published roster under the final locks. Use the
  existing worker's completion rule once per publication. When all
  deliveries are terminal, record accepted, partial or notAccepted from
  the final sibling outcomes. With any eligible pending sibling, leave
  the publication open. Apply receipt inserts, terminal and retry
  updates, aggregate writes, scope revisions and the activation receipt
  together within the approved budgets.

## Implementation

The [transport stage](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_organizer_transport_v1.sql)
captures the full ledger and binds the positive audit to both artifacts.
For retry, pass its audit digest to the trusted
`CalendarModule.stageTimezoneOrganizerCarryForward` and
`CalendarModule.checkTimezoneOrganizerCarryForward` calls. They reuse
the worker's coordinated source and route authority and its configured
attempt limit.

The owner activation input accepts an organizer delivery map. Unattempted
delivery proofs retain their string authority values. Verified acceptance
uses an object with `auditDigest`. Retry uses `auditDigest`,
`authorityDigest` and `retryLimit`. The
[organizer plan](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_organizer_activation_preflight_v1.sql)
checks the full roster before charging closure and delivery writes. The
[write step](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_organizer_activation_write_v1.sql)
keeps the original attempt record and stores an acceptance audit under
the delivery's retention. An accepted sibling and a separately verified
retry can share one publication without closing it early.

## Acceptance

Use synthetic transport to exercise verified acceptance, a settled
non-acceptance ledger, stale audit or route, active claim, incomplete
attempt ledger, conflicting provider results and a publication with both
accepted and retryable deliveries. Verify rollback and exact activation
receipt replay. After reopen, only the matching candidate worker may
claim the existing eligible delivery.

The [changed packet withdrawal proposal](timezone-organizer-changed-withdrawal-proposal.md)
covers a separate decision for deliveries whose candidate projection changes.

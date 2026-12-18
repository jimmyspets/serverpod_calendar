# Timezone activation for unchanged organizer ADD and DECLINECOUNTER

This proposed ADR 0209 slice keeps eligible, never-attempted organizer
ADD and DECLINECOUNTER deliveries queued when both artifact builds can
reproduce the exact same submission and authorize its source and route.

- Capture every unresolved delivery in those two families under the
  closed gate. Require a current immutable source, an empty attempt
  history, no lease or previous claim, and the original retry and
  expiry window. Bind the exact scope, delivery key, current artifact,
  candidate artifact and preparation revision.
- For ADD, bind the still-active addition, its original occurrence,
  the authoritative published recurring basis, native source and
  complete pinned ADD roster and routes. Use the existing worker
  checks for membership, addition content and the actual outgoing ADD.
- For DECLINECOUNTER, bind the already-declined exact proposal, the
  verified proposer and original where present, its current published
  REQUEST and the existing private decline route. Reuse its distinct
  method-specific dispatch policy. No other attendees participate.
- Each artifact's read-only worker check must reproduce the exact
  saved wire and required source projection. Keep the delivery only
  with a current coordinated host decision in the locked activation
  transaction. Recheck the complete inventory and exact reviewed input.
  A verified keep writes no delivery, source, reply or attempt rows.
- The candidate worker rechecks ordinary eligibility after reopen.
  Changed or inconclusive payloads, stale or incomplete capture,
  interrupted attempts and unresolved handoffs remain blocked until a
  separate disposition is implemented.

Validate stable bytes, route and source pins, exact detached originals,
absent attempts, no-op persistence, stale authority, partial ADD roster,
wrong proposal, and a candidate worker with a synthetic transport.

## Implementation

The [capture SQL](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_organizer_followup_inputs_v1.sql)
binds the unchanged pending delivery to its actual source, event,
meeting, publication, exact wire, artifact pair and attempt ledger.
ADD also binds its entire published roster, including each route.

Use `CalendarModule.checkTimezoneOrganizerFollowup` on each compiled
build with the captured input digest and the coordinated host's
current authority digest. It runs the existing method-specific worker
source and route checks without claiming a delivery or calling
transport. It fingerprints the exact submission and the pinned
offset and daylight data for each zone used by its native and wire
sources. Different fingerprints block activation.

Repeat the current-build check inside the locked owner activation
transaction. Supply `organizerFollowups` in the owner activation input,
keyed by `organizerAdd` or `organizerCounterDecline`, then exact
delivery ID. The entry contains `currentAuthorityDigest` and
`candidateAuthorityDigest`. The owner rechecks inventories and the
source capture against both proofs. A successful keep makes no
change to the delivery, source, retry window or attempts. Abort and
post-activation cleanup remove the private preparation proofs.

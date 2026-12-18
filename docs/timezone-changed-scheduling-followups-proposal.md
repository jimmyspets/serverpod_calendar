# Timezone activation withdrawal for changed scheduling follow-ups

Approved in PR #398 under [ADR 0209](adr/0209-transactional-timezone-data-upgrade.md).
This applies to organizer ADD and DECLINECOUNTER and attendee ordinary
and finite-suffix REPLY, REFRESH and COUNTER. Existing [organizer
publication withdrawal](timezone-organizer-changed-withdrawal-proposal.md)
and [organizer REFRESH dispositions](timezone-organizer-refresh-proposal.md)
continue to handle their respective queues.

## Evidence required

- Complete the locked delivery inventories and bind the exact current
  command, packet, recipient and route, pinned source, original identities,
  current private state, retry window and empty attempt history. For a
  finite suffix require all ordered target revisions and source pins.
- The current build verifies the existing exact worker submission and
  coordinated authority over each affected source and route. The paired
  artifact proof supplies positive evidence that a required saved wire or
  source timezone projection changes. Bind both artifact identities, the
  same exact captured input, and the changed projection. An unavailable
  check, opaque parser error, differing metadata alone, stale authority or
  an unknown result cannot establish a changed projection.
- Require explicit coordinated owner approval for each exact delivery and
  verified absence of an unresolved handoff. Verify that the delivery has
  never been attempted or leased, that its attempt ledger is empty, and
  that the host's available transport evidence agrees. Changes to the
  capture or transport evidence require review again.
- Repeat the current approval and exact capture in the same transaction
  that applies the activation. Reuse the activation accounting for the
  actual terminal writes and reject incomplete or extra dispositions.
  A concurrent sibling, target, route or attempt change fails the entire
  transaction. An exact committed activation retry returns its receipt.

## State after activation

Mark only the approved delivery rows terminal using the applicable existing
withdrawal state and retain their original packet, command, source evidence,
route, and retry identity. For current ordinary or suffix REPLY state,
update the corresponding delivery outcome with the existing worker semantics
and retain choice, stamp, original and revision. Preserve organizer schedules,
other roster members, attendee proposals and accepted event or invitation
state. Perform no submission, claim, version allocation or automatic
replacement. Use the existing explicit command paths for any later send.

These rules leave previously attempted and unresolved handoffs fenced for
a separate audited disposition.

## Validation

Test exact positive differences with both synthetic builds and fail closed
on equivalent or unavailable results. Check ordinary and suffix response
state, organizer sibling isolation, stale approval and source, attempt and
route changes, interrupted activation, atomic write limits and exact
receipt retry. Rehearse a candidate worker after reopen and verify that
the withdrawn packet has no transport attempt while independent work can
still dispatch.

## Implementation entry points

Install the [follow-up proof and write procedures](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_organizer_followup_proof_v1.sql)
after the organizer and attendee capture SQL and before final activation.
Call `CalendarModule.checkTimezoneFollowupWithdrawalCandidate` on the
exact candidate build. It reads the stored wire, source, and relevant
zone keys and computes their candidate fingerprint. This result cannot
authorize an unchanged delivery. A failed parse or unresolved named zone
provides no positive proof.

In the owner activation transaction call the appropriate current-build
`CalendarModule.checkTimezoneOrganizerFollowup`,
`CalendarModule.checkTimezoneAttendeeResponse`, or
`CalendarModule.checkTimezoneAttendeeFollowup` with the reviewed input,
the coordinated authority digest, and the explicit `withdrawalAuditDigest`.
The digest identifies the host's approval and no-handoff evidence for the
exact reviewed delivery. Supply the same case in `followupWithdrawals`,
keyed by family and delivery ID with `currentAuthorityDigest` and
`noHandoffAuditDigest`. The current check must be from the same
transaction. The locked planner requires an exact unequal artifact
projection, consumes each pending disposition once, and counts delivery
and current response-state writes. A successful write leaves the
original command, attempt history and packet available to existing
retention rules. The committed activation receipt binds all withdrawal
decisions through the request digest.

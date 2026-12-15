# Timezone activation for interrupted scheduling follow-ups

Approved in PR #400 under [ADR 0209](adr/0209-transactional-timezone-data-upgrade.md).
This applies to organizer REFRESH, ADD and DECLINECOUNTER and attendee
ordinary and finite-suffix REPLY, REFRESH and COUNTER. Existing
[interrupted organizer publication](timezone-organizer-interrupted-delivery-proposal.md)
and [free/busy transport](timezone-freebusy-nonacceptance-proposal.md)
procedures cover their own queues.

## Required transport and owner evidence

Capture the exact immutable command, delivery key, source, saved wire,
recipient and route, delivery state, retry window and complete bounded
attempt ledger for the captured scope. Bind any drained lease token,
attempt number and existing fence. Require the exact scope revision,
the two artifact identities, and a fresh coordinated host decision in
the owner activation transaction. A live lease, missing or ambiguous
attempt, conflicting transport observations, unstable route or
unavailable authority blocks activation. Preserve the observed attempt
ledger, signed or opaque evidence references and retained source pins.

- **Verified acceptance** requires authoritative acceptance of the
  exact attempted delivery key, saved packet and recorded recipient
  route. Resolve its delivery to the existing accepted outcome and
  remove the drained claim. Store a separate private, bounded audit for
  the exact accepted attempt until the delivery's normal retention
  removes it. Apply the worker's existing current-state guard before
  propagating the outcome to any private REPLY state. Preserve a later
  pending or terminal command if it superseded the accepted one.
- **Verified retry** requires definitive non-acceptance for every
  attempted handoff, positive equivalence of the packet and its pinned
  source in both builds, and fresh method-specific worker and route
  authorization. Require remaining time and attempt capacity under
  that worker's existing retry rules. Keep the original delivery key,
  packet, route, numbers, historical fence and ledger. Remove only the
  drained claim and leave the same work eligible for the candidate
  worker through its regular acquisition path.
- **Verified withdrawal** after attempts requires definitive
  non-acceptance for the entire exact ledger plus the positive changed
  projection and coordinated withdrawal evidence used for
  [unattempted changed follow-ups](timezone-changed-scheduling-followups-proposal.md).
  Preserve history and update only the approved terminal delivery
  outcome and any matching current REPLY state. Exhausted or otherwise
  unresolved rows require explicit review and cannot be used to retry.

Use the existing final owner receipt, global row and byte limits, and
separate candidate probe and reopen. A stable activation retry returns
the same receipt and must never record acceptance or send again.
No transport occurs during activation. The host supplies verified
evidence through a trusted maintenance transaction. The rehearsal uses
a synthetic transport capable of proving acceptance and non-acceptance.

## Validation

Exercise loss before and after submission, same exact retry bytes and
key, a superseded personal response, a failed suffix target check, a
mixed ADD roster, expired claims and retained fencing. Cover incomplete
or conflicting transport history, stale route or source, repeated
activation and failure after partial writes. Verify behavior through
two independently running artifact builds before claiming a live
handoff.

## Owner maintenance

Install the [transport procedures](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_scheduling_followup_transport_v1.sql)
after delivery inventories and before the follow-up source readers and
final activation. Use
`serverpod_calendar_read_timezone_followup_transport_packet` to capture
the exact delivery key, route, packet and bounded attempt ledger. The
transport verifier attests the returned input digest. A report names
either the exact accepted attempt and its receipt or every observed
attempt with definitive non-acceptance.

For retry or withdrawal, use the interrupted mode of
`serverpod_calendar_read_timezone_scheduling_followup` and pass its
exact source digest to
`CalendarModule.checkTimezoneInterruptedFollowupSource` on both builds.
The current build repeats authorization in the owner transaction.
A retry requires both builds to approve the exact original submission
within the worker's remaining attempts. A withdrawal compares the
validated current projection to the candidate projection and requires
positive change.

Stage the current coordinated transport report in that same transaction
with `serverpod_calendar_stage_timezone_followup_transport`. The
`followupTransport` activation field maps family and delivery ID to the
exact audit digest from this stage. Activation recaptures the audit
inputs, applies the state and claim changes and records the private
audit transactionally. Audit retention follows the existing delivery
through a cascading foreign key. The attempt rows remain intact.

# Timezone upgrade free/busy request and refusal carry-forward

The maintainer approved this design in PR #355. It covers queued data-free VFREEBUSY REQUEST and refusal
deliveries under [ADR 0209](adr/0209-transactional-timezone-data-upgrade.md).
Both use an exact saved UTC window and have no saved busy snapshot.

## Evidence and authority

- Require completed free/busy inventory, an exact current command and
  route, an unexpired queued delivery with no lease or receipt, and zero
  attempts in both the counter and the complete attempt ledger.
- Check the exact saved packet and digest on both reviewed builds.
  Verify its method, UID, timestamp, mailbox, recipient and fixed UTC
  window. A request requires an empty free/busy body. A refusal requires
  an empty body and the recorded denial code `3.8`. Reject snapshot data and a
  saved occurrence timezone binding in either action.
- Reuse the free/busy worker's method-specific authorization in the
  coordinated maintenance transaction. For a refusal, also require the
  exact current retained request and head, with matching UID, window,
  mailbox and verified route. Authorize the original denial semantics
  and route again without generating a new reply.
- Stage one exact disposition per eligible delivery. Bind it to the
  captured artifacts, command and source proofs, immutable payload and
  route digests, and an opaque current host authority digest. A missing,
  changed or declined input blocks participation. An exact retry uses the
  prior disposition. Bounded abort and post-commit cleanup remove it
  before its delivery work row.

## Activation and acceptance

The final transaction rechecks each disposition and coordinated authority
under the activation and scope locks. It charges zero live write rows or
bytes for an unchanged data-free command and delivery. The candidate
worker rechecks ordinary eligibility and acquires a lease after reopen.
Uncertain transport, previously attempted work and expired packets require
separate dispositions before activation.
The [approved acceptance reconciliation design](timezone-freebusy-accepted-transport-proposal.md)
covers the case where the host can verify an interrupted submission's
acceptance against the exact attempt.

Exercise request and refusal, a stale refused request head, changed UID,
window, route or policy, unexpected snapshot data, a prior attempt,
expiry, exact retry, interrupted staging and ordered cleanup. Verify the
same command bytes, delivery key and history across a two-artifact
switch with synthetic transport.


## Maintenance entry points

Read the evidence digest with
`serverpod_calendar_read_timezone_freebusy_data_free`. Run
`CalendarModule.reviewTimezoneFreeBusyDataFree` on each exact build
with the pending generation configured for maintenance. The report
identifies the compiled artifact and the checked evidence digest.
The worker checks the packet, current request head where required,
and live source and route authority. Only the trusted host runs these
checks, with a coordinated policy.

Stage both reports and the host authority digest through the owner-only
`serverpod_calendar_stage_timezone_freebusy_data_free` function.
In the final coordinated transaction, reauthorize the current packet
and route and pass the current authority digest in the activation
preflight's data-free map keyed by delivery UUID. Pending attempts or
missing decisions still block activation. The stage and preflight
write no live command or delivery data.

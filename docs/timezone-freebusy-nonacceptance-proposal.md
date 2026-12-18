# Timezone upgrade free/busy non-acceptance reconciliation

The maintainer approved this design in PR #361. It covers interrupted free/busy attempts when the host can
verify that none of the attempts for the exact delivery reached provider
acceptance. It extends [ADR 0209](adr/0209-transactional-timezone-data-upgrade.md).
An audit gap or an ambiguous result blocks this disposition.

## Evidence and disposition

- Bind the verified non-acceptance evidence for every captured attempt
  to the exact command, delivery identity, immutable packet digest,
  verified route, delivery generation, and current lease fence. Require
  a complete bounded ledger and a trusted coordinated host audit.
  Missing outcomes or a transport timeout never establish non-acceptance.
- Require the prior workers to be stopped and the active claim drained.
  The exact packet must remain eligible, with a current source and
  route, an unexpired deadline, and remaining attempts. Reuse the
  existing method-specific authorization and proof. Publish and share
  require the equivalent snapshot and command-binding rewrite. Requests
  and refusals require the existing data-free wire and source proofs.
- Stage a typed disposition under the maintenance gate. Keep the
  existing packet, delivery identity and idempotency key, generation,
  attempt count, history, and lease fence. Exact retries replay the
  same disposition. Conflicting evidence requires new preparation.
- In the final transaction, recheck all captured facts and the latest
  coordinated audit. Clear an expired verified lease and restore
  the eligible queued state. Preserve the existing retry time if it
  still fits before expiry. Count the delivery write when required
  and combine it with any command binding rewrite in the activation
  budget. The candidate worker rechecks ordinary authority and takes
  a new fenced lease only after reopen.

## Acceptance

Use synthetic transport to exercise verified non-acceptance on each
attempt, a missing or ambiguous audit result, a live claim, expired or
exhausted work, changed source and route, exact receipt replay, and
rollback on a later activation failure. Verify unaffected receipts
and attempts remain byte-for-byte unchanged and that the candidate
worker reuses the same delivery key after reopen.

## Transport audit stage

The schema owner reads the exact interrupted attempt basis with
`serverpod_calendar_read_timezone_freebusy_nonacceptance`. The current
retry limit is supplied from the trusted host configuration. The result
binds the complete attempt IDs, delivery and route, lease fence, and
remaining retry window. The host verifies transport and submits an
explicit `notAccepted` outcome for every returned attempt ID to
`serverpod_calendar_stage_timezone_freebusy_nonacceptance`, alongside
the exact binding digest and opaque coordinated audit digest.

The retained stage rejects a conflicting accepted outcome. The recheck
returns the planned lease-reset cost. Ordinary source, packet and route
authority still have to pass before the final writer can consume the
plan. Staging, replay and recheck leave live work untouched.

For requests and refusals, pass the verified audit digest to
`CalendarModule.reviewTimezoneFreeBusyDataFree` on both exact builds.
The worker uses the configured retry limit and revalidates the packet,
source and route under coordinated host authority. Stage the resulting
reports with the exact audit reference. The activation preflight counts
an expired-lease reset once and leaves an already queued delivery's
row alone.

For publish and share, the exact retry audit also binds the equivalent
snapshot and source-reference proofs. Supply retry audit digests by
delivery to `CalendarModule.timezoneFreeBusyCommandBinding`. The
worker rechecks source and route authority under the exact old build
and uses the configured retry limit. Activation preflight matches each
audit to the checked command stage and counts the command validation
identity rewrite and delivery lease reset independently. The final
writer must apply both plans in the activation transaction.

The [sibling disposition proposal](timezone-freebusy-sibling-composition-proposal.md)
covers commands with both a verified acceptance and a separately eligible
pending delivery.

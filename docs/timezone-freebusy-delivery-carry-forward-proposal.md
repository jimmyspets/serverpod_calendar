# Timezone upgrade free/busy delivery carry-forward proposal

The maintainer approved this design in PR #349. It covers queued free/busy publish and share deliveries under
[ADR 0209](adr/0209-transactional-timezone-data-upgrade.md). It retains an
exact saved packet only when the old and candidate builds produce the
same authorized snapshot for its saved window.

## Required evidence

- Require completed free/busy delivery inventory and the exact queued
  row with zero attempts, no receipt or lease, and time remaining on
  both the command and delivery. A recorded attempt blocks this action
  even when the delivery counter is zero.
- Require the saved snapshot projection to match both artifact builds
  for the exact saved window, and the complete source-reference proof
  to match the saved command. Bind both results to the same captured
  command, delivery and artifact pair. Recheck the original command's
  content, delivery identity and current source revisions.
- Reuse the free/busy delivery worker's method-specific source and
  route authorization without acquiring a lease, recording an attempt
  or submitting transport. Verify complete current authorization for
  all source calendars and the exact recipient route. Require the host
  to coordinate these decisions with activation. A host that cannot
  coordinate an input cannot authorize this disposition.
- A changed snapshot, expired command or delivery, ambiguous attempt,
  stale source, or changed or denied route blocks this action. Request
  and refusal deliveries need their own source and authority proof.

## Staging and activation

The evidence reader is available under the closed gate. The approved
[command binding amendment](timezone-freebusy-command-binding-proposal.md)
accounts for changing the saved command's timezone validation identity.
The delivery row and packet carry forward unchanged.

The owner stages one disposition per eligible delivery and binds it
to the exact upgrade, scope, command, saved source and projection
proofs, and an opaque coordinated host authority digest. Keep source
values, addresses, credentials and packet bytes out of the stage.
Exact retries return the stored result. Conflicting evidence requires
a new preparation. Remove the stage before deleting its referenced
delivery work during abort or post-commit cleanup.

The final locked activation transaction rechecks the full binding and
the host's current authority, using database time for expiration. It
keeps the existing packet, delivery key, generation, and retry state.
The command binding amendment counts the associated validation identity
rewrite once per command.
The candidate worker performs its ordinary authorization and fenced
claim only after the separate reopen. Changed deliveries and unresolved
transport attempts remain blocked pending approved dispositions.

## Acceptance

Exercise publish and share, saved-window mismatch, missing or hidden
source coverage, an added source, a changed source revision or route,
an attempt ledger entry with no attempt counter, expiry, authorization
revocation, exact retry, interrupted staging and cleanup. Use only
synthetic transport and compare the queued rows before and after the
switch.

Use `CalendarModule.authorizeTimezoneFreeBusyCarryForward` from the
host's coordinated owner transaction on the exact old build. It requires
the reviewed evidence digest and the saved command identity for that
build, then runs the ordinary worker checks against the current source
and route. The call leaves the command and delivery rows untouched.

# Free/busy command binding at timezone activation

This design amendment covers the queued publish and share disposition
approved in PR #349 and amended by the maintainer in PR #351 under [ADR 0209](adr/0209-transactional-timezone-data-upgrade.md).
The [delivery worker](../packages/serverpod_calendar/serverpod_calendar_server/lib/src/calendar_free_busy_exchange_worker.dart)
requires the saved command's timezone identity to match its compiled
occurrence timezone identity. A different compiled artifact changes that
identity even when the exact saved snapshot stays equivalent.

## Approved activation write

- Before staging, verify the stored identity against the exact old
  build. Read the candidate occurrence timezone identity from the
  exact candidate build and bind it to the reviewed candidate release,
  artifact digest and calculation profile. The occurrence identity hashes
  the runtime timezone material and is independent of the artifact SHA-256
  stored on the activation gate.
- Stage one typed command-binding rewrite per command, with the old and
  candidate identities, exact snapshot and source proofs, command scope,
  and every pending sibling delivery disposition. The old build runs the
  worker's ordinary dispatch authorization and source fingerprint checks
  under the same coordinated host transaction. A missing, conflicting,
  unresolved or attempted sibling blocks the rewrite. Terminal siblings
  retain their historical results.
- In the final locked transaction, recheck every pending delivery and
  its exact route, authorization, expiration and attempt ledger.
  Verify the saved command still matches the complete staged inputs.
  Change only the command's timezone validation identity when the target
  differs. Preserve its packet, generation, idempotency keys, source
  references, receipts, and delivery and attempt rows. Count one live
  row per distinct rewritten command and charge the complete replacement
  identity value to the activation write budget.
- Keep the candidate worker's strict artifact comparison. It may claim
  the queued delivery after the separate reopen only if its normal
  authorization and source checks still pass. Rollback uses a fresh
  upgrade and the same full proof and rewrite checks.

## Acceptance

Verify the command and sibling coverage reject stale identity, missing
or unresolved work, changed target identity and duplicated rewrite
accounting. Exercise unchanged packets across two distinct builds,
including generation fencing, rollback, and a process lost on either
side of the activation commit. Compare the command, source references,
delivery rows and attempt history before and after the switch. Verify
the exclusive activation transaction rolls back the binding change on
any later failure.

## Maintenance entry points

Run `dart run packages/serverpod_calendar/serverpod_calendar_server/tool/timezone_compiled_identity.dart`
from each reviewed build. The report supplies the compiled IANA release,
artifact SHA-256, calculation profile and runtime occurrence identity.

`CalendarModule.timezoneFreeBusyCommandBinding` runs on the old build in
the trusted host's coordinated transaction. It runs the existing worker
source and route checks for each reviewed delivery and stages or rechecks
one command binding against the candidate build report. Pass the current
opaque host authority digest and the reviewed carry-forward digest for
every pending sibling. An exact retry returns the saved stage's accounting.
Abort and post-commit cleanup discard the private stage.

After obtaining fresh coordinated host authorization for each pending
delivery, call `serverpod_calendar_preflight_timezone_freebusy_command_bindings`
in the final transaction with the authority inputs keyed by command UUID.
It locks the complete captured scope set, verifies each completed free/busy
checkpoint, and rechecks every staged command. It returns the exact
command rewrites, affected scope IDs, row count and byte count. The final
activation writer must consume these results under the same lock and
apply the bindings with the artifact and receipt commit. A request,
refusal or unresolved attempt remains a blocker for this preflight.
The [data-free carry-forward proposal](timezone-freebusy-data-free-carry-forward-proposal.md)
covers the separate request and refusal disposition.

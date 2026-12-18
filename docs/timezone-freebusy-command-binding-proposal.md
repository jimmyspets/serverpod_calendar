# Free/busy command binding at timezone activation

This design amendment covers the queued publish and share disposition
approved in PR #349 under [ADR 0209](adr/0209-transactional-timezone-data-upgrade.md).
The [delivery worker](../packages/serverpod_calendar/serverpod_calendar_server/lib/src/calendar_free_busy_exchange_worker.dart)
requires the saved command's timezone identity to match its compiled
occurrence timezone identity. A different compiled artifact changes that
identity even when the exact saved snapshot stays equivalent.

## Proposed activation write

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

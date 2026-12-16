# Coordinated host maintenance and nonempty timezone handoff rehearsal

Approved in PR #402 under [ADR 0209](adr/0209-transactional-timezone-data-upgrade.md).
Use two independently compiled synthetic artifact builds against one
disposable database. Exercise the approved maintenance APIs and owner
activation with real recorded work and transport outcomes.

## Host authority and maintenance

- Keep policy and routing decisions in the trusted example rehearsal
  host. Decide using the actual scope, command, source, route, and target.
  Read and lock the corresponding policy and route rows in the same
  database transaction used by each maintenance operation. Policy or
  route revocation must contend on those rows. Keep this synthetic
  policy separate from the example's ordinary fresh-check mode.
- Drive maintenance through an explicitly test-only local entry point
  and a disposable synthetic database. Perform read-only proof stages
  on the matching artifact. The current build repeats its guarded
  authority checks and calls owner activation in one transaction. Read
  the committed receipt with the exact candidate build and reopen only
  after bounded cleanup and recorded reconciliation.
- Exercise nonempty pending and interrupted organizer and attendee
  queues. Produce work through the existing command and worker paths.
  Use controlled synthetic transport for provider acceptance,
  definitive non-acceptance, and unavailable or conflicting outcomes.
  Verify that protected or wrong-generation workers cannot submit while
  admission is closed, and that eligible work after reopen keeps the
  same packet, key, and attempt history. Check withdrawn cases for
  absence of transport, and accepted cases for absence of another send.
- Run a competing revocation and release-order check on independent
  hosts. Exercise process loss before the activation commit and after
  the receipt commit, and during worker handoff. Include candidate
  restart, old-host fencing, and a fresh reverse upgrade.

## Release evidence

Record exact commit, toolchain, artifacts, tests and actual outcomes.
Run the repository's complete pinned checks and the separate strict
two-host timezone rehearsal before marking ADR 0209 ready. Keep
rehearsal data synthetic and owner credentials outside committed files.

## Reproduce the live handoff

Use the repository-pinned Dart SDK and the
[local synthetic database setup](development.md). Run these commands
from the repository root with the Compose test database available.

```text
python tool/timezone_rehearsal_builds.py
python tool/timezone_work_rehearsal.py
python tool/timezone_work_rehearsal.py --organizer
```

The two runs use independent disposable databases. The attendee run
carries forward an ordinary and a finite-suffix REPLY, retries an
interrupted REFRESH and records accepted transport for an interrupted
COUNTER. It also withdraws a queued REFRESH whose named-zone source
projection changes. The organizer run carries forward an ADD, retries
an interrupted REFRESH resend and records accepted transport for an
interrupted DECLINECOUNTER.

Each run checks authorization under the same database transaction as
activation. It attempts a concurrent route revocation, kills the
pre-commit owner process and checks that the gate and audit rows roll
back. It rejects the revoked route, restarts the owner and kills it
after commit. The candidate then probes the committed receipt, reopens
after bounded cleanup and dispatches eligible work after a restart.
The reverse upgrade must preserve the submission history.

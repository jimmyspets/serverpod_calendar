# Coordinated host maintenance and nonempty timezone handoff rehearsal

Proposed under [ADR 0209](adr/0209-transactional-timezone-data-upgrade.md).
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

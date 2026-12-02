# Equivalent-source adoption

[ADR 0207](adr/0207-explicit-task-and-availability-source-reconciliation.md)
adds an explicit way to establish the first accepted source baseline for a
task or availability definition. Use `calendarTask.adoptSource` or
`calendarAvailability.adoptSource` through the authenticated generated
client. Supply the actual calendar UUID and revision, the item UUID and
revision, and the complete bounded standalone file for that one target.

The current authorized export provides an equivalent reference file.
Adoption checks the exact protocol UID and canonical source semantics,
including property presence, component versions, timing, metadata and
the identity of every opening. A changed file or an existing baseline
requires another workflow. Native tasks with detached occurrence state
cannot be adopted in this batch. Task cutoffs and future content also
prevent adoption. Stored sources with incompatible baseline versions fail
closed.

The host authorizes the actual parent and member under the appropriate
import and adoption permissions. Tasks require all ordinary task
disclosure groups and raw source authority. Availability uses its raw
definition read authority and repeats applicable organizer and registered
extension approvals. Final checks use the declared policy guarantee.
Authorization and the write run in the durable scope transaction.

The successful write saves the private baseline, advances the member
revision and audit time, and invalidates the scope generation once.
Protocol versions, task progress and assignments, alarms, and native
opening identities are preserved. A native task remains native. Ordinary
replacement derives its current source representation as needed and keeps
the existing local-conflict guard. A null receipt can reflect withheld
mutation disclosure after commit. After an uncertain response, reload the
authorized item before trying again. A stale write never replays.

## Validation

The example server passed eight adoption cases and 65 existing export and
replacement regressions. Coverage includes canonical equality, progress and
alarm preservation, subsequent replacement, detached-state rejection,
protected reads, receipt disclosure, and final-policy rollback. Pinned
generation and workspace analysis passed.

`dart run tool/host_smoke.dart --source-adoption-only` passed against two
independently started hosts. One matching adoption committed per item, the
competing client received stale revision, and the remote projections
preserved the items and their native and protocol identities. Core and
iCalendar each passed their complete VM and Chrome suites, with 540 and
659 cases per platform. The calendar module passed 823 VM and 31 Chrome
cases.

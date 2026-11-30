# Detached timing REQUEST projection

[ADR 0199](adr/0199-detached-counter-timing-projection.md) adds
`projectIcalendarDetachedTimingRequest` in the pure iCalendar package.
It takes a complete published REQUEST, the exact typed original, and
an explicitly bounded DATE, UTC or named-zone replacement span. The
caller supplies a higher independent component SEQUENCE and a
whole-second UTC DTSTAMP at or after the selected component's stamp.
An omitted source SEQUENCE has effective value zero.

The result contains one detached REQUEST for the original and a
complete REQUEST that can serve as proof for a later durable operation.
The selected component keeps its original identity, published content,
organizer and attendee properties. Its timing retains the caller's
explicit end or nominal duration. The complete projection keeps the
master and all other components, including their versions and recurrence
properties. The detached output includes the exact validated zone
definition required by the selected component.

Both outputs undergo scheduling validation and share a bounded work
budget. The complete series also undergoes recurrence membership
validation. The projection rejects an absent, excluded or ambiguous
original, a RANGE target, an incompatible time profile and a version
at the sequence ceiling that cannot be advanced. Existing unrelated
valid RANGE components can remain in the complete proof.

Durable acceptance has its own roadmap gate for native state,
authorization, version allocation, delivery and recipient reconciliation.

## Validation

Seven focused tests passed on VM and Chrome. They cover moved DATE, UTC and
Stockholm originals, exact zone and published field preservation,
detached and complete round trips, valid unrelated RANGE, malformed
and unsupported targets, version limits and the exclusive calendar end.

The complete core suite passed 540 tests on each platform and the
iCalendar suite passed 649 on each. The calendar module passed 820
VM and 31 Chrome tests. Workspace analysis passed. Hosted validation
is deferred during the maintainer's checks pause.

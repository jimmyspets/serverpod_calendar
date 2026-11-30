# ADR 0201: Project a bounded recurring occurrence REPLY batch

Status: **Accepted by explicit maintainer agreement on 2026-11-30.**

The maintainer approved the design in the merge request covering
[PR #236](https://github.com/jimmyspets/serverpod_calendar/pull/236).
See the [implementation and validation guide](../bounded-occurrence-reply-projection.md).

## Context

[ADR 0177](0177-bundled-occurrence-attendee-responses.md) defines independent
response state for one original in a complete REQUEST. [ADR 0178](0178-pure-recurring-response-source-selection.md)
and [ADR 0179](0179-durable-shared-recurring-occurrence-responses.md) resolve
the effective source for an ordinary original independently of calendar
application. Organizer ingress under [ADR 0133](0133-single-instance-attendee-replies.md)
accepts one original at a time. The scope tables still require RANGE
participation work.

[RFC 5546 §3.2.3](https://www.rfc-editor.org/rfc/rfc5546.html#section-3.2.3)
permits multiple VEVENT components with the same UID in a REPLY and
allows an instance RECURRENCE-ID on each. That method table supplies no
explicit rule for one scalar RANGE REPLY's effect on distinct invitation
versions later in a series. Model an explicitly enumerated finite suffix
as individual REPLY components for this first slice.

## Pure contract

Given a validated complete REQUEST, its supported linked source notices,
an exact first original and its inclusive last original, prove every
original in that finite interval using existing server-independent
recurrence and effective-source rules. Identity and inclusion follow
original recurrence order, including DATE and exact named-zone meaning.
The API must also prove that the specified last original is the terminal
original of the retained finite recurrence. It must reject unbounded
or non-exhausted series, ambiguous membership, duplicate identities,
inconsistent participants, unsupported source histories, cancelled or
indeterminate originals, and intervals with fewer than two or more than
64 originals. Enforce existing syntax, component and packet byte caps
and one shared recurrence work budget for proof, source selection and
validation. Exhaustion returns a failure for the entire batch.

Project a single METHOD:REPLY with one minimal VEVENT per proved
original, in deterministic original order. Every component carries the
same UID, source organizer and selected attendee and PARTSTAT, its
exact original RECURRENCE-ID without RANGE, the supplied whole-second
UTC response stamp, and its own controlling source's optional SEQUENCE.
Preserve missing SEQUENCE separately from explicit zero. Reuse existing
minimal reply construction, time zone validation and serialization.
Emit no timing, recurrence, alarms, master component or unprofiled
participant parameters. Validate the complete result by parsing it and
checking the exact projected tuple for each component. Expose one
immutable source-match result per original for a later authorized
sender to pin and verify.

This addition is pure. Existing scalar APIs and transport workers
continue to reject grouped input outside their supported profiles.
The projection grants no actor authority, creates no personal choice
or job, issues no reply, and has no effect on unlisted originals or on
later changes to the recurrence. Review durable all-or-nothing intake,
routing, per-original retry and source evidence, explicit user commands,
and provider trust separately.

## Alternatives and validation

A scalar RANGE reply would require additional version and interoperability
decisions. Emitting many independent scalar messages would fail to carry
the bounded selection as one source artifact. A finite multi-component
projection can prove the exact affected originals and their source
versions before any durable workflow is considered.

Test DATE, UTC and named-zone transitions, deterministic ordering,
moved and inherited originals with independent and omitted versions,
cancellation and restore proof, excluded originals, wrong UID or
participant claims, unsupported history, wrong terminal original,
unbounded recurrence, atomic failure and byte/component/work caps.
Exercise VM and Chrome and retain scalar output and rejection regressions.

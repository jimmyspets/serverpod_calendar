# ADR 0199: Project a detached timing REQUEST for an occurrence counterproposal

Status: **Accepted by explicit maintainer agreement on 2026-11-30. Pure projection implemented.**

See the [projection and validation guide](../detached-counter-timing-projection.md).

## Context

[ADR 0198](0198-single-occurrence-event-counter.md) supports a timing
counterproposal for a known published detached original, independent
organizer review and explicit decline. Accepting it eventually needs
an authorized newer REQUEST for that original. Recipients using the
ordinary recurring invitation lane already have typed detached intake
and explicit Apply.
[ADR 0151](0151-explicit-single-instance-invitation-application.md)
[RFC 5546 COUNTER](https://www.rfc-editor.org/rfc/rfc5546.html#section-3.2.7)

## Proposal

Add a bounded pure scheduling projection for a timing-only replacement
of an existing ordinary detached VEVENT. Give it one fully validated
complete published REQUEST, the exact typed original, a proposed
same-profile start and end or duration, and an explicit new independent
component SEQUENCE and whole-second UTC DTSTAMP. Require one matching
active ordinary detached original and exact DATE, UTC or named-zone
membership. Reject unknown, cancelled, ambiguous and RANGE originals,
unrepresentable timing and bounded-work exhaustion.

Preserve UID, RECURRENCE-ID, published organizer and attendee metadata,
published content and untouched components. Only the selected timing and
its supplied independent version change. Preserve supported end/duration
forms and exact validated named-zone definitions. Require a strictly
newer selected component version and reject overflow. Master and
unrelated occurrence versions are retained. Version arguments are inputs
to the pure projection. Database clocks, version allocation and source
freshness belong to a later durable operation.

Produce the complete validated detached REQUEST for one original and a
separately validated corresponding complete REQUEST projection suitable
for a future durable publication checkpoint. The detached output carries
the selected component and required zone definitions. The complete
projection preserves the other originals, master recurrence, inclusions,
exclusions and non-timing source fields. Use the existing bounded
syntax, date, zone, recurrence and REQUEST validators.

## Alternatives and consequences

Sending a modified master or the whole bundle would expand the change
beyond the occurrence the attendee proposed and require different
recipient reconciliation. Publishing a newly generated detached original
would require additional independent version and authority rules. Start
with one already published ordinary detached component and keep the
proof for later durable review.

This projection grants no authority to accept a proposal, persist
changes, allocate versions or deliver mail. A separate ADR must decide
clean native baseline checks, transactional publication and decision
correlation, schema/checkpoint shape, full-roster host approval,
pending delivery coordination, retry fencing and external transport.

## Acceptance

Verify exact DATE, UTC and named-zone originals independently of moved
DTSTART, full preservation of unaffected components and recurrence
exceptions, validated detached and complete REQUEST round trips, and
independent version progression including overflow. Cover malformed,
cancelled, ambiguous, RANGE, kind or zone mismatch and work limits. Run
pure VM and Chrome checks and regression suites for existing scheduling
projections. Document the durable activation gate separately.

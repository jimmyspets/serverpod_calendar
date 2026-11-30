# ADR 0198: Single-occurrence VEVENT COUNTER and explicit decline

Status: **Accepted by explicit maintainer agreement on 2026-11-29. Scoped runtime implemented.**

See the [implementation and validation guide](../single-occurrence-counterproposals.md).

## Context

[ADR 0193](0193-organizer-event-counter.md) and
[ADR 0194](0194-attendee-event-counter.md) support non-recurring
timing counterproposals and independently verified declines.
[ADR 0197](0197-single-occurrence-event-refresh.md) establishes
independent recovery of one exact published detached REQUEST.
Use the same original identity and independent published version when
an attendee proposes a different time for that occurrence.
[RFC 5546 COUNTER](https://www.rfc-editor.org/rfc/rfc5546.html#section-3.2.7)
[RFC 5546 DECLINECOUNTER](https://www.rfc-editor.org/rfc/rfc5546.html#section-3.2.8)

## Supported actions

Start from a retained ordinary detached REQUEST for an active original
of a known adopted series. Verify permanent invitation linkage, the
current source, the accepted membership, its exact typed original and
the verified attendee and organizer route. A proposed timing must
preserve DATE, UTC or the exact named-zone profile and the original
identity independently of DTSTART. Use bounded event duration and
timing validation. Carry the source component's independent optional
SEQUENCE, including the distinction between omission and explicit
zero. Preserve the approved published content and restrict organizer
review to the verified attendee's timing proposal.

Store and deliver only through the explicit attendee command. Organizer
ingress requires the verified proposer and one active matching retained
detached component in the current complete ordinary REQUEST. Check the
current generation, source digest, typed original, non-timing fields and
independent component version. Receipt and dismissal are private.
The organizer may explicitly send DECLINECOUNTER to that proposer.
Require the exact original and original effective SEQUENCE in the
decline, with exact validated named-zone evidence where required.
On receipt, correlate verified actor, exact outbound proposal and
delivery route before recording the private disposition.

The first batch covers proposal, review and decline. Organizer acceptance
requires a separately reviewed authorized publication operation that
can send a newer detached REQUEST to the affected roster while keeping
the full publication and independent occurrence versions coherent.
Unknown originals, generated instances without a retained component,
delegation, active ADD and cutoff layers, RANGE, whole-series
counterproposals and live provider transport remain separate.

## Alternatives and consequences

A proposal for a generated occurrence would require a new independently
versioned publication basis before either party could verify its source.
Whole-series proposals would also need reviewed rules for preserving
membership and exceptions after a timing change. The detached-only
profile uses the independent version the organizer already published.

## Storage, authority and validation

Add a nullable typed original to the organizer proposal record and
organizer review projection. Keep the current full publication proof
and retain the exact independent component version through the scoped
proposal. Reuse the attendee proposal, source pins, private decline
receipt, delivery and attempt tables. Bind the typed entry ID, exact
normalized proposal and exact outgoing decline to the retained evidence
and immutable route. Existing null organizer originals select the
non-recurring path. Retain existing capacity and ordered pruning gates.

Check current source and route under independent preliminary, final and
actor-free worker authority. Retained exact retries reauthorize and
return their prior result. A superseded original, source or generation
blocks new actions and queued dispatch. Use existing stable delivery
identities, expiry and fenced leases. Neither receipt nor decline
changes native timing, organizer publication or participation.

Verify DATE, UTC and named-zone originals and moved DTSTART, version
omission and explicit zero, stale or forged correlation, cancelled or
unsupported targets, populated and fresh schema, and scalar
compatibility. Exercise synthetic generated clients, a connected
Flutter round trip and two independent hosts with real process loss.
Record the full hosted result on the exact implementation commit.

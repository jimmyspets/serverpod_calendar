# ADR 0193: Organizer review and resolution of VEVENT COUNTER

Status: **Accepted by explicit maintainer agreement on 2026-11-28. Scoped runtime implemented.**

## Context

An attendee may propose an alternative to an existing event with VEVENT
COUNTER. An organizer may accept by rescheduling through REQUEST or
decline through DECLINECOUNTER to the proposer. The repository has pure
adapters for these methods, an explicit organizer publication boundary
and an existing private review pattern. This first runtime serves the
organizer of an already published native event.
[RFC 5546 sections 3.2.7–3.2.8](https://www.rfc-editor.org/rfc/rfc5546.html#section-3.2.7)
[ADR 0120](0120-remaining-pure-event-scheduling-methods.md)
[ADR 0122](0122-explicit-native-organizer-publication.md)

## Intake and review

Resolve a trusted scope, native event, actual active meeting publication
and verified existing attendee route through a dedicated host entry
point. Require a single non-recurring COUNTER with the exact published
UID and organizer. Verify the echoed source SEQUENCE against that
specific publication, preserving omission and allowing it only for a
zero publication version. The retained source stamp is independent of
the organizer's publication version and timestamps.

Limit the proposal to supported timing changes in the same DATE, UTC or
exact named-zone profile. Check every supplied participant and descriptive
claim against the published REQUEST. Omitted optional fields remain
omitted in the retained source. Allow bounded COMMENT for private review.
The verified source and host route establish the proposer, including
when ATTENDEE is omitted. Detached, range, delegated, acting-sender,
participant-change and alarm proposals remain outside this profile.

Authorize trusted intake, private summary and exact-source review,
dismissal, acceptance, decline, and actor-free decline dispatch
independently. Preserve independent native event and scheduling
permissions whenever applicable. Authenticate exact ingress retries
before new admission. Distinct proposals may echo the same publication
version. Bound their count without choosing a proposal automatically.
Receipt, review and dismissal leave the event and attendee roster
untouched and send nothing.

## Explicit decisions

An organizer command binds proposal ID and digest, the exact reviewed
publication and generation, the native event revision and a stable
command UUID. A stale generation guards new decisions. A retained exact
retry reauthorizes its pinned source and returns the original outcome.
Changed criteria or authority under a retained UUID reject.

**Accept and notify** applies the validated proposed timing under the
existing explicit native publication contract. Require a clean current
native snapshot against the accepted publication before replacing it.
Preserve the approved recipients and supported non-timing fields. Commit
the proposal disposition, native event revision, new REQUEST publication
and durable notification intents together under the database scope
fence. Use the existing publication ordering and fresh dispatch checks.

**Decline and notify** keeps the event, roster and publication generation
independent of the proposal. Freeze a minimal DECLINECOUNTER with the
original UID, verified organizer and single proposer, actual whole-second
database DTSTAMP and explicit echoed publication SEQUENCE. Approve the
complete immutable candidate and exact organizer-to-proposer route in
both command phases. Recheck the pinned basis, current generation,
authority, route, expiry and lease before claim and submission.
An uncertain submission retains its delivery key and bytes. A stale
lease holder cannot overwrite a newer result. Use the declared policy
guarantee and preserve the external after-check race.

## Private storage and limits

Use four private record families for normalized proposals and their
dispositions, trusted ingress receipts, decline deliveries and fenced
attempts. A proposal pins its exact REQUEST. Acceptance also references
the actual resulting publication while its decision receipt is retained.
Keep pins within existing publication caps. Admit at most 16 open
proposals per meeting and four per proposer on that meeting, 32 retained
proposals per meeting and 512 per scope, and 1,024 retained ingress
receipt keys per scope. Bound normalized input and decline payloads to
32 KiB each. Use the organizer refresh retry profile of eight attempts,
120-second leases, 30-second transport timeout, seven-day expiry and
30-day terminal retention. Expire unresolved review after seven days.
Prune in bounded order without discarding pinned evidence.

## Acceptance

Test wrong origin, publication/participant mismatches, optional versus
explicit sequence zero, receipt races, stale review, local draft
conflicts, exact authorized retries and final denial rollback. Verify
acceptance updates the event and publishes one normal REQUEST through the
existing recipient routes. Verify decline addresses only the proposer and
preserves event and publication state, with competing leases and real
process loss around commit and synthetic transport. Exercise generated
clients, connected Flutter controls, fresh and populated upgrades, and
full hosted checks. Attendee COUNTER origination and DECLINECOUNTER
receipt, recurring negotiation and real transport remain separate.

See the [implementation and validation guide](../organizer-event-counterproposals.md).

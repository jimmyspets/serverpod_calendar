# ADR 0197: Explicit single-occurrence VEVENT REFRESH

Status: **Accepted by explicit maintainer agreement on 2026-11-29. Scoped runtime implemented.**

See the [implementation and validation guide](../single-occurrence-refresh.md).

## Context

A REFRESH can identify a recurring instance with RECURRENCE-ID.
[ADR 0196](0196-recurring-master-event-refresh.md) covers a complete
ordinary recurring master. This extension requests one known original
and returns its current published detached REQUEST. It joins the
existing private REFRESH path with the independently authorized
single-occurrence receipt and Apply paths.
[RFC 5546 section 3.2.6](https://www.rfc-editor.org/rfc/rfc5546.html#section-3.2.6)
[ADR 0149](0149-trusted-single-instance-invitation-review.md)
[ADR 0151](0151-explicit-single-instance-invitation-application.md)

## Narrow first profile

Allow a requester to use the explicit action from a retained current
single-instance REQUEST on a known ordinary adopted series. Resolve the
actual recipient, organizer, scope, permanent link and typed original
under the existing invitation authority. Prove that the current
instance source and accepted series agree on UID and original profile
and that the effective occurrence remains an active instance.
Preserve DATE, UTC or exact named-zone original identity independent of
a moved instance's current DTSTART. The protected action uses the
existing invitation ID and expected revision to bind the viewed
instance source.

Compose a minimal REFRESH with the same UID, actual whole-second
database DTSTAMP, independently verified organizer and one attendee,
and that exact RECURRENCE-ID. Include only the validated zone definition
required by a named original. Preserve the independent optional
source version through the retained source pin. Receipt, dismissal,
calendar application and participation trigger no send.

On the organizer side require an active invitation binding and a
current complete REQUEST containing exactly one ordinary detached
component for the requested original. Verify exact typed membership,
the effective published component, its independent version and full
source disclosure to the verified requester. Concurrent local drafts
have their ordinary private meaning. The first profile requires a
stored detached component; it does not create one from a generated
ordinary occurrence. Reject cancelled instances, active ADD and
cutoff layers, RANGE claims, delegated or acting senders, ambiguous
targets and incomplete or unavailable partition authority.

## Response and stored proof

Keep trusted origin, target and method checks independent from the raw
MIME envelope or bare UID. Create a private review and require an
explicit resend to the verified requester. Verify the reviewed current
publication and generation and terminal delivery for that requester.
The outgoing REQUEST uses only the exact retained detached component
and the validated matching zone definitions. Preserve its DTSTAMP,
SEQUENCE, typed RECURRENCE-ID, effective DTSTART and published fields.
Validate the complete selected syntax and bounded serialization
before approval, and persist its immutable bytes and digest. Resend
changes neither the full publication nor native timing or participation.

Extend the organizer review record and review DTO with a nullable
typed original, and the resend record with a nullable exact instance
REQUEST body and digest. Keep the existing full-publication reference
and digest as the separate pinned basis. Existing null values select
the previous master workflow. A resend with an instance body requires
the matching review original, exact component and full publication
proof. Reuse existing attendee commands, source pins, delivery and
attempt records with the exact typed target and payload bound through
the existing protected entry and source IDs. Reuse the shared caps,
32 KiB REFRESH wire ceiling, existing outgoing REQUEST limit, expiry,
leases and ordered retention. No new tables are proposed.

Authorize both command phases independently for source disclosure,
exact candidate and route, and reauthorize retained exact retries
without reactivation. Dispatch checks the pinned source and target,
current generation, actor-free authority, expiry and lease before
claim and submission. Transport retries preserve delivery identity
and bytes. Replies enter ordinary typed instance REQUEST intake and
explicit Apply. A receipt proves no automatic application.

## Alternatives and acceptance

Resending the entire series would disclose more data than a request for
one instance. Creating a new detached projection from a master would
require independent version and publication rules. Start with a
retained exact detached component and the existing typed recipient
workflow.

Verify same-UID master and instance isolation, kind/zone and moved
DTSTART preservation, source pins, older nullable rows, guarded
partial/range/cancelled paths, supersession, route withdrawal and
two-host process loss. Exercise trusted synthetic round trip,
generated clients, connected Flutter, fresh and populated migration
checks and the full exact-head hosted result. Unknown originals or
UIDs, RANGE, projection of generated instances and real transport
remain separate work.

# ADR 0194: Explicit attendee VEVENT COUNTER and private DECLINECOUNTER receipt

Status: **Accepted by explicit maintainer agreement on 2026-11-29. Scoped runtime implemented.**

## Context

An attendee can propose a new time after receiving a REQUEST. An organizer
can send DECLINECOUNTER to the proposer or publish an updated REQUEST.
[ADR 0193](0193-organizer-event-counter.md) covers the organizer's part.
The attendee needs an explicit proposal action and a private place to
review a verified decline. The minimal decline carries an event UID,
organizer, proposer and echoed SEQUENCE. Those fields can match multiple
proposals. A trusted host must establish which proposal it answers.
[RFC 5546 sections 3.2.7–3.2.8](https://www.rfc-editor.org/rfc/rfc5546.html#section-3.2.7)

## Explicit proposal

Expose **Propose another time** on the private attendee invitation. Bind
the entry's reviewed revision, proposed timing, optional COMMENT and a
stable command UUID. Resolve the actual recipient and require the
current exact retained, active non-recurring REQUEST with one master.
Support unadopted and adopted invitations independently of calendar
application, private dismissal and participation. Reject new proposals
from CANCEL, recurrence, detached components or delegated/acting-sender
roles.

Support a changed start and validated end or duration in the exact same
DATE, UTC or named-zone timing profile. Reuse domain timing validation
and the supported organizer COUNTER profile. Compose one component with
the retained UID, ORGANIZER and required SUMMARY, the single verified
ATTENDEE address, actual database whole-second DTSTAMP, and the
independently optional echoed source SEQUENCE. Omission stays omitted,
explicit zero stays explicit, and the verified zero-version rule
applies at organizer intake. Limit COMMENT to one decoded value of up
to 1,024 Unicode code points and the entire wire message to 32 KiB.
Keep proposed participation, arbitrary copied property claims and
alarms outside the profile. Check the composed candidate with the pure
adapter before approval.

Keep the action, exact proposal source review, and transport permissions
independent of REPLY, REFRESH, Apply and calendar edit authority. Approve
source disclosure, complete immutable bytes and the actual
attendee-to-organizer route under the declared host guarantee. Require
both preliminary and final interactive checks; dispatch uses an
actor-free host context. External fresh-check hosts retain their
documented after-check race.

## Durable delivery

Use a proposal record as the outbox and immutable command receipt,
with a separate attempt record. Store scope, actual recipient and entry,
pinned source ID, revision, digest and optional SEQUENCE, proposer and
organizer, actor and route proof references, criteria and immutable
payload digests, stable delivery ID, database-timed queue/lease/expiry
fields and independent delivery and decline states. Key command UUID
by scope and recipient and fence attempts by delivery and attempt
number plus a lease token.

Reauthorize retained exact retries against the pinned source and route
before returning the original delivery identity. Changed criteria or
route under the same UUID reject. Retries never reactivate terminal work.
An eligible new command goes through the database scope fence. Keep
one unresolved proposal per entry during its seven-day window, bounded
at 16 per recipient. A qualifying decline, source replacement, expiry
or terminal withdrawal/failure closes the admission hold. Persist the
delivery and its attempt outcome independently of any later decline.

Use eight attempts, 120-second leases, a 30-second submission timeout,
and seven-day delivery and review windows from command creation.
Recheck the current source, persisted payload, verified route,
authority, expiry and fence before claim and again before submission.
Withdraw unsent work on source replacement, CANCEL, route change or
revocation. Keep the same delivery ID and bytes on uncertain transport
acceptance. A stale lease holder cannot overwrite the new holder.
Transport acceptance alone records a delivery outcome.

## Verified decline

Expose trusted intake with normalized authenticated organizer route
and exact correlation to a retained proposal delivery. A host must
attest correlation independently of the body and ordinary caller
inputs. The synthetic adapter may bind its original COUNTER receipt
to the paired organizer decline through trusted host metadata. For
this profile, a host without such correlation rejects intake. Matching
only UID, SEQUENCE and addresses, picking the most recent proposal or
trusting ordinary mail headers cannot establish correlation, even when
one candidate remains visible. Use the proven proposal delivery ID to
resolve the actual private recipient and pinned source.

Accept a single minimal non-recurring DECLINECOUNTER with the exact
UID, organizer and single proposer from the pinned basis, explicit
echo of the REQUEST SEQUENCE (zero for omitted source SEQUENCE), and
valid whole-second DTSTAMP. Preserve the received bytes, source digest
and timestamp independently of local queue time and protocol version.
Require at least one committed attempt which reached submission
eligibility. This allows a valid decline after uncertain transport
acceptance without fabricating a transport success receipt. A valid
decline stops further claims and fences any in-flight result from
reactivating work. Retain the recorded delivery outcome for review.
A newer source, CANCEL or later proposal is independent of a decline
to an earlier still-retained, eligible proposal. Use the exact
correlation to update only the earlier proposal within its review
window.

Store a third private record family for trusted decline receipt,
unique by scope/recipient/ingress key with one accepted decline per
proposal. Keep exact immutable retry evidence for the original
normalized routing proof, correlation, and payload. Verify authority
on exact retries before applying current admission, expiry or capacity
guards. Reject a reused key with changed criteria and a distinct
receipt that tries to replace a prior decline. Only the verified
recipient with independent private disclosure authority may read the
result or exact source.

An organizer REQUEST uses ordinary invitation intake and review. Its
timing or version does not prove that the organizer accepted a particular
proposal. A decline updates only private negotiation state, with no
calendar, participation, or automatic response effects.

## Retention and acceptance

Cap retained proposals at 32 per entry, 512 per recipient and 4,096
per scope. Cap retained decline receipts by the corresponding proposal
counts. Count pinned REQUESTs against existing invitation source limits.
Retain terminal history for 30 days after the most recent delivery or
decline terminal outcome. Prune attempts and decline receipts before
their proposal, then allow eligible sources and entries to be removed.
Process maintenance in bounded batches under the scope fence. Do not
evict retained evidence to admit new work.

An outbox shared with REPLY would couple proposed time and participation.
Correlation by minimal body identity would let a delayed decline close
a different proposal. Separate records and explicit verified correlation
provide a bounded first profile. Hosts without exact correlation can
offer origination independently, with unresolved proposals governed by
the same expiry and source lifecycle.

Verify unadopted/adopted flows, DATE/UTC/exact-zone timing and omitted
versus zero SEQUENCE, private authorizations, stale source and route,
command/key conflicts, cap and pin behavior, older matched declines,
ambiguous or uncorrelated declines, storage upgrade, independent
ordinary REQUEST review, competing leases and process loss around
each durable boundary. Run a synthetic round trip through organizer
review and explicit decline, exercise generated clients and connected
Flutter, and obtain full exact-head hosted checks. Recurring proposals,
provider-specific correlation and real mail remain separate work.

See the [attendee implementation and validation guide](../attendee-event-counterproposals.md).

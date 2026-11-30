# ADR 0202: Receive one verified finite-suffix REPLY atomically

Status: **Accepted by explicit maintainer agreement on 2026-11-30. Scoped intake implemented.**

The reviewed design is recorded in [PR #238](https://github.com/jimmyspets/serverpod_calendar/pull/238).
See the [implementation and validation](../atomic-finite-suffix-reply-intake.md).

## Context

[ADR 0201](0201-bounded-occurrence-reply-projection.md) emits an immutable
multi-component REPLY for a finite suffix. [ADR 0133](0133-single-instance-attendee-replies.md)
resolves one organizer-side original and keeps its participation
independent of native data and master participation. The scalar ingress
rejects multiple components. Accepting each component separately
would expose a partially applied reply and split the trusted source.

## Accepted scope

Add a dedicated trusted organizer ingress for one supported VEVENT REPLY
with 2–64 detached components, one UID, a single verified attendee, one
organizer, a common response stamp and one supported choice. Require
exact ordered originals matching the suffix of the current active
complete published REQUEST. Prove the terminal original, independent
published component versions, current activity and exact roster from
the organizer checkpoint under a shared work budget. Start with a
complete ordinary publication without unabsorbed partials, cutoffs or
withdrawn targets. Reject RANGE on reply components and absent,
duplicate, reordered, cancelled or ambiguous targets. Existing scalar
entry points retain their one-component guards.

Use verified ingress identity from the host and authorize the complete
immutable packet and every exact target before private-state lookup.
Repeat authorization with the actual current and proposed per-target
state at final write under the host's declared guarantee. The source
packet supplies claims only. Native participation fields, authoring,
calendar revisions, feed data, attendee state and outbound queues are
outside this operation.

## Transaction and retention

Use the existing scope transaction and private per-original response
rows. A new batch requires every component to be fresh against its
own published source version and current private response. Reject
the whole packet when a target is stale, duplicate, out of scope or
ineligible. Existing scalar writers and batch intake use the same
serialization and target rules. Do not apply the source's highest
SEQUENCE to other originals or transfer a choice to the master.

Add one private batch receipt table. Store the scoped meeting, verified
ingress key digest, complete normalized packet and digest, verified
attendee, timestamp, publication ID and digest and an ordered bounded
vector of source IDs, original identities and per-original decisions.
Pin the retained publication while the batch is retryable. Each source row retains its existing minimal
scalar component representation and a nullable reference to the batch
receipt. Keep the whole packet once. The receipt and all source
and response mutations commit together. Historical exact retries
reauthorize the original immutable packet and complete protected
target proof, return the same receipt and never reapply state. Changed
bytes under a retained ingress key reject. No scalar ingress receipt
is fabricated for a member of a grouped delivery.

Charge the batch and child evidence to existing scoped source limits,
including the stored complete packet and bounded vector. Keep grouped
receipt/source links consistent through scheduled retention and
preserve current per-original state with its existing protection. Prune
expired batch evidence and unreferenced target sources in dependency
order under the same scope lock.
An operation that cannot establish budget or authorize the complete
batch returns failure without mutation. Use a generated migration
for the new private table and nullable relation and verify legacy
scalar rows on fresh and populated schemas.

## Validation and alternatives

Verify mixed and omitted/explicit-zero versions, wrong packet identity,
late component authorization failure, exact retries after supersession,
scalar/batch races, cross-host before/after-commit loss, source pruning
and absence of calendar or master participation changes. Exercise
trusted synthetic MIME and generated-client readback under existing
organizer disclosure. A scalar RANGE REPLY, attendee origination and
dispatch, and real provider authentication remain separate decisions.

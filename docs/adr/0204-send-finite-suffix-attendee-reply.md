# ADR 0204: Send one explicit finite-suffix attendee REPLY

Status: **Accepted by explicit maintainer agreement on 2026-12-01. Scoped implementation validated locally.**

The approved design is recorded in [PR #244](https://github.com/jimmyspets/serverpod_calendar/pull/244).
See the [implementation guide](../finite-suffix-attendee-replies.md).

## Context

[ADR 0201](0201-bounded-occurrence-reply-projection.md) projects a finite
suffix into one REPLY. [ADR 0202](0202-atomic-finite-suffix-reply-intake.md)
accepts that packet atomically for a compatible current organizer
publication. [ADR 0179](0179-durable-shared-recurring-occurrence-responses.md)
already gives an attendee one private response history per exact
original. An explicit grouped action should use those same histories so
the choice shown for an original stays consistent across screens.

## Accepted first profile

Start from the canonical invitation with an active complete REQUEST.
Ordinary masters use enrolled recurring evidence and share the ADR 0179
state. Supported detached components carried inside one complete REQUEST
use the existing bundled occurrence state and retain their own versions.
Both paths require one active complete source without unabsorbed
partials, active cutoff or withdrawn targets. Calendar adoption, Apply
and local edits play no part in
proving the source. Existing scalar routes retain their guards.
Attendee evidence establishes the invitation received by that attendee.
The organizer independently proves its current publication at intake.

An authorized preview accepts an exact first original and inclusive
terminal original. Reuse the ADR 0201 proof under one shared work budget.
Return the ordered authorized target vector with per-original version,
current private response revision and evidence identity, revision and
digest. Distinguish missing SEQUENCE from explicit zero and use original
identities through moves and time-zone transitions. Reject the complete
preview for an unknown terminal original, unbounded tail, ineligible
target, incomplete proof or more than 64 originals. The minimum is two.
Expose the affected originals and choice in Flutter before confirmation.

Send is one explicit Accept, Tentative or Decline choice for the
displayed vector. The immutable request binds a command UUID, canonical
invitation and expected revision, exact endpoints, evidence identity and
digest, ordered expected response revisions and the selected choice.
The server rebuilds the vector from stored proof. Require response,
recipient and full raw-source authority, separate grouped preview/send
and dispatch approval, and per-original response authority. The host
checks the exact packet and target vector with current and proposed
state under its declared consistency guarantee.

## Atomic state and delivery

Serialize with scalar writers under the existing scope transaction.
Allocate one actual whole-second database UTC stamp strictly later than
the previous private stamp of every target. If any target fails its
expected revision, eligibility, authority, time or capacity check,
reject the command before changing any choice or delivery. Record the
same choice on all targets using their existing per-original state and
independently advanced revisions. Master participation, native events,
calendar links and review state stay unchanged.

Add a private grouped command/delivery record with an ordered bounded
target vector and a separate grouped delivery attempt record. Store
the exact normalized packet and digest once, with its approved route,
command criteria, evidence pin, target state revisions, lease and
expiry. Use the existing response retention defaults and charge the
batch to the existing shared limits, counting one recorded response
per covered original and one packet body. If the remaining quota
cannot hold the full batch, reject without evicting valid history.
The existing limit of 32 retained responses per canonical invitation
can constrain the 64-target wire projection. Keep that limit.

Supersede pending scalar sends for covered originals in the same commit.
A later scalar or grouped choice overlapping an unsent batch withdraws
that complete packet. Choices for untouched originals retain historical
status and require a new explicit send to dispatch again. Activity shows
the shared packet outcome and the per-original choice separately.
Source changes withdraw older pending proof without reactivating choices.
Already accepted transport can still arrive. The organizer applies the
packet only if every target satisfies its existing fresh-intake rules.

An exact retained retry checks the historical route and source and
returns the immutable receipt. Changed criteria under the same command
UUID reject. Workers verify the current evidence and all target
revisions, route, recipient and dispatch authority, expiry and lease
before submitting the exact bytes with the same delivery UUID across
attempts. Use no fabricated actor. Keep retained grouped receipts and
their pins through the existing retry interval. Terminal pruning
releases packet and attempt evidence in dependency order while
preserving each original's private revision and history under its
existing retention policy.

## Acceptance

Verify fresh and populated migrations, exact DATE/UTC/named-zone
originals, mixed independent versions, source-only authorization,
missing or stale proof, last-target denial and aggregate quota
rollback. Exercise scalar/grouped races, cross-host command loss before
and after commit, fenced worker loss, stable delivery bytes, source
withdrawal and eventual pruning. Run the generated-client and connected
Flutter confirmation and retry journeys. Deliver one synthetic MIME
packet into ADR 0202 and verify atomic organizer state on every target
with master participation unchanged.

Provider transport, scalar RANGE replies, histories with unabsorbed
partials and external-client evidence remain separate.

# ADR 0200: Accept one occurrence timing counterproposal and notify

Status: **Accepted by explicit maintainer agreement on 2026-11-30. Implemented for the scoped profile.**

See the [implementation and validation guide](../occurrence-counter-acceptance.md).

## Context

[ADR 0198](0198-single-occurrence-event-counter.md) supports private
organizer review and explicit decline of an occurrence timing proposal.
[ADR 0199](0199-detached-counter-timing-projection.md) produces a bounded
detached REQUEST and corresponding complete REQUEST projection.
[ADR 0151](0151-explicit-single-instance-invitation-application.md) gives
an adopted ordinary invitation an independently authorized Apply path.

## Scope and command

Extend the existing organizer decision command with explicit acceptance
for one active ordinary detached original. Bind it to the same pending
proposal, verified proposer, current generation, pinned complete REQUEST,
exact original, independent selected version and expected native revision.
Require a native organizer binding, an actual matching single timing
override and a clean native baseline. Use the proposed same-profile
explicit timing while preserving the rest of the native series. Reject
active cutoffs, RANGE, unabsorbed ADD, reset-only originals, competing
partial publications and incompatible source or roster state.

Resolve and authorize the entire fixed published roster. Require native
read and single-occurrence timing authority, proposal source disclosure,
exact complete proposed native state and independent authorization of the
outgoing detached candidate, its digest and routes. Carry the action's
audit context through both authorization phases. New work requires
terminal prior scheduling deliveries so advancing the generation cannot
withdraw unrelated pending work. Route changes, stale revisions, local
drafts or exhausted bounded work leave the proposal and event intact.

In one transaction update the single native override, resolve the
proposal and enqueue one detached REQUEST for the existing full roster.
Choose the next independent component version and actual whole-second
database stamp using the existing source/version floors. Preserve the
master and unrelated versions and prove the generated body and the
corresponding complete projection using ADR 0199.

## Checkpoint and subsequent publication

Use the existing scheduling publication, delivery, attempt and proposal
tables. Add a dedicated publication kind and bounded versioned private
envelope in the existing string columns. Keep the outgoing detached
bytes, complete updated REQUEST evidence, prior complete basis,
selected original, native projection and component ledger distinct.
Legacy full publications remain readable. Historical exact decision
retries reauthorize the retained immutable candidate and routes.
Workers verify the current generation, target, digest, authority,
expiry and fenced lease before submission using the existing synthetic
transport boundary.

After terminal delivery allow one explicit full REQUEST to absorb the
partial proof. Reconcile versions from the complete projection and
retain the accepted timing. Other new partial and lifecycle operations
that cannot consume the checkpoint must reject until absorption. A
returned detached REQUEST follows ordinary typed intake and explicit
recipient Apply. Separate review covers broad bundle reconciliation,
RANGE participation, concurrent partial publications and real mail.

## Alternatives and validation

A full-bundle response would require a different recipient workflow
for an ordinary adopted invitation. Reusing an occurrence-restoration
kind would conflate cancellation history with a timing-only decision.
Use a distinct checkpoint and the existing detached intake path.

Verify all timing profiles, exact one-component publication and full
roster, unchanged other versions, stale or failed authorization,
historical retries, disclosure, concurrent commands, recovery around
commit/submission and explicit full absorption. Exercise generated
clients and connected Flutter through trusted synthetic round trip
and recipient Apply. Record what the hosted workflow runs after the
maintainer lifts its pause.

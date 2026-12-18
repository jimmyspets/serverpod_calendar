# Timezone activation handover for incompatible organizer checkpoints

This proposal extends [ADR 0209](adr/0209-transactional-timezone-data-upgrade.md)
after the [organizer withdrawal rehearsal](timezone-organizer-changed-withdrawal-proposal.md#two-host-rehearsal).
The rehearsal preserved the exact old packet and terminal delivery audit.
The candidate rejected ordinary scheduling status because its parser
correctly rejects the retained packet's old time-zone definition.

## Status and source evidence

Before activation, read the complete retained checkpoint with the
exact old artifact. Verify the immutable packet, checkpoint digest
and published operation against the current event, calendar, UID
and publication. Capture only the typed operation, exact original
identity where applicable, sequence/stamp floors, delivery identity
and the fact that the checkpoint requires historical rules. Bind the
accepted evidence to both artifacts and the owner activation receipt.
Require the complete existing disclosure and operation-specific
authorization whenever a candidate status read uses this evidence.
Do not expose a caller-supplied publication or artifact identity.

Keep retained original timing semantics and payload bytes available
only through their authorized historical record. The ordinary status
response may describe the verified publication and terminal outcomes
without interpreting the old checkpoint under new rules. Preserve
absence and exact cancellation/range distinctions. Missing or
conflicting evidence still fails unavailable. Preserve the existing
retention of the packet, attempts and receipts.

## Explicit replacement

An organizer must explicitly publish a new message with current native
source and current artifact. A reviewed historical baseline supplies
the prior immutable identity, method profile, exact roster, recurrence
and independent version floors. The current policy must authorize the
complete new projection, source and recipients. Require exact old and
new artifacts and keep version advancement, current binding checks,
retry identity and delivery fencing atomic. Existing pending delivered
history remains immutable. No replacement is created by the switch.

Initially permit only a native ordinary non-recurring REQUEST with a
verified complete prior REQUEST checkpoint and terminal delivery
roster. Continue to fence historical recurring, cancellation and range
lifecycle compositions unless a separate exact projection is approved.
An operation requiring the old checkpoint must never silently use the
new resolver to reinterpret old originals or erase prior version floors.

## Evidence

Test two real hosts, a retained changed packet rejected by the candidate
parser, authorized status and denied disclosure, a prompted explicit
candidate publication, monotonic version floors, retries, stale source
and authority, and history preservation through rollback.

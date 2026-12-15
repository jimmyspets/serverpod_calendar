# Timezone activation withdrawal of changed organizer packets

This proposal applies the changed-packet rule in
[ADR 0209](adr/0209-transactional-timezone-data-upgrade.md) to a current
organizer invitation or information publication. Require a positive
proof that the candidate changes the saved wire or its exact source
projection. Keep inconclusive evidence blocked.

- Recapture the immutable publication, exact wire bytes and complete
  published roster under both artifacts. Bind the changed result to
  the saved publication, actual calendar and event, recipient routes
  and current host policy. The coordinated host explicitly approves
  withdrawal of the exact verified scope. An old artifact packet
  cannot establish a changed projection by itself.
- Withdraw a pending delivery only when the exact ledger is empty,
  there is no held claim or previous lease fence, and the host has
  verified no downstream handoff. Preserve terminal deliveries and
  accepted receipts. A verified acceptance can use the separate
  accepted transport action in the same activation transaction. A
  doubtful handoff, missing sibling or previously attempted pending
  delivery blocks this action.
- Set the existing terminal organizer delivery outcome and a private
  timezone-change reason without replacing the packet or advancing its
  published sequence. Record the opaque host audit privately and
  recompute the publication aggregate once from the complete resulting
  roster. A failed or stale write rolls back with the activation.
- Subsequent publication requires a new explicitly authorized ordinary
  action on the candidate build and its current source. Activation
  creates no replacement mail and preserves the existing expiration
  and retention policy.

Validate different projection with the same UID, exact roster and
explicit host review, accepted history, undispatched withdrawal,
stale source or route, active claim, packet retention, and rollback
when later writes fail. Rehearse that the candidate worker never
submits the withdrawn packet.

## Implementation

The organizer wire verifier records a positive `wireChanged` result
only for a validated current packet with a known named-zone offset or
daylight change under the candidate artifact. Invalid packets, unknown
coverage and missing zones remain blocked. The proof covers the named
zone definitions used to validate and produce the packet.

Install the [owner withdrawal SQL](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_organizer_withdrawal_v1.sql)
after the organizer wire results and carry-forward stage, before the
final organizer activation functions. Use
`serverpod_calendar_read_timezone_organizer_withdrawal` with the exact
no-handoff audit digest. The owner must use the coordinated host's
decision about that capture when calling
`serverpod_calendar_stage_timezone_organizer_withdrawal`. During final
activation supply the current approval and no-handoff evidence as
`authorityDigest` and `withdrawalAuditDigest` in the organizer delivery
map. Changes to the exact packet, native source or roster invalidate
staging. A changed publication cannot retain any eligible pending
delivery. Verified acceptance of another delivery can be applied in
the same transaction.

Withdrawn deliveries use the existing superseded outcome. The
owner-only audit keeps the reason and the exact proof and decision
digests until delivery retention expires. The packet, sequence,
attempt history and prior receipts are preserved. No replacement is
created by activation.

## Two-host rehearsal

Run `python tool/timezone_rehearsal_hosts.py --reuse-bundles --atomic --active-data --withdrawal`
with the two synthetic host bundles. The exercise publishes a zoned
invitation through the generated client and pauses automatic test
sweeps until the gate is closed. It verifies the changed native timing
and saved packet with the actual artifacts. The owner withdraws the
queued delivery using synthetic host and no-handoff evidence, and
reopens on the candidate. A UTC control packet confirms that the
candidate worker and synthetic transport ran. The withdrawn packet
has no attempt and creates no transport artifact after activation or
rollback.

The candidate's ordinary scheduling status read can still reject the old
timezone-dependent checkpoint. Reading ordinary native event state
continues to work. A candidate-compatible path for reading and replacing
these retained publications is described in the [historical checkpoint handover proposal](timezone-organizer-historical-checkpoint-proposal.md).

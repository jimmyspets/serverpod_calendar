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

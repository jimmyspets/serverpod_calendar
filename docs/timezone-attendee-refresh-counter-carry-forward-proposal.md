# Timezone activation for unchanged attendee REFRESH and COUNTER

This proposal extends [ADR 0209](adr/0209-transactional-timezone-data-upgrade.md)
to the existing outgoing attendee REFRESH and COUNTER delivery
families. It covers never-attempted commands whose exact packet and
required invitation source can be validated under both builds.

- Capture complete delivery inventories under the closed gate.
  Bind the actual private attendee, immutable command, exact saved
  route and organizer, current invitation and pinned source, original
  occurrence where present, and original retry and expiry window.
  Require an empty attempt ledger and no held or historical lease.
- Use the existing method-specific worker checks under both builds
  to reproduce the exact submission. REFRESH preserves the selected
  invitation version and exact occurrence requested. COUNTER preserves
  the proposed timing, selected source version, command and exact
  original where present. Check the relevant named zones and source
  projections without adopting or editing the invitation.
- Require fresh actor-free coordinated authority for the private
  source and the actual organizer route. Repeat the current decision
  inside the locked owner activation transaction. A successful keep
  leaves the delivery, private command, source, versions and attempts
  untouched. The candidate worker rechecks ordinary eligibility
  before using the exact retained message and delivery key.
- Changed or inconclusive packets, stale source or routes, previous
  attempts, and unresolved handoffs remain blocked until a separate
  disposition is implemented.

Validate ordinary and supported recurring originals, stale private
source and current revisions, zone differences, unavailable authority,
unrelated recipients, retained attempts, complete inventory and
synthetic candidate transport.

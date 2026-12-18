# Timezone upgrade booking review

The maintainer approved this design in PR #343. It covers the booking and availability review required by
[ADR 0209](adr/0209-transactional-timezone-data-upgrade.md). It uses the
existing combined calendar coverage and same-calendar booking overlap
proofs. The host continues to decide which calendars represent resources
and what changes are acceptable.

## Review and activation

- Require completed combined coverage and booking overlap evidence for
  every inventoried active calendar. Bind the overlap report to the exact
  booking input digest and the same scope revision, preparation revision
  and artifact pair as combined coverage. A blocked or incomplete report
  prevents activation.
- Before activation require an explicit host decision for each calendar
  whose combined coverage, individual booking occupancy, or overlap
  geometry changes. Bind the decision to both report digests and the
  host's reviewed resource grouping and policy version. Require a host
  policy review when a resource's bookings span calendars. In the first
  implementation, an affected multi-calendar resource blocks activation
  until group-wide overlap evidence is available.
- Use the schema owner's offline preparation command for recording
  decisions. The host supplies the authenticated operator decision and
  an opaque audit reference through its trusted maintenance entry point.
  The calendar module stores that reference and bounded decision fields
  without calendar text or operator credentials. A declined decision
  blocks activation. Only an affirmative decision for the current
  evidence allows a changed calendar to participate.
- Recheck coverage, overlap evidence, and host decisions while holding
  the final activation and scope locks. Bind rechecks to the current
  host policy version and resource grouping captured under the
  maintenance freeze. Confirm that these host inputs remain frozen for
  the activation transaction. A host that cannot provide this
  coordination is ineligible for changed-calendar activation.
- Exact retries return existing evidence or decisions. A conflicting
  decision requires a new preparation. Scope changes invalidate the
  relevant evidence. Use the existing bounded preparation cleanup to
  remove the private rows after abort or commitment.

A decision permits the recomputed candidate projection to participate
in activation. Native timing, booking records, resource associations
and exclusive booking policy stay under their existing write paths.

## Acceptance

Exercise identical aggregate coverage with newly introduced overlap,
changed individual bookings masked by existing occupancy, unchanged
calendars, stale grouping and policy, unavailable review authority,
declined review, exact retry, interrupted recording, and cleanup.
Include a positive single-calendar resource case and an affected
resource backed by multiple calendars that must block this increment.

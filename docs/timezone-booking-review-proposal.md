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

## Owner commands

After both proof recorders succeed, the owner reads the combined binding
with `serverpod_calendar_read_timezone_booking_review`. For a changed
calendar, the trusted host records the binding digest, its policy version
digest, its resource grouping digest and size, the explicit decision
and an opaque audit reference. The grouping size is zero for a calendar
outside a resource grouping and one for a single-calendar resource. Higher
values require group-wide evidence before approval. The [shared resource review proposal](timezone-booking-group-review-proposal.md)
defines the additional evidence and decision for these groups.

In the activation transaction, the host must keep its reviewed policy and
grouping facts coordinated with the maintenance freeze and pass those
facts to `serverpod_calendar_preflight_timezone_booking_review`. The
input is keyed by changed calendar UUID and contains the corresponding
`policyDigest`, `groupingDigest` and `groupSize`. The preflight acquires
the activation and scope locks, rejects unresolved evidence or changed
host facts, and returns the affected scope IDs for the final writer.
The host entry point owns the coordination of its policy data and the
transaction that consumes this preflight.

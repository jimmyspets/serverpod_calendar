# Timing counterproposals for one published occurrence

[ADR 0198](adr/0198-single-occurrence-event-counter.md) applies to a
known active original with a retained ordinary detached REQUEST on
an adopted recurring series. The attendee proposes a new start and
end in the source timing profile. The original stays fixed even when
the published or proposed start moves. The private source pin keeps
the component's independently optional SEQUENCE.

The organizer sees the original and the proposed timing. Private
review checks the verified proposer and the matching detached
component in the full current publication. The organizer can dismiss
the proposal or explicitly send DECLINECOUNTER to its verified route.
The decline includes its exact RECURRENCE-ID and effective original
SEQUENCE. The attendee records the decline only after trusted
correlation to the exact submitted proposal and route.

The organizer proposal table and review projection add a nullable
typed original. Existing scalar rows keep their meaning. The attendee
proposal, receipts, attempts and source pins use their existing
storage. Source changes, cancellation and active ADD or cutoff layers
guard new actions and dispatch. Exact historical retries reauthorize
retained evidence and preserve the original result and delivery.

This profile uses synthetic transport. Organizer acceptance for an
eligible native occurrence follows the
[detached publication workflow](occurrence-counter-acceptance.md).

## Validation

- The four direct COUNTER and MIME suites passed 65 tests. They cover
  DATE, UTC and named-zone originals, independent versions, omitted
  and explicit zero proposal SEQUENCE, a verified decline, mismatched
  originals and unchanged native state.
- The pinned Serverpod CLI generated the nullable field migrations.
  Fresh and populated upgrade checks passed and preserved scalar
  COUNTER proposals with null originals.
- Core and iCalendar passed 540 and 642 tests respectively on both VM
  and Chrome. The calendar module passed 820 VM and 31 Chrome tests.
  The example release web build passed.
- `dart run tool/scheduling_work_smoke.dart --instance-counter` and
  `dart run tool/invitation_work_smoke.dart --instance-counter` passed
  across two independent hosts with actual process loss around commit
  and synthetic submission. Retries preserved the private decision and
  exact delivery identity and bytes.
- `dart run tool/host_smoke.dart --flutter --browser-only --instance-counter`
  passed across two authenticated synthetic hosts. The attendee entered
  a proposed time in connected Flutter. The organizer reviewed and
  explicitly declined through generated clients. The attendee received
  a verified decline for the exact original and proposal.
- Workspace analysis passed. Full hosted validation is deferred while
  the checks workflow is paused.

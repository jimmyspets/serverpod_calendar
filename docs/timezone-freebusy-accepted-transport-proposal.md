# Timezone upgrade free/busy acceptance reconciliation

The maintainer approved this design in PR #358. It covers the interrupted free/busy submission case under
[ADR 0209](adr/0209-transactional-timezone-data-upgrade.md) where trusted
host transport evidence confirms that the exact packet was accepted
and the application did not record the terminal outcome.

## Evidence and bounds

- Require completed captured delivery inventory, the exact current
  command and delivery, and the complete bounded attempt ledger.
  Require a matching submission attempt, the exact delivery identity,
  packet digest, lease fence, and authorized route. The transport audit
  must identify that attempt using a stable authority reference and
  verify acceptance of the same packet. An expired lease, a missing
  ledger outcome, or the absence of a local receipt alone is insufficient.
- Perform transport verification through the trusted host in its
  coordinated maintenance transaction. Require the previous host workers
  to be stopped and the reviewed claim drained before the final write.
  A live claim, unavailable audit, ambiguous attempt, or conflicting
  receipt blocks this action.
- Stage one typed accepted disposition per delivery. Bind the exact
  captured artifacts, command and route digests, attempt and fence, and
  opaque host audit digest. Preserve the existing case-sensitive identity
  and use the worker's existing bounded receipt field. Exact retries
  return the stage. Conflicts require fresh preparation. Cleanup discards
  the stage before deleting its referenced delivery work.

## Transaction

Recheck the attempt and coordinated transport evidence under the final
activation and scope locks. Set the exact delivery terminal as accepted
using database time, clear its lease, and record the bound transport
receipt. Preserve the prior attempt observations, delivery key, queued
packet and source references. If the last pending sibling becomes
terminal, set the command's terminal time using the same clock reading.
Count the actual delivery and command writes in the overall budget.
A lease or revision mismatch rolls back the activation.

The terminal result records provider acceptance. It makes no claim about
receipt, presentation or action by the recipient. This disposition has
no retry or transport path. Work with unknown acceptance or a verified
non-acceptance requires its own approved decision.
The [verified non-acceptance proposal](timezone-freebusy-nonacceptance-proposal.md)
covers the separate case where the host can rule out acceptance of
every attempt for an otherwise eligible packet.

## Acceptance

Use synthetic transport and test exact acceptance, stale and active
leases, conflicting audit, wrong route or packet, a lost final response,
unchanged history, both command aggregation cases, and rollback of all
mutations if activation fails. Confirm the candidate worker never sends
the reconciled delivery after reopen.

## Maintenance entry points

`serverpod_calendar_read_timezone_freebusy_acceptance` recaptures the
interrupted latest attempt and verifies its complete ledger, lease and
bound packet. The schema owner verifies the stopped workers, the
drained claim, and the trusted transport audit in the coordinated host
transaction. It supplies the accepted outcome and exact input, attempt,
fence, packet and route binding to
`serverpod_calendar_stage_timezone_freebusy_acceptance`, with the opaque
audit digest and bounded case-sensitive receipt. Keep the receipt and
private source out of logs.

`serverpod_calendar_check_timezone_freebusy_acceptance` rechecks a
staged disposition against fresh coordinated host audit evidence. It
returns identifiers and the receipt size. In the final transaction,
`serverpod_calendar_preflight_timezone_freebusy_acceptance` checks the
complete captured scope set and exact current audits keyed by delivery.
It returns the planned terminal updates, affected scope IDs, shared
database timestamp, and measured row and byte counts. A command is
planned for closure only if every pending sibling has a verified
terminal disposition. The final writer must combine these results with
the other dispositions and apply the updates with the artifact switch.

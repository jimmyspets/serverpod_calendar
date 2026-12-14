# Timezone activation for changed alarm plans

This proposal covers the first rebuild action under
[ADR 0209](adr/0209-transactional-timezone-data-upgrade.md). It applies to a
ready event or task plan whose paired proofs show a changed relative
schedule. The owner explicitly approves the exact changed projection
before staging the rebuild. The maintainer approved the design in PR #371.

- Finish the plan and firing inventories under the closed gate. Require a
  current ready plan with a verified changed projection, complete coverage
  of the bounded pending set, and no active claims. Each affected pending
  automatic relative firing must have a current paired timing result,
  zero attempt history, and verified no downstream handoff. Bind the host
  decision to the exact plan, evidence, recipient and audit. Recheck
  coordinated worker authority before activation.
- Preserve all personal actions and delivery history. This first rebuild
  blocks if the alarm has pending fixed or snoozed work, an unresolved
  claim, or accepted or uncertain history that could overlap the
  replacement schedule. The host must verify the absence of an unresolved
  downstream notification. Local absence is insufficient to establish it.
- In the same activation transaction, advance the alarm generation once,
  fence and mark the plan dirty for a fresh scan, and make its exact old
  pending automatic firings terminal with the audited timezone rebuild
  reason. Preserve their original keys, UTC values and prior attempt
  evidence. Check each generation and fence for overflow and account for
  every alarm, plan and firing write in the approved limits. A mismatch or
  stale input rolls back the switch.
- Rebuild through the ordinary candidate alarm worker after the separate
  reopen. The dirty plan cannot deliver old or replacement firings. The
  worker must complete a fresh window with normal authority, suppression,
  expiry, coalescing and retry rules before it claims replacement work.
  New firings use the candidate plan generation and new delivery IDs.

Pass the explicit approval as `rebuildApprovalDigest` when calling
`CalendarModule.reviewTimezoneAlarmCarryForward`. The alarm preflight
binds it to the paired changed projection and accounts for the complete
checked write set. The [alarm rebuild write step](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_alarm_rebuild_write_v1.sql)
applies that plan in the final activation transaction and checks the
actual row and byte totals. A pending firing still needs time remaining
when reviewed. Retained acceptance or attempted transport for this alarm
blocks the rebuild while no safe disjoint replacement is established.

Use synthetic authority and delivery to verify a changed relative firing,
a changed plan with no pending rows, stale evidence, active claim,
accepted history, pending snooze, generation overflow and write rollback.
The final two-build rehearsal must verify that the old firing stays
terminal and the candidate worker claims a replacement only after reopen.

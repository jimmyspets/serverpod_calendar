# Timezone upgrade free/busy sibling dispositions

This proposal connects the approved free/busy carry-forward, transport
acceptance, and retry actions under
[ADR 0209](adr/0209-transactional-timezone-data-upgrade.md). A single
command can have recipients with different dispositions. The final
activation transaction must decide the command outcome from the entire
locked sibling set.

The maintainer approved this design in PR #366.

## Composition

- Recheck each captured delivery under the same activation and scope
  locks. Require exactly one current outcome per sibling. A sibling may
  already be terminal, have verified acceptance staged for this
  activation, or qualify to carry forward or retry. Unknown outcomes,
  incomplete audit or source proof, expired retry work, or an active
  claim block the command and activation.
- Count a verified acceptance as terminal for command planning only
  after the exact attempt and coordinated audit revalidate. Leave
  delivery rows untouched until the final transaction's write phase.
  This permits a verified accepted sibling and a separately verified
  queued sibling to participate in the same command.
- Set one command terminal timestamp when all its siblings are terminal
  or will become terminal in this transaction. If an eligible pending
  snapshot delivery remains, account for one command validation identity
  rewrite under the existing paired proof. Preserve the command's exact
  packet and source references. An eligible data-free sibling adds no
  command identity rewrite. A command receives at most one planned
  write, and each delivery and affected scope is counted once.
- Apply terminal updates, necessary lease resets, and command changes
  together with the existing activation identity and receipt commit.
  Recheck actual write counts and preserve each delivery's existing
  packet, key, and attempt observations. A mismatch or failure rolls back
  the whole transaction. Reopen remains a separate operation.

## Implementation

The [command binding stage](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_freebusy_command_binding_stage_v1.sql)
accepts an exact verified acceptance audit for a pending snapshot sibling
in the same stage as current carry-forward evidence for the other
siblings. Supply those audits through `acceptanceAuditDigests` on
`CalendarModule.timezoneFreeBusyCommandBinding`. The stage requires at least
one eligible pending snapshot sibling. When all deliveries will be
terminal, the acceptance preflight accounts for the shared command.

The [combined preflight](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_freebusy_command_activation_preflight_v1.sql)
takes the reviewed acceptance audits by delivery ID. It verifies the
complete inventory and checks the audit against both the transport stage
and any snapshot command stage. The
[free/busy write step](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_freebusy_activation_write_v1.sql)
applies this plan under the same activation transaction. It preserves
packets, delivery keys, attempt records, and fences. It requires the
actual row and byte counts to match the plan. The final activation
procedure still has to call this write step after all families pass
their preflights and commit the gate and receipt together.

## Acceptance

Use synthetic transport and exercise one accepted and one eligible
queued sibling, two terminal acceptances on one command, stale or
conflicting audits, a missing sibling, lost response, exact receipt
replay, and full rollback after a later write fails. The candidate must
preserve the accepted history and resume only the eligible delivery
through its existing fenced worker.

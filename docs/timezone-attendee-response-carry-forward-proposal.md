# Timezone activation for unchanged ordinary attendee responses

This proposal extends [ADR 0209](adr/0209-transactional-timezone-data-upgrade.md)
to a never-attempted private attendee REPLY. It covers the existing
ordinary single event, recurring master and separately supported
single-occurrence response profiles. Finite-suffix response delivery
has an independent inventory and remains separately fenced.

- Require a complete captured response inventory for the exact gated
  scope. Bind each pending delivery to its immutable command and
  payload, active personal response and source pin, invitation and
  organizer address, approved route, retry/expiration window, and
  exact recurring original and selected response evidence where
  applicable. Reject a previous lease, any attempt ledger entry,
  terminal inactivity, stale or unavailable source and incomplete
  capture.
- Use the existing actor-free worker checks with current coordinated
  authority, including independent access to the actual recipient's
  private response source. Recheck the latest source and exact routing
  under both compiled artifacts. Require the exact retained REPLY
  bytes and supported source semantics to agree. Preserve the
  distinction between each original occurrence and its master.
- Recheck the current host decision in the owner activation
  transaction. An eligible keep leaves delivery, response choice,
  source, original identities, retry window and attempts untouched.
  The candidate worker rechecks ordinary eligibility after reopen.
  Missing, changed or inconclusive evidence and any interrupted
  handoff remain blocked until a separate disposition.

Validate all supported response target shapes, changed named-zone
semantics, stale source pin or personal revision, another principal,
changed route, active or historical lease, incomplete inventory, and
candidate delivery with a synthetic transport.

## Implementation

Use the [capture SQL](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_attendee_response_inputs_v1.sql)
to read the exact queued REPLY and current private state. Recurring
selection evidence binds all of its retained source pins and their
actual invitation entries. The capture digest covers these inputs
and the exact route without including recipient text in its facts.

Use `CalendarModule.checkTimezoneAttendeeResponse` on both compiled
builds. It uses the worker's actor-free source and route checks,
requires coordinated invitation and response policy, and records the
exact submission and zone projection fingerprint. It neither claims
the delivery nor changes the personal response. Repeat the current
check in the locked owner activation transaction. Supply
`attendeeResponses` keyed by delivery ID, with each entry containing
`currentAuthorityDigest` and `candidateAuthorityDigest`.

# Timezone activation for unchanged finite-suffix attendee replies

This proposal extends [ADR 0209](adr/0209-transactional-timezone-data-upgrade.md)
to the existing finite-suffix attendee REPLY command. A never-attempted
delivery may stay queued when both compiled artifacts reproduce the
same complete reply and its exact selection.

- Capture complete delivery inventory under the closed gate. Bind the
  actual private attendee, immutable command, saved wire, current
  invitation, source, approved route, retry/expiration window and
  recorded first and last original. Require an empty attempt ledger
  and no earlier lease fence.
- Bind every ordered original in the suffix, the current personal
  revision and latest response of each target, and all current source
  and selection pins. Reuse the worker's bounded packet and preview
  checks under each build. Require the exact bytes, ordered targets,
  source projections and required zone rules to agree. A missing
  target, stale revision, or changed source blocks the whole delivery.
- Require the existing actor-free, coordinated recipient and route
  authority for every target. Recheck the current decision inside the
  locked owner activation transaction. A successful keep leaves the
  response, all personal states, source pins, and attempt ledger
  untouched. The candidate worker rechecks ordinary eligibility
  before handing the saved packet to transport.

Validate both supported finite-suffix source profiles, exact ordered
target and source bindings, a stale member or pin, changed zone,
recipient or route, active or historical lease, incomplete inventory,
and synthetic candidate transport. Changed packets and interrupted
handoffs require their own dispositions.

## Implementation

Use the [attendee capture procedure](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_attendee_response_inputs_v1.sql)
with the finite-suffix flag. It binds the exact receipt order, every
current target revision, the active selection and all retained pins.
It also verifies the unchanged queue state and empty attempt history.

Call `CalendarModule.checkTimezoneAttendeeResponse` with
`finiteSuffix: true` on both compiled builds. The existing suffix
worker reprojects the complete packet and checks current coordinated
authority for each target without changing response state or claiming
delivery. Repeat the current check under the owner lock. Pass
`attendeeSuffixResponses` keyed by delivery ID, with each entry
containing `currentAuthorityDigest` and `candidateAuthorityDigest`.
A successful keep leaves every original response and attempt untouched.

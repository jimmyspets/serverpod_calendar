# ADR 0196: Explicit recurring-master VEVENT REFRESH

Status: **Accepted by explicit maintainer agreement on 2026-11-29. Scoped runtime implemented.**

See the [implementation and validation guide](../recurring-master-refresh.md).

## Context

[ADR 0190](0190-authenticated-event-refresh.md) and
[ADR 0191](0191-attendee-event-refresh.md) implement the
two directions of private non-recurring invitation recovery. A recurring
attendee may also need the current master invitation. The first recurring
profile can use the same explicit request and resend actions when the
entire supported series fits one authorized published REQUEST.
[RFC 5546 section 3.2.6](https://www.rfc-editor.org/rfc/rfc5546.html#section-3.2.6)

## Supported source and target

Require a known ordinary recurring master invitation and one complete
REQUEST carrying a supported DATE, UTC or exact named-zone recurrence.
Keep the existing supported RRULE, RDATE, EXDATE and PERIOD meanings and
the exact source component and version. Require an active REQUEST and
verified attendee and organizer routes. The attendee may use the request
when the invitation is adopted or unadopted. Review, dismissal, local
calendar drafts and participation keep their independent lifecycles.

A whole-series REFRESH has one VEVENT with UID, ORGANIZER, one verified
ATTENDEE and actual whole-second database DTSTAMP. Preserve the existing
optional organizer-intake COMMENT profile. No instance identity, RANGE,
proposed timing, recurrence payload, participant-role changes or SEQUENCE
appears on the attendee-generated wire message. Independently pin the
authorized exact REQUEST and its optional source SEQUENCE.

Exclude cancelled masters, detached or bundled publications and series
with active partial ADD, cutoff, cancellation or other occurrence state
requiring a different current REQUEST. On the organizer side prove that
the exact latest publication represents the complete allowed series.
On the attendee side reject current partial evidence the retained master
cannot represent. Preserve known exact retries under the existing
retention and review rules. Preserve the non-recurring source guards of
COUNTER and other callers that share invitation helpers.

## Explicit organizer action

Trusted intake must resolve the actual organizer scope, event binding
and attendee route independently of the raw MIME or bare UID. Reuse the
private reviewing and dismissal behavior. Receipt sends nothing. Check
retained receipts before new admission as permitted by the existing
source and authorization contract.

The organizer explicitly resends the exact current published master
REQUEST to the verified requester. The reviewed publication ID and
generation guard a new command. Validate terminal prior delivery for that
requester and the current exact route and disclosure authority. Preserve
all recurrence, named-zone definitions, source omissions, version
stamps and wire participant properties. The resend has a distinct
transport delivery identity. Native drafts, full-publication ordering
and participation remain independent.

The returned REQUEST enters ordinary trusted invitation processing.
The recipient reviews any newer source and explicitly applies it using
the existing recurring-master workflow. A returned message establishes
neither automatic application nor an association with a pending request.

## Reuse, authority and validation

Reuse the existing organizer and attendee REFRESH DTOs, private tables,
quotas, expiry, leases and attempt retention. Select the source mode from
the exact verified stored source and binding. A retained receipt may use
its historical eligible source and cannot reactivate withdrawn work.
Current dispatch verifies the exact source, mode, recipient route,
authority, generation, expiry and lease. Keep authorization independent
of calendar application or participation. Authorize the entire immutable
message and route in both command phases and again on actor-free
dispatch. External fresh checks preserve the documented after-check
race. No table migration is expected.

Exercise an explicit synthetic recurring round trip through generated
clients and connected Flutter. Cover DATE, UTC and exact named zones,
whole-series identity, preserved RDATE/PERIOD and EXDATE meaning, adopted
and unadopted review, cancelled/stale/partial/unknown target rejection,
withdrawn route and source, exact historical retries, older retained
non-recurring rows and real two-host process loss. Verify no duplicate
application, no automatic send and frozen bytes on retry. Obtain the
full exact-head hosted result.

Unknown-UID recovery needs a separate host discovery and authority
contract. Detached and bundled REFRESH, recurring COUNTER and real
iMIP delivery remain separate work.

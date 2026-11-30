# Recovering one recurring invitation occurrence

[ADR 0197](adr/0197-single-occurrence-event-refresh.md) extends explicit
VEVENT REFRESH to one known original in an adopted ordinary recurring
series. The action starts from the retained private single-instance
REQUEST. The organizer reviews the verified request and can send the
retained detached component to that requester.

## Attendee request

The invitation review shows the original occurrence separately from
its current timing. The server verifies the current typed source,
permanent adoption link, accepted recurring membership, active
occurrence and independently approved organizer route. The request
contains UID, RECURRENCE-ID, ORGANIZER, one ATTENDEE and a whole-second
database DTSTAMP. A named original keeps its exact validated zone.
The retained source pin preserves the instance's independent optional
SEQUENCE. A returned newer REQUEST follows typed intake and requires
explicit Apply to update the adopted calendar.

## Organizer review and resend

The review identifies the exact original. The server validates the
current complete REQUEST and selects its stored detached component
for that original. This preserves its UID, RECURRENCE-ID, DTSTART,
DTSTAMP, SEQUENCE and published content. The selected REQUEST contains
the detached VEVENT and its required validated zone definitions.
The host approves those exact outgoing bytes and the verified route.

The retained resend pins the full publication digest and stores a
separate immutable instance body and digest. No publication versions
are allocated for a resend. Workers check the current source or
publication generation, authority, expiry and lease before sending.
Historical exact retries reauthorize the retained route and source.
Master requests retain their existing behavior and nullable legacy
rows. Unknown originals, generated occurrences without a stored
detached component, RANGE targets, active cutoff and ADD layers and
live provider transport require separate profiles.

## Validation

- The pinned Serverpod CLI regenerated the module/client and example
  bindings and created matching migrations. The fresh and populated
  schema check passed and preserved existing master review and resend
  records with null instance fields.
- The final REFRESH and scheduling MIME run passed 65 tests. Moved
  DATE, UTC and named-zone occurrences retained the exact published
  component and independent version. The new REQUEST waited for
  explicit attendee Apply in all three profiles. The tests also
  exercised exact retries, wrong or generated originals and RANGE
  rejection.
- Workspace analysis passed. Core and iCalendar passed 540 and 642
  tests respectively on both VM and Chrome. The calendar module passed
  820 VM and 31 Chrome unit tests. The example Flutter release web
  build passed.
- `dart run tool/scheduling_work_smoke.dart --instance-refresh` and
  `dart run tool/invitation_work_smoke.dart --instance-refresh` passed.
  Both probes stopped real processes around commit and synthetic
  submission and verified retry fencing and takeover on a second host.
- `dart run tool/host_smoke.dart --flutter --browser-only --instance-refresh`
  passed across two authenticated hosts. The attendee requested the
  exact original in connected Flutter. The organizer reviewed and
  resent the current moved REQUEST using the generated client, and
  the attendee received it through trusted typed intake. Synthetic
  attendee MIME now carries the original and its required zone.
- Hosted commit `5aba53f` passed inspection and failed in the
  complete Flutter suite when the older instance invitation journey
  could not locate a response action outside the visible card list.
  The repaired fixture passed the focused connected rerun. Hosted
  verification remains deferred during the checks pause.
  [Hosted run 46298998888](https://github.com/jimmyspets/serverpod_calendar/actions/runs/46298998888)

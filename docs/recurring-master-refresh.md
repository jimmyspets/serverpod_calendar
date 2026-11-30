# Recovering a current recurring invitation

[ADR 0196](adr/0196-recurring-master-event-refresh.md) extends both
directions of VEVENT REFRESH to a known ordinary recurring master.
The attendee explicitly requests a current copy from the private
invitation view. The request has one master UID with the verified
recipient and organizer and an actual database timestamp. The
retained invitation source preserves its own optional SEQUENCE.

The organizer reviews the verified request and explicitly resends
the exact eligible published REQUEST to that attendee's route. The
published recurrence, inclusions and exclusions, PERIOD values, zone
definitions and participant claims are preserved byte for byte.
The existing publication generation, source references and worker
delivery IDs continue to fence retries. If active organizer ADD proof
or recipient-side typed partial sources make the master incomplete,
new requests or dispatch are guarded. Historical exact receipts use
the existing authorized retry path.

The existing REFRESH commands, views, private storage and quotas are
reused. A returned REQUEST travels through ordinary trusted recipient
intake. A newer source needs explicit calendar Apply. Native drafts,
adoption decisions and participation remain independent. The example
uses synthetic transport. Detached, bundled and unknown-UID recovery
and live provider transport require separate profiles.

Recovery of one retained detached component follows the
[single-occurrence profile](single-occurrence-refresh.md).

## Validation

- Workspace `dart analyze --fatal-infos` passed. The core and
  iCalendar suites passed on both VM and Chrome (540 and 642 each).
  The Serverpod calendar module passed 820 VM and 31 Chrome tests.
- The affected REFRESH, organizer ADD, organizer and attendee COUNTER,
  and scheduling MIME suites passed 66 cases. The REFRESH tests cover
  DATE, UTC and exact named zones, an attendee retaining source version
  zero, exact organizer resend with PERIOD and EXDATE values, historical
  retries and a newer REQUEST awaiting explicit Apply. The same suite
  verifies that a current detached notice or active ADD fences new
  whole-series work while preserving a retained receipt.
- The existing storage and generated module schema are reused.
  The pinned Serverpod generator regenerated the example's synthetic
  ingress endpoint and client bindings.
- `dart run tool/scheduling_work_smoke.dart --recurring-refresh` and
  `dart run tool/invitation_work_smoke.dart --recurring-refresh`
  passed. The two-host probes stopped real processes around receipt or
  command commits and synthetic submission and exercised stable retries
  and lease takeover.
- `dart run tool/host_smoke.dart --flutter --browser-only --recurring-refresh`
  passed across two independently authenticated synthetic hosts. The
  attendee requested a current copy in connected Flutter, then the
  organizer reviewed and resent the exact publication through the
  generated client. The example's evidence policy now verifies the
  active synthetic organizer on this path.
- `flutter build web --no-pub` passed for the example app.
- Hosted commit `1222456` passed inspection and reached the complete
  connected Flutter suite. Runtime failed while opening a retained
  instance history entry before its control was available. The browser
  journey now waits for a hittable control and scopes assertions to
  the exact fixture. The corrected commit requires a fresh full run.
  [Hosted run 46285922119](https://github.com/jimmyspets/serverpod_calendar/actions/runs/46285922119)
- The hardened instance-history browser journey passed locally against
  two synthetic hosts using
  `dart run tool/host_smoke.dart --flutter --browser-only --instance-invitation`.

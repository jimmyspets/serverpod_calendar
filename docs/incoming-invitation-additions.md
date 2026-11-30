# Incoming additions to adopted invitations

[ADR 0192](adr/0192-known-series-event-add.md) selects one inbound VEVENT
ADD for an adopted ordinary recurring invitation. A host verifies the
actual organizer, recipient and existing invitation link through trusted
delivery context. The source can omit ATTENDEE when the retained REQUEST
and trusted route establish the recipient. The example simulates verified
delivery with local synthetic MIME.

## Projection and permissions

The typed DTSTART is a proposed new original in the accepted series.
The module checks its exact DATE, UTC or named-zone profile and proves
absence under the bounded recurrence work budget. It validates that the
new occurrence can be represented by one plain RDATE with inherited
timing and content. Source SEQUENCE and DTSTAMP stay in private ADD
proof. The accepted REQUEST retains its original version and contents.

Install `CalendarInvitationRuntime.addHost` for dedicated receipt, read,
dismissal, Apply and later absorption approval. The host receives the
verified recipient and link, current event, retained REQUEST and exact
ADD. Interactive operations also require independent invitation-source
and applicable native calendar or event permissions. Write approvals
run at preliminary and final checks under the configured guarantee.
The documented after-check race applies to external fresh checks.

## Review and Apply

Use the generated `calendarInvitation.additions(null)` API to review
authorized pending notices across adopted invitations. Passing an
invitation ID reviews its retained history. Flutter exposes **Proposed
occurrences** from Invitation review. Receipt and dismissal only affect
private review. Apply binds the exact notice digest, the reviewed
invitation, accepted application, event and calendar revisions, and a
stable command UUID.

On Apply, a single scope transaction adds the date, advances the native
event revision and stores the command result. A changed source or local
draft blocks the write. An authorized retry returns the same recorded
result. A later full REQUEST can absorb an active addition when its
newer version preserves the exact added original and inherited occurrence.
The module guards application and occurrence response paths that cannot
preserve the augmented accepted baseline. A conflicting packet remains
independently reviewable.

## Private storage

The three tables store ADD notices, trusted receipt identities and the
applied-original ledger. One pending notice per link is permitted. Caps
are 16 notices and 32 delivery receipts per link, 128 notices and 512
delivery receipts per recipient, and 1,024 notices per scope. Each source
has a 32 KiB ceiling. Resolved ingress keys become eligible for cleanup
after 30 days. Active applied proof and the exact REQUEST source stay
pinned. Absorption starts the terminal retention period for the applied
proof, and event deletion releases the ADD records. Activity outside the
approved one-original profile, outgoing ADD and real mail remain future
work.

## Validation

- The complete Dart VM and Chrome unit suites passed for core (540 each),
  the iCalendar adapter (642 each), and the calendar Serverpod module
  (820 VM and 31 Chrome). Workspace `dart analyze --fatal-infos` passed.
- The 104-case focused database run passed, including ADD round trips,
  DATE and named-zone originals, source revocation, local draft conflicts,
  absorption, and regressions for invitation review, update, recurrence,
  occurrence responses and attendee REFRESH.
  The final standalone ADD run passed all seven cases, including the
  pending cap, increasing applied versions and active source retention.
- The pinned Serverpod generator produced migrations for the module and
  example. `python tool/metadata_upgrade_smoke.py --known-add-upgrade-only`
  verified the three empty tables and seven references in fresh and
  upgraded schemas. Populated invitation, source and link rows were
  preserved through upgrade.
- `dart run tool/invitation_work_smoke.dart --known-add` passed across
  two independent hosts. Competing commands and actual process loss
  before and after receipt and Apply commits preserved atomicity,
  receipt identity and exactly one added original.
- The compiled example and
  `dart run tool/host_smoke.dart --flutter --browser-only --known-add`
  passed the connected Flutter review and explicit Apply journey through
  the generated client. `flutter build web --no-pub` passed. The IDE
  tooling daemon had no active app for live reload.

The complete exact-head hosted check is tracked in the
[roadmap](roadmap.md#incoming-vevent-add-for-known-recurring-invitations).

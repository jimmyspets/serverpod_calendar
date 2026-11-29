# Organizer additions to published recurring meetings

[ADR 0195](adr/0195-organizer-event-add.md) adds **Add occurrence and
notify** to a native meeting whose current publication is a supported
ordinary recurring master REQUEST. The command binds the reviewed
native revision, exact REQUEST and publication generation, a start
in the series' DATE, UTC or exact named-zone profile, and a stable
command UUID.

The action proves the start is new under the recurrence budget and
applies one native RDATE. It commits the event update, the exact ADD
source and all recipient intents in the same transaction. The wire
component retains the published UID, organizer and required summary.
It preserves the inherited end or duration form and omits ATTENDEE.
Delivery uses the independently checked fixed recipient routes from
the REQUEST. The ADD sequence is independent of both native revision
and the previous REQUEST's sequence.

The parent publication stays current until a later explicit full
REQUEST absorbs the addition. That action requires terminal ADD
deliveries and matches the effective occurrence, ordinary RDATE and
recipient routes. It publishes a full REQUEST above the ADD sequence
and records absorption in the same transaction. While the ADD is
active, incompatible partial publication, lifecycle, resend and
participation operations reject. Ordinary native edits remain private
and a conflicting draft must be reconciled before absorption.

Retained command retries reauthorize the exact source and routes and
return the original receipt. Actor-free workers check the current
publication generation and reconstruct the frozen effective occurrence
before claiming and submitting a fenced delivery. The same delivery
identity and bytes survive uncertain submissions. Active proof remains
pinned after expiry. Absorbed history is eligible for ordered cleanup
after 30 days. The example records synthetic MIME, including a round
trip through the trusted recipient workflow under
[ADR 0192](adr/0192-known-series-event-add.md).

## Validation

- Workspace `dart analyze --fatal-infos` passed. Core and iCalendar
  unit suites passed on VM and Chrome (540 and 642 each). The Serverpod
  calendar module passed 820 VM and 31 Chrome tests.
- The focused organizer ADD, recipient ADD, organizer and attendee COUNTER,
  and scheduling MIME suites passed 57 cases. The organizer ADD round trip
  used the actual serialized synthetic MIME, explicit recipient Apply and
  later full REQUEST absorption in both calendars. It also checked retained
  sources, ordered pruning, policy rollback, exact retries and DATE, UTC
  and named-zone timing.
- `python tool/metadata_upgrade_smoke.py --organizer-add-upgrade-only`
  passed in fresh and populated schemas. The pinned CLI generated three
  private tables and five references. Existing meeting and REQUEST rows
  were preserved.
- `dart run tool/scheduling_work_smoke.dart --organizer-add` passed
  with two independent processes. The harness confirmed commit visibility
  before and after actual process loss, competing lease exclusion, and
  identical delivery identity, calendar body and MIME on recovery.
- The connected `dart run tool/host_smoke.dart --flutter --browser-only --organizer-add`
  journey passed. It queued the new occurrence from the generated client,
  showed its accepted synthetic delivery, and confirmed full REQUEST
  absorption. `flutter build web --no-pub` built the release bundle.

The [roadmap](roadmap.md#explicit-organizer-vevent-add-of-one-inherited-occurrence)
tracks the full exact-head hosted result.

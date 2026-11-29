# Private attendee event counterproposals

[ADR 0194](adr/0194-attendee-event-counter.md) extends the private invitation
workflow with explicit attendee timing proposals and verified organizer
declines. The generated client can list proposals, queue a new proposal
and read its exact COUNTER and DECLINECOUNTER source. These operations
require private invitation and source access plus independent host
permission. They work with adopted and unadopted invitations. Calendar
application, native event state and participation keep their own state.

An explicit command is bound to the reviewed invitation revision and the
current supported non-recurring REQUEST. The proposal changes the start
and supplies one end or duration in the same DATE, UTC or exact named-zone
profile. The example form accepts an explicit end. The generated command
also accepts a duration. The candidate includes the retained SUMMARY
claim, exact optional source SEQUENCE, actual whole-second database
DTSTAMP, one verified attendee and one independently verified organizer
route. A bounded optional comment is included in the outbound source.

The private proposal record pins the exact REQUEST and preserves the
stable command, route and payload across retries. A new command requires
an eligible source and can hold at most one unresolved proposal per
entry. Receipt retries reauthorize the retained source. Workers are
actor-free, recheck source, route, authority, lease and expiry, and
withdraw unsent work if the source or route changes. A committed
attempt records submission eligibility separately from the outcome.

Trusted adapters must correlate a minimal DECLINECOUNTER to the exact
proposal through evidence independent of its calendar body and ordinary
mail headers. The example uses synthetic organizer delivery and intake
records to prove the pairing. The module checks the pinned UID,
organizer, single proposer and explicit echoed SEQUENCE, plus the
submission eligibility marker. After a verified decline, the proposal
records the private outcome and stops any further work for that
delivery. An older, exactly correlated decline can be retained within its
seven-day window even after a different REQUEST becomes current.
Ordinary REQUEST review makes no inference about a proposal decision.

The proposal, attempts and decline receipts are stored in three
server-only tables. Retention is 30 days after the latest terminal
delivery or decline. Ordered cleanup releases the source pin after
private attempts and decline evidence are removed. See the ADR for
quotas and worker limits.

The example transports record synthetic MIME. Live provider integration,
provider-specific correlation and recurring negotiation require separate
work.

## Validation

- Workspace `dart analyze --fatal-infos` passed. The complete calendar
  core and iCalendar unit suites passed on VM and Chrome (540 and 642
  each), and the Serverpod calendar module passed 820 VM and 31 Chrome
  unit tests.
- The isolated attendee COUNTER, organizer COUNTER, attendee REFRESH
  and scheduling MIME run passed 53 tests. The seven attendee COUNTER
  tests include DATE, UTC and exact named zones, omitted and explicit
  zero SEQUENCE, historical same-sequence declines, source access,
  adopted state, atomic denial, uncertain delivery and pin cleanup.
- The pinned CLI generated module and example migrations.
  `python tool/metadata_upgrade_smoke.py --attendee-counter-upgrade-only`
  verified three empty private tables and four references in fresh and
  populated databases and preserved the existing invitation history.
- `dart run tool/invitation_work_smoke.dart --attendee-counter` passed
  through two independent processes and actual process loss before and
  after proposal commit, synthetic submission and decline receipt.
  It checked competing claims and unchanged delivery key, calendar bytes
  and MIME across uncertain retries.
- `dart run tool/host_smoke.dart --flutter --browser-only --attendee-counter`
  passed the two-user, two-host synthetic round trip and the connected
  Flutter journey using the generated client. The journey reviewed
  the earlier decline and both original sources, then queued a second
  proposal. The example release bundle built with
  `flutter build web --no-pub`.

The complete hosted result is tracked in the
[roadmap](roadmap.md#explicit-attendee-vevent-counter-and-private-declinecounter-receipt).

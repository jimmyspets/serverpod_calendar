# Accepting an occurrence timing counterproposal

[ADR 0200](adr/0200-accept-occurrence-counterproposal.md) extends organizer
review for a known detached occurrence of an ordinary recurring invitation.
In the example, an eligible proposal offers an explicit **Accept** action.
It requires a current native organizer binding, an existing matching single
timing override, unchanged published roster and a clean published baseline.
The organizer must have authority for the proposal, the native timing
change and the exact outgoing message and routes.

Acceptance changes the selected native occurrence, resolves the proposal
and queues one detached REQUEST for the published roster in one transaction.
The detached component keeps the same original and advances its independent
version. The private checkpoint keeps the prior full publication, the new
complete projection and the exact outgoing bytes separate. The command
reauthorizes exact historical retries, and workers check the accepted
proposal evidence and current delivery fence before sending.

The attendee reviews the typed detached invitation and explicitly applies it.
After the detached deliveries become terminal, an explicit full REQUEST can
absorb the timing update and preserve the component versions. Other partial
publication and lifecycle changes that require a complete baseline wait
for that absorption. The publication uses the existing private tables and
adds a generated view enum value without a schema migration. Transport in
the example is synthetic.

## Validation

- The serial example organizer COUNTER, attendee COUNTER and organizer
  REFRESH database suites passed 31 cases. They covered DATE, UTC and
  named-zone acceptance, final authorization rollback, fixed-roster
  delivery, exact retries and full REQUEST absorption. The scheduling,
  invitation response and iMIP unit suites passed 150 cases.
- The serial detached invitation review and Apply suites passed 72 cases.
- Complete core and iCalendar suites passed on Dart VM and Chrome (540 and
  649 cases per platform). Calendar module units passed on VM (820) and
  Chrome (31).
- `dart run tool/scheduling_work_smoke.dart --accept-instance-counter`
  recovered intake and decisions before and
  after commit, and recovered the accepted detached REQUEST after actual
  process loss on either side of synthetic submission with identical
  delivery identity and MIME bytes.
- `dart run tool/host_smoke.dart --flutter --browser-only --accept-instance-counter`
  ran the connected Flutter Chrome journey. It submitted a proposal, accepted and
  received the detached REQUEST through authenticated synthetic transport,
  and verified that the attendee calendar changed only after explicit Apply.
- The local release host bundle and Flutter Web release build succeeded.
- GitHub Actions remains paused by maintainer request. Hosted checks for
  this implementation are pending.

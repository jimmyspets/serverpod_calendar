# Organizer review and resolution of event counterproposals

[ADR 0193](adr/0193-organizer-event-counter.md) covers a timing proposal
for a published native non-recurring invitation. The host verifies the
actual proposer, target and organizer through trusted delivery context.
The module checks the exact source version, organizer, verified attendee
membership and timing profile against the retained REQUEST. Omitted
COUNTER SEQUENCE stays omitted and can match a zero publication version.
A proposal can omit ATTENDEE when trusted delivery proves the proposer.

## Private review

Install `CalendarSchedulingRuntime.counters` with the dedicated host and
transport. The host authorizes receipt, summary review, exact-source
review, dismissal, acceptance, decline and actor-free dispatch
independently. Review and decisions also require applicable event,
source and scheduling permissions. The generated calendar event API
provides `listEventCounters`, `eventCounterSource`, `dismissEventCounter`
and `decideEventCounter`. **Timing proposals** in the Flutter meeting
screen provides those controls. Receipt, review and dismissal leave
the event, published invitation and attendee responses unchanged.

## Accepting or declining

A decision identifies the proposal digest, reviewed publication and
generation, current event revision and stable command UUID. New
decisions require a current non-expired proposal. An authorized retry
returns its recorded result and rechecks the retained source and route
where applicable. The host sees the actual current state and complete
proposed or outgoing values for the operation.

**Accept and notify** requires a clean saved event compared with the
last publication. It changes timing and uses the existing organizer
REQUEST flow with the existing roster. The native write, new publication,
delivery intents and counterproposal disposition share one scope
transaction.

**Decline and notify** freezes a minimal DECLINECOUNTER for the verified
proposer. It echoes the prior publication SEQUENCE explicitly and uses
the current whole database second for DTSTAMP. The native event, local
draft and published generation stay independent. Dispatch reauthorizes
the exact payload and route under the host guarantee before claim and
submission. Generation changes supersede pending decline work. Retries
after uncertain submission reuse the same bytes and delivery UUID.

## Retention and example

The four private tables cover proposals and decision results, trusted
ingress receipts, decline deliveries and attempt outcomes. A proposal
pins the reviewed REQUEST and a retained acceptance pins its resulting
publication. Limits are 16 unresolved proposals per meeting, four per
proposer on that meeting, 32 retained proposals per meeting, 512 per
scope and 1,024 ingress receipt keys per scope. Review and delivery
expire after seven days. Terminal history is eligible for ordered
cleanup after 30 days. The decline worker uses eight attempts,
120-second leases and a 30-second submission timeout.

The example uses synthetic organizer-to-attendee MIME. Attendee
origination and receipt, recurring negotiation, and real transport
remain separate work.

## Validation

- The complete Dart VM and Chrome unit suites passed for core (540 each),
  iCalendar (642 each) and the calendar Serverpod module (820 VM and 31
  Chrome). Workspace `dart analyze --fatal-infos` passed.
- The isolated `dart test --timeout=2x --concurrency=1` run of the
  COUNTER and REFRESH integration files and organizer MIME unit file
  passed 44 cases. Eight COUNTER cases covered exact source authority,
  the zero-version distinction, rollback, named-zone timing, decline
  supersession and retry, and expiry and publication retention.
- The broader local Windows run hit existing scheduling and range
  test timeouts. Isolated runs at twice the per-test timeout passed all
  199 scheduling tests and all 32 range lifecycle tests, with the range
  run performed on the preceding ADD branch.
- The pinned Serverpod generator produced the module and example
  migrations. `python tool/metadata_upgrade_smoke.py --organizer-counter-upgrade-only`
  verified four empty tables and seven references on fresh and populated
  schemas. Existing organizer bindings and REQUEST history were preserved.
- `dart run tool/scheduling_work_smoke.dart --counter` passed across two
  independent hosts. The probe stopped owned processes around receipt,
  acceptance and decline commits and around decline submission. It
  checked atomic acceptance, fencing, stable retries and identical MIME.
- The compiled example and
  `dart run tool/host_smoke.dart --flutter --browser-only --counter`
  passed connected review, exact-source display, decline and acceptance
  through the generated client. The local browser run used its own
  synthetic database and ports.

The complete exact-head hosted check is tracked in the
[roadmap](roadmap.md#organizer-review-and-resolution-of-vevent-counter).

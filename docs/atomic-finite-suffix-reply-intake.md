# Receive a finite-suffix REPLY

[ADR 0202](adr/0202-atomic-finite-suffix-reply-intake.md) adds
`CalendarModule.receiveSchedulingReplyBatch` for trusted organizer
ingress. The host opts in through `CalendarSchedulingReplyBatchHost`
and verifies the sender and exact packet. The service checks every
original against the complete active native publication. It uses the
same per-original version and response state as scalar ingress.

A fresh batch records one private receipt and all per-original responses
in the same scope transaction. A stale, malformed, denied or
out-of-order component causes the entire transaction to fail. Exact
retained retries reauthorize the historical publication and return the
same ordered per-original receipt. The master and native event revision
stay unchanged.

The private batch receipt pins the publication and links its existing
per-original sources. The whole normalized packet is stored once.
Pruning unlinks the sources and releases the publication pin before
ordinary source retention runs. Existing organizer disclosure can read
the authorized scalar source for an individual target.

## Validation

- Fresh generated schema and populated migration passed. Existing scalar
  receipt, source and response rows were preserved.
- The organizer scalar and grouped database suites passed 51 cases.
  A separate focused regression verified that reordered components and
  incorrect or omitted published versions fail atomically.
- Two independent worker hosts tested scalar/grouped races, exact key
  races and actual process loss before and after commit.
- Two authenticated generated clients received synthetic MIME and read
  the resulting private responses across hosts.
- Core and iCalendar passed on Dart VM and Chrome (540 and 659 cases per
  platform). Calendar module units passed on VM (820) and Chrome (31).
  Workspace fatal-info analysis passed. Hosted checks remain paused.

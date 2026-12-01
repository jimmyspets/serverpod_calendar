# Finite-suffix attendee replies

[ADR 0204](adr/0204-send-finite-suffix-attendee-reply.md) adds an explicit
attendee action that combines a finite sequence of original instances
into one VEVENT REPLY. The preview proves the terminal original and
returns the effective version and private response revision for every
selected instance. A command repeats the expected source proof and
ordered revisions. Existing calendar adoption and update actions
remain independent.

An enrolled ordinary master uses the shared recurring evidence and
per-original response state. A complete bundled invitation uses its
stored packet and the existing bundled occurrence state. Independent
component versions survive, including omitted SEQUENCE. Unknown source
history, unabsorbed notices and cancelled originals fail the proof.

One scope transaction records all choices and queues one message.
The worker rechecks every target against the saved source and response
revisions, obtains current host authority for the original route,
and submits fixed bytes with one delivery UUID. A later overlapping
scalar or grouped response withdraws an unsent packet. Other originals
retain their recorded choice and can be sent again through an explicit
action. Each original's activity includes the shared packet outcome.

Host integrations authorize the dedicated grouped preview, send and
dispatch operations plus the relevant per-target operations. The
grouped policy context carries proof, preview, command and receipt.
Background dispatch receives no actor. The example uses its synthetic
attendee transport and supports organizer reconciliation under
[ADR 0202](adr/0202-atomic-finite-suffix-reply-intake.md).

Two private tables retain the shared packet and its attempts. Each
target counts toward existing retained response limits, and the packet
body counts once. Exact retained retries reauthorize the saved basis
and route without reapplying choices. Cleanup releases both delivery
and source evidence under the existing retention boundaries.

## Validation

- Nine final focused database tests passed for typed originals, omitted
  and explicit-zero SEQUENCE, mixed versions, terminal proof, private
  state, final denial, source and scalar supersession, stable retries
  and terminal evidence pruning. A parallel test run hit the SDK's
  default per-case timeout. The serial rerun passed with a two-minute
  limit.
- The affected response regression run passed 111 cases. The separate
  mixed-version MIME loopback passed from attendee send through
  atomic organizer intake and preserved both master responses.
- Fresh and populated generated migrations passed. The populated
  schema retained the scalar response, delivery, lease and attempt.
- Two independent processes verified competing scalar and grouped
  choices and exact concurrent retries. The survivor recovered after
  process loss before and after the database commit and transport,
  retaining the delivery key and byte-identical MIME on retry.
- The authenticated connected Flutter Chrome journey passed preview,
  confirmation and shared response readback. Core and iCalendar suites
  passed on VM and Chrome with 540 and 659 cases per platform.
  Calendar module unit suites passed with 820 VM and 31 Chrome cases.
- Full repository validation is still pending for this PR. Hosted checks
  remain paused.

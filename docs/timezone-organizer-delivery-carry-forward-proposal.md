# Timezone upgrade organizer delivery carry-forward

The maintainer approved this design in PR #346. It supplies one delivery disposition under
[ADR 0209](adr/0209-transactional-timezone-data-upgrade.md). It covers
previously queued organizer invitation and information deliveries that are
still eligible, have never been attempted, and can keep their exact
published packet and verified route.

## Required evidence

- Require completed organizer delivery inventory and the captured
  unresolved row with the queued state, no lease or receipt, zero
  attempts and an empty attempt ledger. An expired deadline, ambiguous
  attempt, conflicting state or missing evidence blocks carry-forward.
- Require the recorded equivalent wire proof and valid old and candidate
  publication checkpoint pair for the same delivery. Recapture the
  delivery, its current meeting and the publication under the closed
  gate. Recheck the latest publication identity, current canonical
  state and source authorization using the scheduling worker's existing
  method-specific rules. Preserve distinctions between local drafts,
  retained publications and source projections.
- Require current organizer and exact recipient route authorization from
  the host. Invoke the worker authorization rules without creating a
  claim, transport attempt or substitute actor. Keep the host decision
  coordinated with activation, including the route and policy state.
  A host that cannot coordinate these facts cannot approve this action.

## Staging and activation

The owner records one typed carry-forward disposition for each eligible
delivery. Bind it to the exact pending upgrade, scope and delivery
identity, publication and route digests, capture and evidence digests,
and the host's coordinated authority reference. The reference stays
opaque. Store no address, payload, receipt body or credential. Exact
retries return the recorded result. Conflicting disposition or authority
facts require fresh preparation. Use the existing bounded cleanup order
to remove these records before their delivery work rows.

The final transaction recaptures and rechecks every staged row while
holding the activation and scope locks. Recheck expiration using the
database clock and authorize against the current coordinated host facts.
A valid carry-forward charges zero rows and bytes to the activation
rewrite budget because the delivery retains its identity, generation,
retry state, wire bytes and idempotency key. The closed gate prevents
worker claims until the separate reopen. The candidate worker rechecks
normal eligibility and authority before taking any new lease.

Transport reconciliation for attempted or uncertain work and replacement
of changed packets remain required follow-up actions. They keep blocking
activation until their own approved dispositions are implemented.

## Acceptance

Exercise positive invitation and information cases, stale canonical
source, changed route, expired work, a prior claim, an attempt ledger
entry with a zero attempt counter, missing proof, conflicting retry,
policy revocation, and cleanup. Use only a synthetic transport. Verify
that the queue and attempt history stay byte-for-byte unchanged through
activation and that the candidate worker performs the normal fenced
claim only after reopen.

## Trusted maintenance calls

Use `CalendarModule.stageTimezoneOrganizerCarryForward` with the reviewed
proof digest in an owner transaction admitted for the exact old build and
generation. The trusted host supplies a digest of its current coordinated
authority and retains the corresponding audit evidence. The call checks
the current publication, source and route through the scheduling worker's
method-specific context and coordinated authorization without claiming
delivery. The SQL staging command is owner-only.

Use `CalendarModule.checkTimezoneOrganizerCarryForward` in the same
transaction as the future final activation writer, after it locks the
complete scope set. The call obtains a fresh coordinated host check and
recaptures the exact staged disposition. The writer must require this
check for the whole unresolved organizer inventory. The
[organizer activation preflight](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_organizer_activation_preflight_v1.sql)
requires completed checkpoints for every captured scope and one exact
current authorization per unresolved delivery. It accounts for verified
carry-forward without writing queue rows. Attempted or unresolved
submissions still block this preflight. Abort and post-commit cleanup
discard staged dispositions before delivery work.

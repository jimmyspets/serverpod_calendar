# Timezone activation for queued organizer REFRESH resends

This proposal extends [ADR 0209](adr/0209-transactional-timezone-data-upgrade.md)
to a never-attempted organizer resend of an ordinary single event,
a recurring master or one retained recurring occurrence. It starts
with the existing REFRESH request and its exact published REQUEST.

- Capture complete per-scope resend inventories under the closed
  gate. Bind each pending resend to the verified requester and
  origin, exact route and delivery key, publication and meeting
  generation, native event and calendar revisions, expiry and
  original occurrence where present. The resend must still belong to
  the current publication. Reject attempts, lease history, inconsistent
  source or incomplete capture.
- Use paired checks under the actual artifacts. Reuse the worker's
  published checkpoint validation and packet selection, including its
  detached occurrence membership check. Keep an unattempted resend
  eligible only when its byte-exact saved REQUEST and required source
  projections agree. A positive changed result can support withdrawal
  when the coordinated host approves the exact decision and provides a
  positive no-handoff audit. Inconclusive evidence blocks activation.
- Recheck the read-only, actor-free resend authority with the coordinated
  host inside the preparation and final activation transaction. Bind the
  decisions to the exact captured input, artifacts and rehearsal
  generation. Preserve the existing request, route, key, payload, source
  checkpoint and retry/expiry window. An unchanged decision writes no
  delivery rows. A withdrawal marks the resend superseded with a
  private retained audit and participates in the activation write budget.
- The candidate worker rechecks ordinary resend eligibility when it
  claims the existing delivery after reopen. Any replacement must come
  from an explicit supported action. Sent and terminal history remain
  available under their existing retention. Attempted or interrupted
  resends require a separate disposition.

Validate all three source shapes, stale native source and request,
changed route, missing occurrence, malformed packet, incomplete
inventory, active and historical leases, refused or stale authority
and transaction rollback. Rehearse unchanged and superseded resends
on two hosts sharing storage with a synthetic transport.

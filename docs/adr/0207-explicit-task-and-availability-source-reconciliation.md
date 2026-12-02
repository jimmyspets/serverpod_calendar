# ADR 0207: Explicit task and availability source reconciliation

Status: **Initial equivalent-source adoption accepted by explicit maintainer agreement**. Date: 2026-12-02. Overwrite, mixed import and upstream synchronization remain proposed.

## Context

[ADR 0104](0104-task-source-replacements.md) and [ADR 0076](0076-availability-replacement-implementation.md)
already support explicit, revision-bound source replacement for tasks and
availability definitions. They require a recorded baseline, reject a changed
replacement after a local edit, and allow an identical authorized no-op
without changing the baseline. The roadmap calls for separate designs for
adoption, intentional overwrite and broader reconciliation.

All proposals below use the supported standalone VTODO and
VAVAILABILITY/AVAILABLE profiles. An imported file is untrusted. A matching
UID, an identical file, and a high SEQUENCE grant no authority.

## Proposal

### Adopt an equivalent source

The [implementation](../equivalent-source-adoption.md) stores the baseline
without changing task provenance. Ordinary replacement derives the current
master projection for an adopted native task until a changed replacement
actually applies source state. The adoption command uses the existing
active rows and scope transaction.

Select one active native task series or availability definition by its UUID,
actual calendar and expected revisions, and submit one complete standalone
source aggregate. Require exact existing protocol UID equality and no
recorded baseline. Use the same validation, canonicalization, size bounds,
named-zone version and full-source disclosure as existing export and
replacement. Compare the submitted source with the complete authorized
current projection, including presence, component versions and typed
originals. Ignore only the envelope differences already excluded from the
canonical comparison. Fail when the current state cannot round-trip completely
or the profile is unknown. A stored obsolete or corrupt baseline also fails.

On equivalence, adopt the current canonical source and its actual optional
master SEQUENCE as the baseline. Preserve both the exact UID and local
identities. For native tasks initially support a representable master without
detached occurrence state. Where replacement requires a task source
projection, initialize it only from the verified equivalent master. Prove
that initializing it preserves native views, progress presence and defaults,
export, and later native edit semantics. Existing source-shaped tasks may
retain their equivalent source projection. For availability, compare the
complete definition and openings while retaining every native opening UUID.

Adoption advances the member API revision and audit time, and invalidates the
scope generation once. It preserves protocol versions and timestamps,
calendar revisions, task assignments and progress history, prior-progress
checkpoints and private alarm state. No history is reconstructed. Include
separate adoption permission, existing import authority, and full native
and raw-source disclosure on the actual parent and item as applicable.
Reapply existing host organizer or extension approvals where required by
the current source, even on an equivalent file.

### Overwrite explicitly after a local edit

Limit the first overwrite to one existing item with a valid accepted
baseline. Use a distinct authorized preview and write action. The preview
may reveal the current and proposed supported fields only after full
native and raw-source disclosure plus the relevant overwrite and import
permissions. It identifies the actual calendar/member, exact UID, expected
revisions, canonical baseline digest, incoming source digest, and whether
source changes would be applied. A short-lived opaque, authenticated proof
binds those values, the operation, scope, and caller. The write supplies the
same file and the proof, and verifies all binding and authorization again.
Changing the file or a referenced revision requires fresh review.

An accepted changed overwrite may replace locally edited source fields
with the reviewed source. Keep all other replacement guards, including
the nondecreasing accepted source SEQUENCE floor, preservation of exact
incoming stamps and omissions, and rejection of unrepresentable native
state. Require the existing change-specific update, progress, organizer
and extension permissions in addition to the distinct overwrite permission.
Retain assignments and matching native opening and occurrence identities.
Keep the task history protection for changed source. Reject rather than
discard private progress history, retained native cutoffs or future rules,
or dependent state that cannot survive the replacement. An identical
overwrite leaves the prior baseline unchanged. Use adoption solely for
the initial exact baseline establishment described above.

### Shared write and retry rules

Use the existing durable scope transaction. Load actual active objects,
check preliminary authority before comparison, then repeat applicable
authorization against immutable current and proposed context before
commit. Bind host decisions to the declared coordination guarantee. An
external final check retains its documented post-check revocation race.
A revision or baseline advance invalidates old write proofs across hosts.
Return a minimal receipt subject to separate final disclosure. A timeout
after commit can leave a stale retry, so the client must reload authorized
state before making a new attempt. The first design adds no command
ledger, never replays a stale write, and exposes no historical baseline
body or private digest.

### Mixed imports and upstream synchronization

Reserve mixed create/replacement for a separate explicitly selected
manifest. Each exact UID maps to either an explicit create or a selected
existing object with an expected revision. Require independent per-member
permissions, exact file/manifest coverage, bounded aggregate work and one
scope transaction. Reject any unknown, ambiguous, missing, duplicate,
stale or unauthorized target before commit. Absence means no operation
for an unselected item. The manifest cannot implicitly adopt, overwrite,
delete, or match across calendars.

Keep upstream synchronization outside those manual operations. A later
host adapter must establish an authenticated source binding with a trusted
source namespace and an explicit destination scope. Use a separate
checkpoint for the host's source revision/version identity, and a durable
idempotency key scoped to that binding and command. Define source deletion,
conflict review, ordering, credential revocation and retained checkpoint
policy before introducing polling or any automatically applied batch.
Keep external I/O outside the calendar database transaction. An upstream
refresh can present a conflict for explicit review only, pending a separate
decision on safe automatic reconciliation.

## Alternatives

- Inferring adoption from an ordinary replacement retry would turn an
  unchanged request into a write and allow local edits to reset the
  accepted source floor.
- A force flag on the existing replacement call would grant an exception
  to local-edit protection without binding the reviewed changes.
- Matching candidates by UID alone across calendars would confuse source
  labels with native identity and host authorization.

## Consequences and acceptance

The approved first implementation is exact adoption for supported task
masters and availability definitions. Review the overwrite preview and any
new proof storage separately before implementing that operation. Mixed
import and upstream synchronization each require their own approval and
validation.

Verify equivalent native masters and availability definitions, exact UID
and source presence/version matching, baseline absence versus corruption,
matching opening identities, ordinary replacement after adoption, rejected
representability gaps, preservation of task history and alarms, denial and
receipt disclosure, and competing stale writes through independently
started hosts. For overwrite, also verify modified files and stale reviews,
lower SEQUENCE, unchanged retries, source/extension denial and rollback,
and protected native state. For mixed import, verify all-or-nothing
changes under final denial or a late conflict. Keep verification and
disclosure based on actual host authority in every entry path.

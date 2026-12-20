# ADR 0210 — Detached REQUEST updates for adopted invitation bundles

**Proposed** · 2026-12-20

## Context

[ADR 0174](0174-complete-bundled-invitation-updates.md) applies a
complete REQUEST bundle to an adopted event and orders the master and
each exception independently. The current bundle path rejects a
detached REQUEST. [ADR 0151](0151-explicit-single-instance-invitation-application.md)
handles detached updates for ordinary adopted recurring invitations.
A bundle uses different version, source and retry contracts.

In iTIP, the original recurrence start identifies a detached
occurrence even if the organizer changes its scheduled time.
Ordering uses the component identity and its own SEQUENCE and DTSTAMP.
[RFC 5546 sections 2.1.5 and 3.7.1](https://www.rfc-editor.org/rfc/rfc5546.html#section-2.1.5)

## Proposed scope

Accept one detached VEVENT REQUEST for an existing single-instance
component of an active, adopted complete bundle. The accepted bundle
must have no RANGE components or active cancellations. Require the exact
UID, verified organizer, fixed attendee claims, and original DATE,
UTC or named-zone start. Resolve the original under the accepted
recurrence and validate the proposed timing against the current
supported bundle profile. Keep the existing rejections for delegation,
SENT-BY, alarms, new originals, removal and kind changes.

Reconstruct the validated effective bundle by replacing precisely the
target component in the accepted graph. Preserve the master, rule,
inclusions, exclusions, sibling components, versions, supported
source omissions and canonical native inheritance. Retain the actual
detached message as the received source. Its protected review shows the
target and both versions. The assembled graph is a calendar candidate
and carries its own digest.

## Ordering and review

Use the independently optional SEQUENCE and actual DTSTAMP rules in
ADR 0174. Require the detached component to advance against both
the accepted target and any retained pending notice for that target.
An equal version is a duplicate only if the normalized supported
component matches, including source-presence distinctions. Preserve
historical authorized ingress retries before checking new admission.

Allow one pending detached update for a bundle link. A newer notice
for the same target may replace it. A notice for a different original
may enter review after the selected notice is applied or dismissed.
A pending full bundle prevents detached admission. A new complete
bundle takes over pending detached review only if its target compares
without regression against the pending version and content, as well
as against the effective accepted graph. Missing retained evidence
fails unavailable. Honor existing bounded pruning and avoid
reconstructing expired pending versions.

## Apply, persistence and authority

Add a dedicated protected review and explicit Apply operation for this
kind. Require the actual calendar, event, link, invitation, application
and source revisions, the exact typed original, and a clean entire
native series against the effective accepted graph. Keep receipt and
dismissal private. The host reauthorizes review, ingress and preliminary
and final application against the actual packet, verified identities,
current graph, complete proposed graph and current native state under
the declared policy guarantee.

Propose a distinct detached-bundle source and checkpoint kind, using
the existing bounded source rows, private import baseline and latest
application result. On Apply, bind the latest source descriptor and
command to the retained effective baseline digest, target and actual
recipient/link. Persist the replacement and updated effective graph in
the same scope transaction as review, result and invalidation writes.
Protect source expiry, inactive historical retries, immutable creation
identity, private alarms and deletion using the existing retention
rules. No new history table or increased limit is proposed. If these
records cannot validate the distinctions after pruning, return for
storage review before implementation.

Keep the accepted complete source and the derived graph distinct in
native review, later complete intake, cancellation and timezone
preflight. A complete REQUEST must compare against the effective
vector and include every existing component. Whole-CANCEL and source
replies remain guarded while the accepted state depends on a detached
update. Require a subsequent actual complete REQUEST and Apply to
resume those workflows. Until a current complete packet is selected
and the detached update is resolved, reject new bundle replies and
fence pending submissions pinned to the displaced source. Preserve
recorded personal choices and terminal history. Use the existing
coordinated timezone closed-gate behavior whenever a complete
retained-source proof cannot cover the new checkpoint kind.

The existing count, byte and shared work limits apply to the actual
source and the complete effective graph. Application updates feed,
booking and alarm planning through the existing event invalidation
path. It sends no scheduling message and arms no imported alarm.

## Alternatives and acceptance

Keeping only complete packets leaves a known occurrence update unable
to reach an adopted bundle. Combining partial packets for different
targets in one pending vector requires separate admission, retention
and lifecycle rules. A single known target limits that state and lets
the eventual complete bundle use the existing component comparator.

Verify DATE, UTC and named-zone/DST fixtures, exact original identity,
omitted and explicit zero SEQUENCE, equal-version conflicts, stale
full packets and complete absorption. Test pending admission and
pruning, authority denial and revocation, conflict with local edits,
whole-CANCEL and reply guards, unchanged sibling and master versions,
booking/feed/alarm invalidation, and no recreation after deletion.
Exercise generated clients, explicit Flutter review and Apply, and
two independent hosts with loss before and after each commit and
exact retained retries. Include both existing full-bundle and
ordinary detached invitation paths in regression validation.

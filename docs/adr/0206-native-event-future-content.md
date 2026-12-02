# ADR 0206: Native future content for recurring events

Status: **Accepted by explicit maintainer agreement on 2026-12-02. Scoped implementation validated locally.**

See the [implementation and validation](../native-event-future-content.md).

## Context

[ADR 0106](0106-single-event-content-overrides.md) supports selected text on
one original, including text on a future timing anchor. That text still
belongs to that one original. [ADR 0158](0158-native-event-future-cancellation.md)
adds an independent cutoff. [ADR 0205](0205-native-task-future-content.md)
establishes per-field future content for tasks. The event roadmap still
calls for the equivalent native operation without changing the existing
meaning of imported detached VEVENT text.

## Accepted native contract

Add a separate action on a saved recurring event for summary, description
and location from an exact original onward. Require one to three unique
field changes. Accept the same original forms and membership proofs as
the native timing actions, including DATE, UTC, named-zone civil values
and explicitly included PERIOD originals. Compare original starts in the
series profile, including when display timing moves across an anchor.

Resolve each field independently. A single-occurrence value wins for that
original. Otherwise the most recent applicable future rule controls the
field. With no controlling rule the field uses the master. Support set,
explicit clear, follow master and remove rule at this anchor. Follow
master masks an earlier rule and tracks subsequent master edits. Removal
reveals the preceding rule where one exists. Unselected fields keep
their rules. The existing single-occurrence inherit action removes the
single override and returns the field to effective series resolution.

Use the existing field and aggregate text limits. Native future values
carry no inherited LANGUAGE or ALTREP annotations. Clear represents
empty text. Master and detached source annotations stay with their
respective values. Timing, cutoff and individual cancellation continue
to be resolved independently. A future rule can coexist with timing,
single content and lifecycle at the same original. Reject new rules on
cancelled originals. Allow removal of retained rules there. Restoration
uses the current retained rules.

## Storage, authority and disclosure

Add a nullable native-only JSON value to the active event data row,
independent of timing overrides, import baselines and detached protocol
versions. Store a sparse list keyed by exact original with typed per-field
rules. Normalize an empty ruleset to null. Charge each rule anchor one
slot against the existing combined 128-slot override cap, including
when a timing or detached component shares that original. Charge bounded
membership and projection work before returning results. Master edits
that would orphan a retained anchor must reject until the affected rules
are removed. Existing rows keep null with no inferred rules or new
detached identity. Deleting the event removes the rules with active data.

Require actual event update permission and a new independent
`updateEventFutureContent` permission. Supply the actual parent and event,
immutable current/proposed rules, exact target, selected fields and
current/effective proposed values. Check expected revision before
writing and enforce final authorization under the declared policy and
scope transaction. Follow existing API revision behavior and advance the
native master protocol version for an actual rule change. Keep detached
versions and historical scheduling/publication snapshots unchanged.

In both event and calendar occurrence previews, disclose effective
content and controlling originals only for expressly requested and
authorized field groups. Keep timing-only responses free of rule
presence and values. Content predicates use authorized effective fields.
Bind cursors and preserve bounded exhaustion under the existing query
rules. Raw master detail keeps master content. Free/busy uses unchanged
timing, lifecycle and status. Relative reminders resolve the effective
summary for their exact original, while absolute reminders use the
master summary under existing delivery disclosure. Refresh pending
projection without replacing accepted firing IDs or private actions.

## Export, feeds and scheduling

The first slice is native-only. Existing VEVENT RANGE components retain
their anchor-only content interpretation. Ordinary current-state export
and explicit source replacement fail atomically while any future rule
remains. Feed selections containing an unrepresentable event use the
existing whole-response failure policy before any 200 or 304. Adding or
clearing the rules invalidates feed state so a prior validator cannot
hide the change. Restoring representability permits the usual fresh
authorized projection.

Explicit outbound commands that build from current native event content
reject while it is unrepresentable. Retained exact retries, verified
REFRESH and lifecycle operations that use an already published snapshot
may continue under their existing authority, version and retry checks.
Such operations preserve the native rules or reject any mutation that
would orphan them. Inbound review remains separate. Apply paths that
replace current accepted event content reject while it has native rules.
No local rule edit sends or withdraws a message, reinterprets imported
text or claims external-client support.

## Alternatives and acceptance

Reinterpreting existing RANGE text would change stored source behavior.
Materializing future occurrences would also create a finite, versioned
publication profile and can pin inherited timing. Keep wire representation
as a separate decision and disclose the feed consequence before saving
future content in the Flutter example.

Test overlapping anchors per field, move-across-anchor ordering, DATE
and timed DST cases, explicit clear, masking versus removal, single
precedence, cutoff restoration, existing source compatibility, stale
and final-denial rollback, shared cap and bounded query work. Verify
unchanged occupancy, protected response fields and cursors, reminder
recovery and action identity, warm-feed rejection before 304, and
current-draft versus retained scheduling guards. Run generated fresh
and populated upgrade checks, two independent hosts with competing
writes, and a connected Flutter edit/preview journey.

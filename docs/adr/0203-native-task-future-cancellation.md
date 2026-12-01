# ADR 0203: Native recurring task future cancellation and restoration

Status: **Accepted by explicit maintainer agreement on 2026-11-30. Scoped native cutoff implemented.**

The reviewed design is recorded in [PR #239](https://github.com/jimmyspets/serverpod_calendar/pull/239).
See the [implementation and validation](../native-task-future-cancellation.md).

## Context

[ADR 0086](0086-durable-task-recurrence-implementation.md) keeps task
progress and history by exact original. [ADR 0102](0102-task-future-timing.md)
applies absolute timing changes from an anchor and preserves progress.
[ADR 0158](0158-native-event-future-cancellation.md) provides a precedent
for a native cutoff independent of timing changes. Tasks have separate
progress, export and reminder consumers that need their own contract.

## Action and state

Add explicit cancel-future and restore-future actions for one saved
recurring task, including a supported imported task after authorization.
Add a nullable `cancelledFrom: CalendarEventTiming?` to active task data.
It holds a start-only DATE, UTC or exact named-zone original and costs
one slot of the existing 1,000-original budget alongside retained records.
A generated migration initializes existing rows with an absent cutoff.
Keep content, assignments, occurrence progress and transition history
separate from the cutoff.

A cancellation covers the anchor and all later originals in original
civil order. Validate exact membership after exclusions under the
shared recurrence work budget. A later cancellation keeps the earlier
saved cutoff. Restoration requires the exact saved original and clears
the whole cutoff. It retains individual cancellations, completions,
timing overrides and content. Both act on the task revision, with
preliminary and final dedicated lifecycle authority, actual parent and
task identity, and immutable current and proposed cutoff and retained
occurrences in host context. Use the existing scope transaction.
Repeated unchanged cancellation uses the existing revision-checked save
semantics. The cutoff creates no fabricated occurrence or progress
transition. Preserve scope and API audit behavior and advance the native
master protocol version only for an actual cutoff change. No independent
occurrence version changes solely because the cutoff changed.

Ordinary timing, pattern and content writes preserve the cutoff and
reject edits that orphan or change the profile of its exact anchor.
Reject new progress commands for masked originals and retain authorized
reads of the original progress and transition history. Keep existing
individual cancellation and completion semantics for unmasked originals.

## Preview, alarms and interchange

Extend task preview with `includeCancelled` defaulting to false and a
protected saved cutoff. Require timing and progress disclosure for these
results. The opted-in preview preserves full start and deadline geometry
and shows the effective cutoff mask separately from retained progress.
Moved occurrences still compare by original identity. Apply existing
candidate/result caps and reject incomplete expansion. Add generated
client actions and explicit Flutter cancel/restore controls.

Relative reminder planning, dispatch, retry, snooze and reconnect
checks must honor the same cutoff. Bind it into the durable plan digest
and invalidate affected plan and lease generations atomically. Retain
personal definitions and private actions, and use existing expiry and
accepted-firing deduplication after restoration. Absolute item reminders
retain their existing whole-task meaning. Task state continues to make
no booking or availability claim.

Reject current-state VTODO export and source replacement when the selected
task has an active cutoff. Preserve accepted source baselines and reject
any write that would clear or infer a cutoff from wire data. Restoration
does not rewrite an import baseline or bypass existing conflict checks.
Pure wire parsing retains its timing-only RANGE behavior. Wire mapping
for task suffix cancellation, future content and VTODO iTIP remain
separate roadmap items.

## Acceptance

Test fresh and populated migrations, exact DATE/UTC/zoned originals
and DST, excluded or orphaned anchors, moved exceptions, earlier and
repeated cancellation, stale or denied operations and exact restoration.
Verify independent disclosure, original history and component versions,
export/replacement guards, two-host write races and worker loss.
Exercise stale dispatch, snooze, reconnect, unchanged absolute reminders,
restored deduplication and generated-client and Flutter journeys.
Use synthetic storage and transport. Record hosted results once
repository checks resume.

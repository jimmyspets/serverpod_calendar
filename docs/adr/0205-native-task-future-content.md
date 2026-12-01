# ADR 0205: Native future content for recurring tasks

Status: **Accepted by explicit maintainer agreement on 2026-12-01. Scoped implementation validated locally.**

See the [implementation guide](../native-task-future-content.md).

## Context

[ADR 0102](0102-task-future-timing.md) applies timing from an exact task
original. [ADR 0103](0103-single-task-content-overrides.md) keeps
selected content local to one original, including at a timing anchor.
[ADR 0203](0203-native-task-future-cancellation.md) specifies a separate
native cutoff. The task roadmap also calls for selected content that
applies to future occurrences.

## Accepted native behavior

Add explicit future content editing for summary, description, location
and priority. Key each change by an exact original. A move keeps the
same identity. Resolve each field independently in original recurrence
order. A single-occurrence override takes precedence for that original.
Among future rules for a field, apply the nearest rule at or before
the original. Fields without a controlling rule continue to follow
the master. Timing rules, cutoff, progress, assignments and history
use their existing paths.

Reuse the existing selected-field limits and explicit clear values.
Future rules support set, clear and follow master. A follow-master rule
stops an earlier rule for that field even when the master changes
later. Removing a field rule at its own anchor reveals the previous
rule, if any. Preserve other fields at the same anchor. Keep the
existing single-occurrence inherit action as removal of the single
override so the occurrence resumes normal future-field resolution.
A new future value carries no text annotations. Retained single and
master source annotations stay attached to their own values.

Store one nullable sparse future-content value on the existing private
occurrence row. It is independent of single content and future timing.
Charge each occupied occurrence row to the existing shared ceiling.
A saved cutoff continues to use its separately reserved slot. A master
edit that removes an anchor requires explicit removal of its rules first.
Active members can receive new future rules.
An existing rule under a cutoff can be removed with the same
authority. Restoring a cutoff uses the rules currently stored.

## Authority, previews and reminders

Require a distinct future-content write approval and the actual
task update and selected disclosure groups. Pass actual task and
parent, exact anchor, current and final proposed sparse values and
effective fields to the host. Require an expected task revision and
final authorization in the scope transaction. Increment the native
master version once for a changed future rule. Keep retained detached
source versions, per-original progress and history intact.

Return effective content and its controlling anchor only for requested
authorized groups. Default timing/progress previews and task history
carry no new content fields. The Flutter example offers a dedicated
future content action and confirms the anchor and selected fields.

Relative reminder delivery uses the effective content for the target
original under existing notification disclosure. Refresh the pending
plan according to the existing content-change rules while preserving
accepted firing identity, acknowledgement and snooze. Absolute
reminders use the task master. Changes never create a new alarm.

## Interchange and acceptance

Keep the existing VTODO RANGE timing profile and anchor-only content.
The new rules have no standalone VTODO representation in this slice.
Explicit current-state export and source replacement reject while a
rule remains. Existing source and annotation evidence is preserved.
The generated migration adds a nullable value without deriving future
rules from old timing or content rows.

Test overlapping anchors per field, explicit clear, follow-master,
single precedence and removal. Include moved DATE/UTC/named-zone
originals, cutoffs and restoration, complete-instance progress and
accepted reminder preservation, last-phase authorization denial,
orphan protection and bounded upgrades. Verify fresh and populated
migrations, two independent hosts, competing writes, alarm recovery
and connected Flutter editing and disclosure. Wire representation
and external-client behavior remain separate decisions.

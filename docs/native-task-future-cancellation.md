# Cancel or restore future occurrences of a recurring task

[ADR 0203](adr/0203-native-task-future-cancellation.md) adds explicit
cancel and restore actions for a saved recurring task. The cutoff is an
exact original occurrence and covers that original and every later
original. Moving an occurrence keeps its original place in the series.
Restoration clears the entire saved cutoff and preserves individual
progress, cancellations, timing overrides and history.

The standard preview omits originals covered by the cutoff. The
authorized **Show occurrences cancelled by the cutoff** view preserves
their start and deadline and shows the cutoff separately from retained
progress. Progress changes on masked originals fail while their
authorized history remains readable.

A cutoff change advances the native master version and fences pending
relative reminder work in the same scope transaction. The planner and
delivery checks use the saved original. Absolute reminders retain
whole-task behavior. Current-state VTODO export and source replacement
reject an active cutoff to preserve the VTODO RANGE timing profile.

## Validation

- Fresh and populated generated migrations passed. Existing task
  progress and occurrence records were preserved.
- After rebasing onto ADR 0202, the regenerated fresh and populated
  schemas passed both upgrade probes. Four generated-client integration
  tests passed against the combined schema, including the atomic
  finite-suffix REPLY and historical retry.
- The task database suite passed 12 tests, including moved originals,
  exact restoration, final authorization denial, export protection,
  relative alarm fencing and preserved absolute alarm generation.
- Two authenticated generated clients passed a competing cutoff write
  and restoration with cross-host preview.
- The task-specific alarm probe terminated a real plan holder, then
  verified that the other host fenced both the lost and superseded
  leases and retained suppression through restoration.
- The connected Flutter Chrome journey passed cutoff, masked preview and
  restoration, including preserved completion after restoration. The
  Flutter Web release build passed.
- The isolated existing event cutoff and alarm-recovery suite passed all
  10 cases after the earlier full run on main timed out in that group.
- The complete core and iCalendar suites passed on VM and Chrome (540
  and 659 checks per platform). Calendar module units passed on VM
  (823) and Chrome (31). The core reminder cases exercise DATE, UTC
  and named-zone originals. Hosted checks remain paused.

# Future content for recurring tasks

[ADR 0205](adr/0205-native-task-future-content.md) adds an explicit
action for summary, description, location and priority. The action
uses the original recurrence start, including when its displayed
occurrence has moved. Each field follows its latest applicable future
rule. A single-occurrence value takes precedence at that original.

Use **Set own value**, **Clear value**, or **Follow master** to
control the field from the selected original. Follow master stops
earlier future rules for the field. **Remove rule at this original**
reveals the preceding rule or master value. The Flutter dialog confirms
the anchor. Preview discloses effective values and controlling anchors
only for the requested authorized field groups.

The server checks task update and future-content permissions with
current and proposed values in the scope transaction. A changed rule
advances the native master version. A rule stored alone leaves the
original's progress inherited and supplies no detached version. The
separate single edit, timing or progress action can create ordinary
occurrence state at the same original. Source data, history and existing
approved cutoff behavior are preserved.

Relative reminders use the effective summary of their exact original.
Absolute reminders use the master summary. Scope wake-up refreshes
pending planning while accepted firing IDs and their actions are retained.

Standalone VTODO RANGE remains timing-only. Export and source
replacement reject while a native future-content rule is stored.
Imported source values and annotations keep their existing meaning.

## Validation

- Eight focused database cases passed. They covered DATE, UTC and named
  zone originals across DST, moved occurrences, independent field
  precedence, protected preview, rollback, imported rows, interoperation
  guards, saved cutoffs and accepted reminder projection. A separate
  SDK rerun verified the source-replacement guard.
- Fresh and populated generated migrations passed. The added nullable
  column left existing saved cutoffs and progress unchanged.
- Two authenticated generated clients raced competing future edits and
  read the same winning rule. After terminating a real plan holder, the
  surviving worker reclaimed the dirty plan with its pending firing
  intact. Cutoff and restoration still fenced superseded work.
- The connected Flutter Chrome journey confirmed the anchor, saved a
  future summary, and preserved completed progress on the same original.
  The Windows host and Flutter Web release build passed.
- Fatal-info analysis passed. Core and iCalendar suites passed on VM
  and Chrome with 540 and 659 cases per platform. The calendar module
  passed 823 VM and 31 Chrome cases.
- Full repository validation for this branch remains pending. Hosted
  checks remain paused.

# Native future content for recurring events

[ADR 0206](adr/0206-native-event-future-content.md) adds an explicit native
action for summary, description and location from a selected original
onward. Use the original even if timing moved the occurrence. Each field
uses its nearest applicable rule, except where that original has its own
single value. **Follow master from here** masks older rules and keeps
following later master edits. **Remove rule at this original** restores
the preceding rule for that field. Clear stores empty text.

The server requires actual event update, independent future-content
approval, and read and preview disclosure for the selected fields.
Protected occurrence results show effective content and its controlling
original. Timing-only readers receive neither. Native master details keep
master text. Bookings keep the existing timing and lifecycle projection.

The nullable active-data value shares the 128-slot limit with existing
occurrence changes and uses the existing 65,536-code-point metadata budget.
Rule anchors have no detached protocol versions. An
actual change advances the native master version and invalidates affected
feed state. Ordinary recurrence edits reject orphaning changes. Stored
rules remain under a cutoff, and authorized removal is available there
through the generated API. Clearing the cutoff uses the rules still saved.

Relative reminders use the original's effective summary. Absolute
reminders use master text. An edited rule refreshes the existing plan and
retains eligible accepted firing identities and actions.

## Interchange

Current-state export and source replacement require removal of native
rules. An affected feed uses the existing complete-response rejection
policy, including when a subscriber sends an old validator. Explicit
current-draft publication also rejects unrepresentable rules. Historical
delivery retries and operations based on retained publications continue
under their existing authority, version and retry checks. The edit never
sends an invitation. Existing VEVENT RANGE text remains anchor-local.

## Validation

- The focused database group passed 38 cases across future content,
  cancellation and occurrence queries. The cases cover DATE, UTC and
  named-zone originals, moved originals, per-field rules, removal beneath
  a cutoff, disclosure, final denial, source export and retained reminder
  identity after plan reconciliation. A separate scheduling case proves
  current-draft rejection with exact retry and retained cancellation.
- Fresh and populated generated migrations passed. The added nullable JSON
  column preserves stored event identity, protocol and cutoff state.
- Two independent hosts passed a write race, reflected the winning title
  and protected original, and rejected an old warm-feed validator while
  the event was unrepresentable. Removing the rule restored publication.
- The connected Flutter browser journey saved future content from its
  original and read the result. A separate two-process alarm probe
  terminated the claim holder and recovered its pending firing after an
  event rule edit.
- Core and iCalendar passed 540 and 659 tests per platform on VM and Chrome.
  The calendar module passed 823 VM and 31 Chrome cases.
- Complete exact-feature repository checks remain separate. The earlier full
  baseline attempt passed its server stages and failed in the invitation
  browser journey. Hosted checks remain paused.

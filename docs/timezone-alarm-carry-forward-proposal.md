# Timezone activation for unchanged alarm work

This proposal implements the equivalent-work rule in
[ADR 0209](adr/0209-transactional-timezone-data-upgrade.md). It covers ready
event and task alarm plans and pending firings whose schedules agree on
the two reviewed builds. The maintainer approved the design in PR #369.

## Plan and firing checks

- Recheck complete plan and firing inventories for every captured scope
  under the activation and scope locks. Bind the exact plan, saved timing
  digest, alarm generation, parent and recipient to the paired proof for
  its saved window. Require a ready, clean plan with no held claim and an
  unchanged candidate projection. A zero-firing plan still needs a paired
  proof.
- Recheck each pending firing against its current generation, parent,
  definition, original, repeat ordinal, saved UTC timing and expiry.
  Relative firings need an unchanged old/candidate timing proof. Fixed UTC
  firings and snoozes need the exact fixed proof. Recheck the live snooze
  revision and personal actions, including suppression or reset cutoffs.
  Each pending firing must still be eligible at its saved due time, which
  can be after activation.
- Require fresh coordinated host authority for planning and dispatch using
  the worker's actual alarm and recipient context. Bind that decision to
  the captured plan and firing digests. Require host confirmation that
  no downstream notification handoff occurred for the eligible identity.
  A prior claim, attempt, accepted sibling, or uncertain external outcome
  requires a separate disposition. Missing local handoff history on its
  own supplies no external evidence.
- A verified unchanged plan and its fully covered pending firings spend
  zero writes. Keep their saved rows, identities, due and expiry times,
  personal actions, fences and history. After reopen, the candidate worker
  uses its ordinary eligibility and authority checks before any claim or
  handoff. Activation performs no notification transport.

Changed or dirty plans, changed or expired firings, and any unresolved
transport history block activation until a separate reviewed action is
available. The [changed plan rebuild proposal](timezone-alarm-rebuild-proposal.md)
covers one such action.

## Implementation

`CalendarModule.reviewTimezoneAlarmCarryForward` uses the ordinary alarm
worker's plan and dispatch policy checks without claiming work. It checks
future firings at their saved due time. The owner supplies a coordinated
authority digest and an exact downstream no-handoff audit for each
pending firing. Use the returned inputs in the
[alarm carry-forward preflight](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_alarm_carry_forward_v1.sql)
inside the activation transaction. It rechecks both artifact reports,
firing coverage and audit bindings before reporting zero writes.

## Acceptance

Use disposable storage and synthetic delivery. Cover an empty ready plan,
an unchanged relative event or task firing, a fixed UTC firing and a
current snooze. Exercise changed proof, missing or extra sibling,
suppression and expiry, stale snooze revision, revoked authority and
unknown downstream state. Verify zero writes and continued fencing under
the closed gate. In the complete two-build activation rehearsal, verify
that only the candidate worker can claim the preserved firing after
reopen and that it uses the original identity.

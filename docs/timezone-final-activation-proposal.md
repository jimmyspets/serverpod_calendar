# Final timezone activation design

The maintainer approved these switch and reopen mechanics for
[ADR 0209](adr/0209-transactional-timezone-data-upgrade.md) in PR #337. Each family
still needs its own approved staging action and validation before it
can participate.

1. An owner-only activation command names the pending upgrade UUID,
   expected preparation revision, old generation, and exact old and
   candidate identities. It takes the activation row exclusively in
   maintenance mode, rejects an abort in progress, and locks the
   captured calendar scopes in ascending primary-key order. Recheck
   the complete current scope set, each captured scope revision, all
   required proof inventories, and every staged input. Absent,
   stale or unresolved evidence blocks activation. Empty scopes still
   participate in the final scope-set check.
2. Stage only typed actions. The final transaction rechecks each
   family's action keys, expected revisions, immutable identities and
   bounded write estimates before applying anything. Approved initial
   activation caps are 1,024 updated or inserted rows and 64 MiB of
   logical row or column rewrites. Count the activation row, scope
   revisions and completion receipt in the same row cap. Measure the
   full rewritten value for each typed action and charge it before
   mutation. Keep the approved baseline-specific 256-row and 32 MiB
   limits as additional limits. Cleanup deletes use their own bounded
   command. If accounting differs from the preflight or either cap is
   exhausted, roll back the entire transaction.
3. Apply the staged actions and affected scope revision increments,
   then atomically replace the active identity and advance the
   generation by one. Increment each affected scope once, including
   scopes whose approved proof establishes changed projections without
   a source-row rewrite. Reject counter overflow before applying
   the staged actions. Keep mode in maintenance and clear the pending
   tuple. Record one private completion receipt with the upgrade
   UUID, both artifact identities, old and new generations, and
   total write counts. Exact retries after a lost response return
   that receipt. Conflicting arguments reject. Keep only the most
   recent completion receipt. Refuse a new capture while the
   previous successful upgrade still has preparation rows to clean.
4. A separate bounded owner cleanup removes private rows for the
   completed upgrade in dependency order using its completion receipt.
   It leaves live data and the active identity alone. A separate reopen
   command names the receipt, new generation and candidate identity.
   Before switching to active mode, verify completed delivery and
   claim reconciliation, a successful synthetic rehearsal, and the
   deployed candidate configuration under the closed gate. The
   closed-gate probe checks the exact identity and generation and
   confirms that normal calendar access is denied. The open gate
   admits only processes configured for the recorded generation
   and compiled artifact. Abort of an uncommitted
   upgrade remains the existing path, and a rollback after commitment
   uses a new upgrade UUID and generation.

Acceptance must test a loss immediately before and immediately after
the activation commit, a missed response followed by exact replay,
stale work and scope conflicts, both write limits, and independent
cleanup and reopen failures. Use two actual hosts with distinct
reviewed artifacts and prove that the old build stays fenced after
reopen. Prove successful and refused rollback through a new prepare
and activate cycle.


## Rollout and failure handling

| Observed state | Authorized recovery |
| --- | --- |
| Old identity, matching pending upgrade, admission closed | Resume preparation, retry the same activation request, or use bounded abort. |
| Candidate identity, matching committed receipt, admission closed | Replay the receipt, finish cleanup, or verify the candidate for reopen. |
| Candidate identity, matching committed receipt, admission open | Replay successful reopen for the same receipt and generation. A rollback starts a new upgrade. |
| Different identity, generation or receipt | Reject the request and keep the recorded state. |

The completion receipt binds the preparation revision, artifact pair,
generation transition and counted writes. Cleanup records progress
under the same exclusive activation lock. Reopen binds the successful
candidate identity and generation to its receipt. A late retry after a
new upgrade has changed the gate rejects as stale.

The [activation guards](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_final_activation_guards_v1.sql)
lock the exact gate and all captured scopes, then verify both directions
of the scope set and each revision. They also validate the overall write
totals supplied by the typed activation checks. These checks are
available under the closed gate. The [completion receipt reader](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_final_activation_receipt_v1.sql)
checks the exact request against the currently committed gate and
returns the same receipt before and after reopen. The disposable scope
fixture exercises loss before and after a synthetic commit. The
[owner activation procedure](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_final_activation_v1.sql)
now rechecks the approved source, booking, retained baseline, organizer,
free/busy and alarm actions together. It applies the checked writes,
advances each affected scope once, replaces the artifact identity and
records the completion receipt in the same transaction. An exact replay
returns the receipt. An uncovered delivery family needs a complete
inventory with zero unresolved work. The
[owner reopen procedure](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_final_reopen_v1.sql)
requires completed cleanup, the exact candidate probe, and the trusted
host's reconciliation and rehearsal digests. It binds that evidence to
the completion receipt and opens the same generation. An exact replay
returns the existing receipt. End-to-end candidate delivery remains a
separate validation step.

After applying the ADR 0210 application checkpoint migration, reapply the
current owner activation SQL before another timezone upgrade. It rejects
activation when a detached bundle update is pending or is the applied
checkpoint because the retained-source proof does not cover that kind.
Dismiss or resolve pending detached notices and explicitly apply a
complete REQUEST for any accepted detached checkpoint before proceeding.
[ADR 0210](adr/0210-detached-request-for-adopted-invitation-bundles.md)

The [cleanup command](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_final_activation_cleanup_v1.sql)
uses the committed receipt to authorize each page of at most 64 private
preparation rows. It shares the deletion order with abort, preserves the
receipt and live state, and reports completion when the captured scope
rows are exhausted. Install or reapply the current abort SQL before
installing cleanup. An exact retry after cleanup reports completion.

The [baseline activation preflight](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_final_baseline_preflight_v1.sql)
rechecks staged baseline coverage for each captured scope in the locked
transaction. It reports the total verified stages and the subset that
requires a profile rewrite, measuring each full proposed JSON value.
The [baseline write step](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_final_baseline_write_v1.sql)
applies only the staged profile field to the matched event, task or
availability baseline. It returns each changed scope once and checks
the actual row count and byte total against preflight. The owner activation procedure calls this inside the switch transaction.

The [upgrade identity guard](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_committed_upgrade_identity_v1.sql)
rejects a pending upgrade that reuses the most recent committed receipt's
UUID. A rollback capture requires a fresh UUID and the current
preparation revision under the active candidate identity.

The candidate host can run `CalendarModule.probeTimezoneReopen` through
its trusted owner connection after the switch. The probe reads the same
locked gate row used for ordinary admission, requires maintenance mode
and the exact compiled artifact and configured generation, and reads
the matching committed receipt. Its result binds that rehearsal to the
receipt. The probe leaves admission closed. The owner reopen procedure requires the host to verify completed
reconciliation and a successful synthetic rehearsal before supplying
their audit digests.

## Distinct rehearsal builds

Run `python tool/timezone_rehearsal_builds.py` from the workspace root
with the pinned Dart toolkit and resolved workspace dependencies. It
generates two disposable artifacts with different offsets for
`Test/Activation` and `Test/Activation_Alias`, checks both with the
offline comparator, and compiles each identity probe using an isolated
copy of the calendar core. The manifests, package configurations and
compiled probes stay under ignored `.local/timezone-activation-artifacts`.
The probe verifies the exact artifact hash and profile of each build.
Run `python tool/timezone_rehearsal_hosts.py` after generating the
fixtures, with the isolated Compose test services and synthetic
credentials available. It builds both example hosts with their native
assets, creates a disposable database, and starts the processes on test
ports 18180 and 18280. Use `--reuse-bundles` to rerun against the same
built fixtures. A worktree can point
`CALENDAR_TIMEZONE_REHEARSAL_CREDENTIALS` at its existing synthetic
credentials file.

The two hosts exercise ordinary generated-client writes across synthetic
old, maintenance and candidate gate states. Returning to the old artifact
fences both running hosts until the old build starts with a fresh
generation. The test stops its owned processes and removes its test
database. The original admission-only rehearsal changes the gate with fixture SQL.
Run `python tool/timezone_rehearsal_hosts.py --atomic` to exercise the
owner activation, cleanup and reopen procedures with the two live
builds. This rehearsal creates and deletes synthetic calendars through
the ordinary generated client to exercise captured scopes with no
active calendar data. With `--active-data`, it additionally retains
a generated-client calendar and UTC event, records their booking proofs
from both exact artifacts, and verifies that the admitted host reads
the same event identity, revision and timing after each reopen.
Both variants switch forward and back through two different upgrade
IDs and fence the previous admissions. Pending worker reconciliation
still needs a two-host fixture with queued deliveries.

# ADR 0209: Transactional timezone-data upgrade

Status: **Offline upgrade design and unchanged-artifact baseline gate
approved by explicit maintainer agreement**. Date: 2026-12-02.
Resumable candidate preparation was subsequently approved on 2026-12-03.
The maintainer approved the [final activation and reopen mechanics](../timezone-final-activation-proposal.md)
in PR #337. Family-specific actions remain subject to their own evidence
and review.

## Context

The [pinned resolver](../timezone-data.md) calculates named-zone timing
from an immutable IANA artifact. The IANA rules can change. TZif describes
the data format, while the repository separately selects its data and
calculation horizon. [IANA timezone data](https://data.iana.org/time-zones/tz-link.html)
· [RFC 9636](https://www.rfc-editor.org/rfc/rfc9636.html)

Occurrence and exchange cursors already bind timezone identity. Event,
task and availability import baselines pin a data profile. Free/busy
delivery also pins its source and timezone identity. An artifact change
alone cannot coordinate workers, rebuild projections or validate evidence
retained under the previous artifact.

## Approved scope and implementation boundary

Use an offline, resumable upgrade for one database shared by independently
started hosts. The active identity contains the IANA release, exact
artifact digest and calculation profile. A new database starts under the
identity declared by its pinned deployment. For a populated database,
initialize the first identity through an explicitly reviewed baseline
migration on the existing artifact. An absent identity must never be
inferred from whichever process starts first.

Introduce one private database activation record with the active identity,
monotonic generation, mode and pending upgrade ID. Add private bounded
per-scope preparation records keyed by upgrade and scope. They record
the old and candidate identities, captured scope revision, scan
continuation and completion or blocker counts. Record affected derived
work references separately when needed for bounded activation. Confirm
the physical layout, indexes and retention before generating migrations.

Every participating deployment must first run a build that enforces the
database gate. Require a matching compiled identity and generation for
reads and writes that depend on timezone data, including feed validation
and workers. Use a single lock order that checks the activation record
before scope locks and treats its generation as a fence across
transactions and worker submissions. Do not rely on process-local cache
eviction or deployment timing. Before activating maintenance mode, close
admission, drain in-flight claims and stop old application and worker
processes. Resolve or quarantine uncertain transport attempts before
restarting delivery. Publish no availability, feed content or conditional
304 while the gate is closed.

### Prepare and activate

1. Retain the old and candidate artifacts with verified hashes. A bounded,
   host-authorized maintenance command compares the old and candidate
   exact zone keys and transition functions over the supported horizon.
   Consider observance metadata independently where export uses it.
2. Freeze admission and capture every scope revision. Scan the persisted
   items and their retained source and occurrence references in bounded,
   resumable pages, using the existing limits for each proof. Include
   calendar availability zones and DATE bookings, which can change UTC
   coverage even when they have no named-zone field of their own.
3. Keep explicit local fields, exact timezone keys, native IDs, source
   bytes, and typed original occurrence identities. Recompute affected
   UTC projections from those fields. Preserve explicitly UTC instants.
   Compare supported window and recurrence geometry, including changed
   gaps, folds and COUNT. If a candidate key is missing or unknown, an
   original no longer belongs, or supported proof runs out, record a
   blocker. Do not retarget, clip or silently drop retained occurrences.
4. Compare affected booking and availability coverage and surface changes
   for host review. Review overlapping resource bookings under the
   existing policy of that host. This check grants no exclusive booking
   authority. Require positive review of unresolved cases before switch.
5. After complete preparation and review, apply the staged mutations in
   one bounded activation transaction under the closed gate. Acquire
   scope locks in a stable order, recheck prepared revisions and update
   affected baseline and pending-work state, scope generations and the
   active identity together. An operation that exceeds the approved
   activation write budget leaves the old state intact. Reopen admission
   only for the matching build after verified runtime checks. Interrupted
   preparation resumes or aborts under the closed gate.

No phase exposes a mix of old and candidate projections to clients.
Preparatory commits write private proof and staged mutations only.
Fresh cursors use the new identity. Affected old continuation tokens
fail stale without being relabeled. Rebuild feed representations with
fresh complete source authority and retain byte-based validation.
An old conditional request may return 304 only after computing the
same authorized representation under the active identity.

### Retained evidence and pending delivery

Retain already accepted publications and historical wire versions.
An import baseline can be advanced only when the old profile validates,
the canonical state is unchanged and the relevant source zone proof is
equivalent over its complete supported horizon. Never rewrite pinned
version labels to imply successful revalidation. Changed-zone evidence
requiring unavailable original source, a new fixture or a host decision
blocks the initial upgrade until resolved through an explicitly reviewed
workflow. This batch does not invent historical source proof.

The [owner-only retained source reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_retained_source_inputs_v1.sql)
captures one inventoried event, task or availability definition under
the closed gate and recorded scope and source revisions. It binds the
private input to both artifacts and never adds source text to a
preparation table. The
[offline retained baseline proof](../../packages/serverpod_calendar/serverpod_calendar_server/tool/timezone_retained_import_source_proof.dart)
validates the input with the exact old build and compares the stored
baseline profile and canonical source against the current row. It
compares full-horizon offsets and daylight flags for every referenced
exact zone key under both artifacts. Changed, missing or unknown source
zones return a blocker. Task occurrence and history dependencies and
event future content rules require further evidence. The report binds the
capture and canonical digests and contains no source text, protocol UIDs or
timezone keys. The
[owner-only evidence recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_retained_source_results_v1.sql)
rereads the capture under the gate, checks the report identity, validates
any claimed baseline profile and digest, and records the equivalent result
or blocker. Exact retries are idempotent and abort removes the evidence
within the shared cleanup budget. Per-family status counts distinguish
missing results from blockers and equivalent results after the inventories
are complete. Baseline staging is implemented. Application remains part of final activation.

Relative reminders tied to affected originals are reconciled on the
candidate timing. Preserve personal actions, already accepted firings
and fixed UTC alarm and snooze instants. Fence superseded pending plans
and firings before reopening. An equivalent still-eligible pending
delivery can keep its identity. A changed intended UTC firing or
payload must use a replacement delivery identity and may not bypass
accepted or uncertain history.

The [alarm firing evidence reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_alarm_firing_evidence_v1.sql)
rechecks unresolved firings against completed inventory. It binds the
alarm definition, plan, exact firing and personal action using digests,
and summarizes bounded history for the same original across generations.
It reports relative, absolute or snooze timing proof requirements
independently from transport review. A prior claim or accepted sibling
requires review. An empty local history gives no evidence about external
acceptance.

For fixed UTC firings, the [private timing reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_fixed_alarm_inputs_v1.sql)
captures an absolute trigger or current snooze under the same gate.
The offline `--fixed-alarm` check replays the native absolute repeat
calculation or verifies the exact current snooze revision and due
instant. It binds the result to the captured alarm and delivery
evidence. The [fixed timing recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_fixed_alarm_results_v1.sql)
rechecks the capture and stores the result or blocker. It accepts
exact retries and bounded abort removes the proof before delivery work.
The [relative timing reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_relative_alarm_inputs_v1.sql)
captures the current event or task with the alarm and firing evidence.
For events and tasks, `--relative-alarm` reuses the worker's plan
digest and checks that the original, repeat ordinal and UTC due time
match the stored firing under the exact old build. The candidate mode
uses the exact candidate build and distinguishes unchanged and changed
due instants. Recurring events use the worker's bounded projection.
The proof requires the exact original and repeat ordinal to appear in
that window. A missing projection blocks the result.
The [relative timing recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_relative_alarm_results_v1.sql)
rechecks both artifact reports against the same capture. It records
unchanged, changed, or blocked timing and supports exact retries and
bounded abort. Task recurrence uses the worker's bounded projection
and honors retained future cancellation cutoffs. Timed task proofs
require an explicit start under the current planner. The task proof
recaptures the bounded stored occurrence rows and checks them with the
same validator as the worker, including membership, timing edits and
effective progress. Completed or cancelled occurrences block delivery
proof. Current recipient authority and delivery decisions remain open.

The [alarm plan evidence reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_alarm_plan_evidence_v1.sql)
requires completed plan and firing inventories. It binds the plan,
current alarm and parent revision, and bounded pending firing set.
It counts captured firings and those with a recorded proof separately.
An invalid parent, outstanding claim, missing firing capture, or dirty
plan is reported separately from a plan that needs candidate proof.
The [private plan input reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_alarm_plan_inputs_v1.sql)
captures a ready plan, its saved window, and its validated source inputs.
Run `--alarm-plan` on the old build and `--alarm-plan-candidate` on
the candidate build. Each rechecks the saved plan digest, then runs the
native event or task alarm projection for the saved window. It reports
a bounded count and digest of exact automatic firing identities and
UTC due times before suppression or coalescing.
The [plan projection recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_alarm_plan_results_v1.sql)
checks both reports against the same capture. It records unchanged,
changed, or blocked projection, supports exact retries, and removes
the evidence during bounded abort. Current firing proofs, snoozes,
personal actions, host authorization and delivery decisions still
need reconciliation. The [unchanged alarm work proposal](../timezone-alarm-carry-forward-proposal.md)
defines the first carry-forward action for plans and firings that pass
those checks. The maintainer approved it in PR #369. The
[owner preflight](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_alarm_carry_forward_v1.sql)
rechecks complete inventories, unchanged timing and the exact host audit
binding. It accounts for verified carry-forward without queue writes.
The maintainer approved the [changed relative plan rebuild](../timezone-alarm-rebuild-proposal.md)
in PR #371. The preflight accounts for alarm generation, plan and pending
firing writes, and the owner write step applies the checked changes.
Pending fixed work and unresolved transport require separate actions.

An immutable scheduling or free/busy command with a changed or
unprovable source projection cannot submit or retry under the old
identity. Withdraw it with an auditable reason and require a new explicit
publication or share action. Preserve previously accepted receipts and
wire payloads subject to existing retention and deletion policies.
Previously accepted external delivery and downloaded files cannot be
recalled by changing the active timezone data.

The [owner-only delivery inventory reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_delivery_inventory_v1.sql)
reads at most 64 scheduling, free/busy or alarm rows from one captured
scope and delivery family. It records no mutations. The page carries
bounded state and lease facts without routing data, lease tokens, wire
payloads or provider receipts. Expired claims, uncertain submissions,
and otherwise pending work with prior attempts require reconciliation.
Terminal states and current alarms stay in place. These pages support
review of the pending work. The
[delivery checkpoint](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_delivery_checkpoint_v1.sql)
advances one expected revision per scope and family. It charges every
scanned delivery to the shared upgrade bound, even when a terminal row
requires no further work. It stores only unresolved row identities,
classification and digests. The same page size and previous revision
replay the last committed result. Bounded abort removes the work before
its checkpoint. A finished scan can still contain unresolved work.
Disposition evidence and staged reconciliation remain open.

The [free/busy delivery evidence reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_freebusy_delivery_evidence_v1.sql)
rechecks a captured unresolved delivery against the completed checkpoint.
It validates the saved command payload digest and binds bounded attempt
observations to that command. It identifies deliveries requiring
transport review separately from deliveries with no recorded attempt.
A free/busy `unavailable` row without a terminal timestamp remains work.
Publish and share need snapshot proof. Request and refusal need source
and route proof. The result carries those requirements and digests.
Candidate projection, current host authority and a recorded disposition
are still required before activation.

The [snapshot input reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_freebusy_snapshot_inputs_v1.sql)
pairs the saved publish or share command and its delivery evidence
with the captured booking and availability inputs. The offline
`--freebusy-snapshot` command matches the saved occupied periods against
the old artifact before comparing the candidate for the exact saved
window. It clips the complete partition before omitting free intervals
and applies the native interval limit. A mismatch or incomplete source
blocks the proof. The
[owner-only recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_freebusy_snapshot_results_v1.sql)
rechecks all bound inputs and records only digests, counts or blocker
codes. Exact retries are idempotent and abort removes the proof.
Current source and route authorization, unresolved transport and the
final delivery disposition remain separate.

The [source-reference input reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_freebusy_source_refs_v1.sql)
uses the same closed gate to compare the saved publish or share
command's complete set of source references with the paired calendar
inventories. It checks each reference's identity, revision and scope.
The offline `--freebusy-source-refs` check validates the captured
source values with the old artifact and recomputes their fingerprints
using the current delivery worker's digest functions. The result binds
the command and calendar inputs and reports counts or a blocker. The
[owner-only source recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_freebusy_source_ref_results_v1.sql)
recaptures the same inputs and validates the report before recording
its outcome. It accepts exact retries and abort removes the evidence
before deleting the delivery checkpoint. The maintainer approved the
[free/busy carry-forward design](../timezone-freebusy-delivery-carry-forward-proposal.md)
in PR #349. The [carry-forward evidence reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_freebusy_carry_forward_inputs_v1.sql)
rechecks equivalent saved-window and matching source-reference proof
bindings for queued, never-attempted publish and share deliveries. It
binds the current command, route, expiration and retained source facts
without exposing packet or route details. Trusted maintenance reuses
the worker's complete source and route authorization in the same
host-coordinated transaction. The current worker requires the saved
command's timezone identity to match its compiled identity. Carry-forward
across distinct artifacts uses the
[command binding design](../timezone-freebusy-command-binding-proposal.md)
approved by the maintainer in PR #351. The [staging and recheck procedures](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_freebusy_command_binding_stage_v1.sql)
require exact builds and complete pending sibling evidence, retain one
stage per command, and measure its proposed rewrite. The
[activation-wide preflight](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_freebusy_command_activation_preflight_v1.sql)
requires completed inventory in every captured scope, rejects unresolved
or unstaged work, and returns each required command rewrite and affected
scope once. The final activation writer must apply the checked bindings
in its atomic switch.
The approved [request and refusal disposition](../timezone-freebusy-data-free-carry-forward-proposal.md)
also participates after exact UTC packet and coordinated route authority
checks on both builds. It contributes no live rewrite to the preflight.
[Verified transport acceptance](../timezone-freebusy-accepted-transport-proposal.md)
can be staged against an exact interrupted free/busy attempt and
rechecked against the current coordinated audit. Its
[activation preflight](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_freebusy_acceptance_preflight_v1.sql)
locks the captured scopes, accounts for each accepted delivery, and
adds one terminal command write only when no pending sibling remains.
The owner activation procedure applies these actions with the other
checked free/busy dispositions.
[Verified non-acceptance](../timezone-freebusy-nonacceptance-proposal.md)
binds the whole interrupted ledger. Retry preflight requires exact
packet and source evidence and the current coordinated audit. Data-free
work counts any needed lease reset, while snapshot work also counts
the approved command validation identity rewrite. The maintainer approved
[composition of sibling outcomes](../timezone-freebusy-sibling-composition-proposal.md)
in PR #366. The [verified changed snapshot withdrawal proposal](../timezone-freebusy-snapshot-withdrawal-proposal.md)
defines a separate disposition for changed publish or share snapshots.
The maintainer approved it in PR #373. The free/busy preflight can
compose verified withdrawal and acceptance for the same command. The
owner write step preserves the old packet and records one private
withdrawal audit per withdrawn delivery.
Combined preflight accounts for acceptance, lease resets and
at most one write per command. The owner-only free/busy write step uses
the checked plan and verifies the row and byte totals. It remains to be
called by the final activation procedure.

The [organizer delivery evidence reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_organizer_delivery_evidence_v1.sql)
rechecks captured organizer invitation and information deliveries
against the completed checkpoint. It binds the current publication,
saved projection and route identity to one digest, and summarizes
bounded attempt history with a separate digest. A missing, superseded
or corrupt publication blocks source proof. Any recorded attempt
requires transport review. Candidate projection, host authorization
and delivery disposition remain open.

The [organizer wire reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_organizer_wire_inputs_v1.sql)
captures the immutable packet privately with the bound delivery
evidence. The offline `--organizer-wire` check verifies its digest,
method and UID under the exact old build. It validates the packet with
the scheduling parser, then checks each exact wire timezone key for
full-horizon offset and daylight equivalence across the two reviewed
artifacts. A changed, missing or unknown zone blocks the result. The
report contains only binding digests, identifiers and a count or blocker.
The [organizer wire recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_organizer_wire_results_v1.sql)
rechecks the same publication, packet and attempt evidence under the
closed gate. It saves the binding digest and bounded result, accepts
exact retries, and removes evidence during abort before delivery work.
The [organizer checkpoint reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_organizer_checkpoint_inputs_v1.sql)
captures the retained publication and meeting identifiers under the
same gate. The offline `--organizer-checkpoint` check uses the exact old
build's invitation and information publication checkpoint readers. It
also verifies the saved event, calendar, method, UID and participant
binding against the captured publication and meeting. An invalid
checkpoint blocks this result even if the wire passed its own proof.
Run `--organizer-checkpoint-candidate` on the same captured page with
the exact candidate build. Each report identifies which artifact it
validated and binds the captured input digest. Different capture
digests cannot establish a paired result. The candidate runs the
same checkpoint validation against its own timezone data. Current
canonical state, current authority and delivery disposition remain open.
The [paired checkpoint recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_organizer_checkpoint_results_v1.sql)
rechecks the same captured publication and attempt history under the
closed gate. It accepts a pair only when both reports use the same
input and identify the correct artifact sides. It records both
outcomes and requires matching publication kinds for a valid pair.
Exact retries replay the result. Bounded abort removes paired
evidence before deleting delivery work.
The maintainer approved the [organizer carry-forward design](../timezone-organizer-delivery-carry-forward-proposal.md)
in PR #346. The [carry-forward evidence reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_organizer_carry_forward_inputs_v1.sql)
rechecks the exact positive wire and checkpoint proof bindings and
requires a current source and unclaimed, unattempted delivery with time
remaining. The [staged disposition](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_organizer_carry_forward_stage_v1.sql)
binds the captured proof to an opaque host authority digest and rechecks
both before activation. Trusted maintenance calls reuse the scheduling
worker's method-specific source and route authorization in the same
host-coordinated transaction. The
[organizer preflight](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_organizer_activation_preflight_v1.sql)
requires complete inventory and fresh coordinated authority for every
unresolved organizer invitation or information delivery. It accounts for
approved carry-forward without queue writes and blocks attempted work.
The owner activation procedure calls this preflight under the final
activation locks. The [interrupted organizer delivery proposal](../timezone-organizer-interrupted-delivery-proposal.md)
was approved in PR #377. The transport stage verifies acceptance or
complete non-acceptance and binds the current ledger. The owner
activation procedure checks each publication roster and applies the
approved delivery, audit and aggregate writes together. It preserves
the existing attempt observations. A changed packet and unresolved
transport still require a separately verified disposition.

## Database activation model under review

| Private record | Proposed fields and keys |
| --- | --- |
| Activation | Fixed primary key `1`. Active IANA release, exact artifact digest, calculation profile, and monotonic generation. Mode, pending upgrade UUID, optional candidate identity, and database update time. Reject missing, duplicate or inconsistent state. Only the reviewed initialization migration inserts the row. |
| Scope preparation | Unique `(upgradeId, scopeKey)`. Captured base scope revision, typed scan phase, opaque private continuation, planned mutation and byte counts, blocker count, and completion state. The upgrade UUID identifies the pair of exact artifacts in the activation record. |
| Staged mutation | Unique `(upgradeId, scopeKey, family, sourceKey)`, indexed by upgrade then scope for ordered traversal and cleanup. An allowlisted action, expected row revision or fingerprint, and typed bounded evidence for that action. No serialized SQL, client IDs as authority, or copies of received wire bodies. |

Roll out the gate on the unchanged pinned artifact before any transition.
The host's maintenance command obtains the activation row exclusively,
while normal timezone-dependent transactions hold a shared lock before
acquiring the existing scope locks. Feed reads must check the same
identity before content or 304. Workers check it before claiming and
again before submission, and maintenance drains in-flight transport before
changing generation. Missing state fails closed after the baseline gate
is enabled. Keep the offline command outside the generated client.

Review hard activation caps, the physical singleton constraint and
initialization, and the complete read/write and worker entry-point
inventory before schema generation. The first database batch should
prove that old, matching and maintenance-mode hosts fail or proceed
as expected on the unchanged artifact before any migration can
promote a candidate.

### Baseline gate rollout

The [owner migration](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_activation_baseline_2026e.sql)
creates the singleton and seeds the current artifact. PostgreSQL enforces
the fixed identity and consistent mode, pending identity and generation
fields. The pinned Serverpod tool cannot generate the table-level checks.
The [server-only model](../../packages/serverpod_calendar/serverpod_calendar_server/lib/src/models/calendar_timezone_activation_record.spy.yaml)
declares the table with `managedMigration: false`. Use the separate
schema-owner migration after the ordinary migrations while all relevant
hosts are stopped and verified to use 2026e, profile 2. Run it once per
database with PostgreSQL error stopping enabled. Its transaction rejects a
repeat without changing the existing row. Host applications do not seed
the table or repair a missing row. Installing the baseline alone leaves
admission disabled. To exercise the baseline with the example, configure
`CALENDAR_EXAMPLE_TIMEZONE_ACTIVATION_GENERATION=1` on each test host.
Reusable hosts supply the generation to `CalendarModule.install`.
Use an explicit deployment value from the reviewed baseline. The process
does not learn its generation from the database.

The migration pins row `1` to the unchanged artifact and starts it in
active mode at generation `1`. Run
`python tool/timezone_activation_smoke.py` against the disposable Compose
test service to verify the compiled artifact digest, the singleton and
identity constraints, and preservation of an existing calendar scope.
The probe also verifies that a shared lock in one PostgreSQL session
blocks an exclusive lock in another until the reader releases it.
Scope preparation and staged mutations follow in a later batch.

Use the common scope transaction, including for DATE-only and metadata calls
that share it. Acquire a shared activation row lock before the first scope
insert or lock. Require a matching compiled identity and admitted generation
in active mode. Reject missing, malformed, mismatched and maintenance states
before scope creation, expiry cleanup or cursor work. Invalidate admission on
mismatch and require explicit readmission after a generation change.
The module hashes the decoded bundled bytes once and checks the exact
release, digest and calculation profile against the locked row. The same
check covers direct alarm plan and firing claims, alarm pruning and the
free/busy worker's final check before transport.

| Existing entry point | Coverage needed in the baseline |
| --- | --- |
| [Calendar scope transaction](../../packages/serverpod_calendar/serverpod_calendar_server/lib/src/calendar_module.dart) | Native event/task and availability reads, writes and occurrence pages, import/replace/export, busy/search, and scheduling preparation/application. Pure parsing may run before a transaction. Publishing results or saving parsed state requires the gate. |
| [Host invitation ingress and recipient service](../../packages/serverpod_calendar/serverpod_calendar_server/lib/src/calendar_invitations.dart) | Cover host entry points as well as native RPCs, including retained receipts and exact retries. |
| [Optional feed HTTP adapter](../../packages/serverpod_calendar_feed/serverpod_calendar_feed_server/lib/src/feed_http.dart) | Credential lookup may locate the scope. Rendering and final GET/HEAD status selection require gated publication authority. With a valid credential and a closed gate, return the existing unavailable response without an ETag or 304. |
| [Alarm plan claims](../../packages/serverpod_calendar/serverpod_calendar_server/lib/src/alarm_work_store.dart) and [firing claims](../../packages/serverpod_calendar/serverpod_calendar_server/lib/src/calendar_alarm_worker.dart) | Gate direct database claim transactions through each lease change. Recheck before handoff and cover calendar callbacks for notification dispatch and recipient projection. Cover direct pruning so it cannot change rows during offline preparation. |
| [Organizer scheduling](../../packages/serverpod_calendar/serverpod_calendar_server/lib/src/calendar_scheduling_worker.dart), [attendee responses](../../packages/serverpod_calendar/serverpod_calendar_server/lib/src/calendar_invitation_response_worker.dart) and [free/busy exchange delivery](../../packages/serverpod_calendar/serverpod_calendar_server/lib/src/calendar_free_busy_exchange_worker.dart) | Include organizer and attendee REFRESH/COUNTER, ADD and suffix delivery workers. Candidate scans may discover IDs before taking a scope lock. Claims and final authorization use the active generation. A different-generation lease cannot authorize submission or a terminal write. |

Review both module maintenance and the [example's notification and feed
maintenance entry point](../../example/calendar_example/calendar_example_server/lib/src/future_calls/calendar_alarm_maintenance_future_call.dart)
before enabling the gate. The final database check and an external handoff
still have a race. Close host admission and stop every relevant worker.
Drain already-started submissions or resolve their uncertainty before
changing generation. The gate cannot fence an older binary that does not
read it. Stop those deployments before the baseline migration and prove
they cannot reenter service before reopening.

Test the baseline with the unchanged artifact on a fresh and a populated
database. Start two independent gate-capable hosts. Verify matching reads,
writes and claims. Verify that a mismatched build and maintenance mode reject
native work, known-ETag feed requests and worker submissions. Pause a gated
transaction while it holds the shared lock and demonstrate that maintenance
waits before taking the exclusive gate. Verify that a stale process and lease
are rejected after the generation changes. Reopen on the unchanged artifact
and confirm that explicitly readmitted processes resume service.

Scoped local validation covered missing table and row, artifact mismatch,
maintenance, stale generation and refusal to start alarm maintenance.
The example's `dart run tool/host_smoke.dart --feeds-only --timezone-activation`
ran two independent hosts at the seeded generation on fresh synthetic
storage. It verified that both hosts denied calendar list and conditional
GET/HEAD while closed, and that reopening with the same artifact restored
304. Durable worker lease reconciliation during a generation change and
the full repository run remain pending.

### Candidate preparation review proposal

Start with an offline command that captures scope revisions and records
where each candidate scan should resume. Store private preparation state
only. This batch would neither rewrite calendar data nor switch artifacts.
The host authorizes the command and confirms that admission is closed and
workers are stopped. Verify the retained artifacts against their reviewed
hashes and the active database identity before binding an upgrade UUID and
candidate identity to the activation row. Use immutable, separate resolvers
for the old and candidate artifacts when calculation is added.

The [owner-only scope capture migration](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_scope_preparation_v1.sql)
installs the private inventory and a paged capture function after the
activation baseline. Call it in maintenance mode with the expected current
generation, upgrade UUID and the artifact identities verified with the
[offline comparator](../timezone-data.md#artifact-comparison). It returns
the number of saved scopes and whether the inventory matches the current
scope IDs and revisions. It leaves the active artifact, generation and
calendar rows intact. Its completion flag covers scope capture only.
The [owner-only calendar scan migration](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_calendar_zone_scan_v1.sql)
uses the `availabilityZoneImpact` report from the offline comparator.
After scope capture, pass the report for the scope's exact availability
zones. Each commit pins the report digest and advances the calendar
cursor together with private reason codes. Missing data or proof is
recorded as a blocker. An offset or daylight change is a finding for
later recalculation. Finishing the calendar scan leaves the gate closed.
The [owner-only event inventory migration](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_event_inventory_v1.sql)
captures event proof requirements after the calendar scan. It pages through
active calendars and their events by stable IDs, charges every active event
to the shared scan budget, and stores event revisions and proof codes.
It distinguishes DATE and zoned geometry, recurrence and overrides, retained
import sources, and invalid or missing state. A standalone UTC event without
those dependencies needs no timing proof. The event checkpoint and work
references commit together. Event proof execution, the remaining families,
and candidate activation remain open.

The [owner-only task and availability inventory](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_task_rule_inventory_v1.sql)
uses separate resumable checkpoints after the event inventory. Task work
identifies DATE and zoned timing, recurrence or retained history, and
source baselines. Availability work identifies rule and opening geometry,
overrides and retained sources. Missing and malformed data become explicit
proof requirements. Each active source consumes the shared scan budget.
The inventory stores IDs, revisions and proof codes. Availability geometry,
recurrence and retained-source reconciliation remain open.

The [offline availability geometry comparison](../timezone-data.md)
projects validity envelopes and non-recurring opening spans under both
artifacts. It preserves independent envelope bounds and calendar-first
durations, and records missing coverage or invalid bounds as blockers.
The [owner-only availability reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_availability_inputs_v1.sql)
supplies one revision-bound definition per page. The offline command
with `--availability` verifies the geometry digest and both artifact
identities. It compares all openings in bounded batches and reports
their retained identities. Recurrence or opening overrides block this
proof. The
[owner-only availability recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_availability_results_v1.sql)
rereads the page under the gate, checks the ordered opening identities
and complete geometry report, and stores the result or blocker. Exact
retries do not write again. Bounded abort discards the proof evidence
before removing its source work references.

The availability reader also provides an opt-in horizon page with rule,
RDATE, EXDATE and PERIOD inputs. The offline `--availability-horizon`
command binds the result to the captured rule revision, input digest and
artifact pair. It compares the validity envelope and raw UTC or zoned
opening spans across the supported horizon. One budget covers all openings
and both artifacts, and an incomplete opening blocks the rule. The
[owner-only horizon recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_availability_horizon_v1.sql)
rereads the input under the gate, verifies the envelope and span summary,
and stores the result or blocker. Updates to the proof input invalidate
the old report, exact retries are idempotent and bounded abort removes
horizon evidence before its source work. The reader also pins retained
single and future timing changes and individual cancellation anchors to
their opening UIDs. It exposes timing and cancellation fields and withholds
dependent content. The comparator verifies membership under both artifacts
and uses the stored replacement precedence. Cancelled originals retain
their spans in the proof. The separate opening coverage summary suppresses
cancelled originals, clips surviving spans to the projected envelope and
merges overlapping or adjacent openings using the runtime composer. The
recorder binds the interval count and digest for each artifact to the same
input. The same reader can bind a complete calendar availability input to the
captured scope, active calendar revision and all live rule revisions. It
includes fallback, priority and closed-time kind. Missing inventory or
rule data blocks the whole calendar. The offline `--calendar-availability`
command compares the composed partition using the runtime rule priority,
equal-priority union, closed-time precedence and fallback. Both artifacts
share the proof budget. The
[owner-only calendar availability recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_calendar_availability_v1.sql)
rereads the input under the gate, stores the bounded partition summary or
blocker, and supports exact retries and abort cleanup.

The [owner-only booking reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_calendar_booking_inputs_v1.sql)
captures live event revisions, effective timing and native booking flags
for one calendar and binds DATE events to its availability zone. The
`--calendar-bookings` preflight reuses the event geometry proofs and
runtime booking partition. Transparent and cancelled events and point
occurrences contribute no occupied interval. Suppression uses verified
individual cancellation identities and the stored cutoff. The report
identifies events with changed occupancy even where overlaps preserve
the same calendar partition. The
[owner-only booking recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_calendar_booking_results_v1.sql)
rereads the input under the gate, validates the summary and changed IDs,
and supports exact retries and abort cleanup.

The [combined reader and recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_combined_coverage_v1.sql)
pair both complete inputs under the same captured revision, gate and
artifacts. The `--calendar-coverage` command projects both source sets
under one work cap and overlays the non-free rule background and event
bookings with the runtime partitioner. A blocker in either family
suppresses the entire partition. Evidence binds both input digests and
retains changed booking IDs even when the background masks their effect.
The booking input also supports an offline `--calendar-booking-overlaps`
comparison. It compares intersections between distinct events within
one calendar and reports introduced, removed and reshaped overlaps even
when aggregate coverage stays the same. Exhausting the overlap work or
change budget blocks the report. The
[owner-only overlap recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_booking_overlap_evidence_v1.sql)
rechecks the exact booking inputs and stores the result and report
digest under the closed gate. The maintainer approved the
[booking review design](../timezone-booking-review-proposal.md) in
PR #343. The [owner-only host review recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_booking_host_review_v1.sql)
binds the decision to both report digests and an opaque host audit
reference. The [booking activation preflight](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_booking_review_preflight_v1.sql)
checks captured calendars and requires matching affirmative decisions and
coordinated policy and grouping facts from the trusted owner for changed
calendars. The maintainer approved the [shared resource review](../timezone-booking-group-review-proposal.md)
in PR #379. The owner activation procedure rechecks the exact
cross-calendar overlap proof, host membership and group decision, then
accounts for all affected scopes. Host maintenance integration remains
open.

The [paired-artifact recurring membership comparison](../timezone-data.md)
checks explicit original wall identities against one zoned rule and its
additions and exclusions under both artifacts. It shares the runtime
generator and one bounded work budget. Missing originals and exhausted
proof work remain blockers. The
[owner-only recurring event reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_event_originals_v1.sql)
reads revision-bound original timing identities from singles, future
overrides, cancellation cutoffs, and future content rules. The offline
command with `--event-originals` verifies the digest and artifact pair,
then compares the original identities, including explicit PERIOD starts.
The [owner-only recurrence recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_event_original_results_v1.sql)
rereads the page under the gate, verifies the complete ordered original
set and outcome, and accepts exact retries without another write.
Bounded abort removes its results. The
[owner-only recurring task reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_task_originals_v1.sql)
captures revision-bound zoned task originals from occurrence rows, history,
and the cancellation cutoff. The offline command with `--task-originals`
checks retained keys and compares distinct originals. It charges raw
history rows before deduplication and reports an explicit blocker on
overflow. The
[owner-only task history recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_task_original_results_v1.sql)
rereads the page under the gate, verifies the retained keys and complete
ordered membership result, and accepts exact retries without another
write. Bounded abort removes the result before its source work.
The recurring task comparison uses the task reader's `full_horizon`
mode and the offline command's `--task-horizon` option. It checks retained
history and compares start and due milestones including single and future
timing replacements. DATE and UTC each use one invariant expansion. Zoned
tasks compare both artifacts using nominal duration or the elapsed length
derived from explicit DUE. It binds both artifacts and never creates
an occupied-time span. The
[owner-only task horizon recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_recurring_task_horizon_v1.sql)
rereads the task revision and input under the gate, checks that both
artifacts give identical results for DATE or UTC tasks and that zoned
changes reconcile with the summary counts. It supports exact retries and
bounded abort.

The [offline recurring event span comparison](../timezone-data.md)
projects selected zoned occurrences that inherit the master span. It
preserves the elapsed length derived from an explicit end under each
artifact, and applies nominal duration using each original wall time.
The recurring event reader can include geometry inputs bound to a separate
digest. The offline command with `--event-spans` compares retained spans
for selected originals, giving single replacements priority over the
latest applicable future timing, then PERIOD and master timing. Future
replacements use the runtime's civil shift and span projection. This
retains geometry for cancelled originals without contributing busy time.
The [owner-only span recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_recurring_event_spans_v1.sql)
rereads the revision-bound timing and ordered originals, validates both
projections and the reported outcome, and accepts exact retries.
Bounded abort removes its results. The
[offline event horizon comparison](../timezone-data.md) proves complete
expansion and retained span geometry under both artifacts when the
whole series fits the work limit. It reports changed occurrences and
blocks on incomplete coverage, lost retained originals or exhaustion.
Call the recurring event reader with `include_geometry` and
`full_horizon` enabled, then run the offline command with
`--event-horizon`. The reader includes UTC, zoned and DATE recurring
events in the same ordered horizon pages. UTC geometry uses an invariant
expansion. DATE expansion stays civil and projects each span into the
actual parent calendar availability zone. The report binds both
artifact identities.
The [owner-only horizon recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_recurring_event_horizon_v1.sql)
rechecks the captured row and artifact pair before accepting complete
proof summaries or blockers. It validates count and digest consistency,
accepts exact retries, and removes proof rows during bounded abort.
Horizon proofs for other source families remain open.

The [owner-only task timing reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_task_inputs_v1.sql)
supplies bounded pages after a scope's task inventory completes. Each
page carries the closed gate identity, exact artifact pair, task IDs and
revisions, and a digest of each stored timing. It excludes tasks with
recurrence or history and reads no task summary, progress, or assignees.
Retained source reconciliation is a separate proof. Run the existing
offline geometry command with `--tasks` to compare each timing under the
exact artifact pair. Use the
[owner-only task timing recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_task_results_v1.sql)
to reread the same page under the gate and store the result. It rejects
stale or conflicting results and accepts exact retries. Bounded abort
removes this proof evidence before its source work references.

The [owner-only event geometry reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_event_date_inputs_v1.sql)
supplies one page of stored non-recurring timing for the requested DATE
or zoned profile. DATE uses the actual parent calendar availability zone.
Zoned timing uses the exact zone on the event. The reader rechecks event
and scope revisions at the closed gate. The
[`timezone_event_geometry_preflight.dart` command](../../packages/serverpod_calendar/serverpod_calendar_server/tool/timezone_event_geometry_preflight.dart)
accepts that JSON page and the current and candidate TZF files with their
manifests. It verifies artifact identities and returns both UTC geometries
keyed to the event ID and revision. The output leaves out stored event text.
The [owner-only result recorder](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_event_date_results_v1.sql)
re-reads the exact page under the gate, including each event revision and
its input digest, before storing a report from the offline command.
It accepts a complete page atomically, treats exact retries as no-ops,
and rejects stale input and conflicting evidence. Abort removes these
private results within the same page budget as the inventory. The report
does not authorize activation. Recurring and retained-source proof
execution remain open.

The [owner-only abort migration](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_preparation_abort_v1.sql)
discards proof results, source work, calendar findings and scope
checkpoints in pages of at most 64 total rows. Its first committed page fences
capture and scanning. The terminal page clears the candidate identity and
advances the preparation revision while leaving the active identity,
activation generation and closed gate intact. An exact retry can read
the terminal result without clearing a newer preparation. The next
capture requires the new preparation revision and a new upgrade UUID.
Later scan families must extend this cleanup before they can write
additional private findings or mutations.

The disposable PostgreSQL probe terminated sessions before and after the
first abort commit. It verified that cleanup resumed, older capture retries
failed, and calendar rows and the active artifact were preserved.
The [local PostgreSQL probe](../../tool/timezone_scope_capture_smoke.py)
verified session termination before and after a checkpoint commit,
competing capture commands, scope revision changes, a lower-key scope
insertion and the 256-scope limit on disposable migrated storage.

| Private record | Proposed layout for review |
| --- | --- |
| Scope preparation | Upgrade UUID and stable positive ID of the [scope row](../../packages/serverpod_calendar/serverpod_calendar_server/lib/src/models/calendar_scope_record.spy.yaml), unique as a pair. Retain the captured scope revision, enumerated phase, nullable typed keyset cursor and monotonic checkpoint revision. Keep scanned, blocked and staged counts and bytes. A unique index beginning with upgrade UUID and scope ID serves both capture and continuation. |
| Source findings | Upgrade UUID, scope ID, allowlisted source family and immutable source ID. Store a bounded reason code and source revision or proof digest. Include no source text, wire payload or feed credential. Use one stable row per reason and source to make retries safe. Staged mutation rows remain separate and require review of their action formats before use. |

1. In maintenance mode, take the activation row exclusively before any scope
   lock. Capture scopes in ascending primary-key order with a keyset page.
   Record unchanged revisions and resume after the last committed scope ID.
   A repeated command continues only with the same upgrade, generation and
   artifact pair. Reject a different identity without modifying the
   checkpoint. An empty scope set is a valid inventory.
2. Scan one bounded page of one scope and source family at a time. Lock the
   activation row before the scope. Check the captured scope revision before
   reading the page. A stored cursor identifies position within its own
   phase and can never skip to another phase. Use family-specific
   primary-key order and advance the checkpoint only after the write commits.
3. Perform expensive artifact comparison and calendar proofs outside the
   write transaction. Commit their findings and continuation together after
   locking and rechecking the activation tuple, scope revision, expected
   checkpoint and consulted source versions or digests. A competing or
   restarted command can reuse only a committed page. No version conflict or
   exhausted work budget may imply a complete scope.
4. Prove the captured and actual scope sets match before handing off to
   activation, including scopes with no affected sources. Keep blockers
   distinct from successful exhaustion. An explicit abort removes only
   private rows for the pending upgrade UUID in bounded batches. Preserve
   the active artifact and generation. Reopening the old build remains a
   separate, verified operation after resolving in-flight work.

Candidate scan phases start with the calendar availability zone, then cover
events and overrides, tasks and retained progress, availability rules and
openings, retained sources and publication links, and pending worker state.
A DATE event can change busy coverage because of its calendar's zone.
Explicit UTC instants stay fixed. Preserve retained source and occurrence
identities and flag missing exact zones, lost originals, unprovable retained
evidence or incomplete coverage. Report coverage changes for host review
without altering booking authority.

For the first bounded deployment, review an initial limit of 64 source
rows per page, 256 scopes and 65,536 scanned rows per upgrade. Charge
retained and derived source rows to the same scan total before filtering.
Also bound recurrence and source proof work independently using the
existing profile limits. A limit hit stops the preparation as blocked.
It does not authorize applying a partial scan. Retain the checkpoint only
while its upgrade is pending. A verified owner abort clears it in bounded
pages. Review activation write and evidence-retention budgets separately.
Approve the physical indexing, per-family cursor fields and initial
limits before generating migrations.

Acceptance should kill a maintenance process before and after the
checkpoint commit. Restart it and prove that only committed pages count.
Compete two commands at the same checkpoint and verify one advances it.
Change a captured scope revision and add a lower-key scope through an
independent administrative fixture while closed. Verify the final inventory
detects both changes. Also verify wrong artifacts, budget exhaustion,
blocked findings, and abort preserve the original active identity and
calendar rows.

### Retained baseline staging

The maintainer approved the first baseline staging action in PR #321.
It covers the event, task and
availability import profiles that already yield an equivalent retained
source result. A missing result or blocker prevents scope readiness.

- Stage one action per equivalent source using the existing evidence key
  `(upgrade_id, scope_id, family, source_id)`. The private action row
  references that evidence and stores the captured scope revision, source
  revision, input and baseline digests, the exact old and derived new
  profile strings, and the measured baseline JSON byte count. Both artifact
  identities are tied to the pending upgrade UUID and rechecked with the
  admitted activation generation. Neither profile is accepted from a
  caller. Derive the new profile with the family's existing profile builder,
  changing only the IANA release under this same-calculation-profile rollout.
  A same-release artifact change uses the same profile string and still
  requires valid evidence for both exact digests.
- The owner stages bounded pages of at most 64 sources using the established
  activation-before-scope lock order. Before storing an action, recapture
  the source and verify the accepted evidence against the current source
  revision, input digest, baseline profile and canonical value digest.
  Verify candidate acceptance of the same retained canonical value with
  the candidate build before staging. Bind its result to both artifacts
  and to the recaptured source. An exact replay returns the prior result.
  Conflicting or stale evidence rejects the page. Bounded abort deletes
  stages before the retained evidence they reference.
- Enforce the approved per-upgrade baseline action cap of 256 rows and 32 MiB total
  stored baseline JSON measured before application. Charge the complete
  JSON column size, because updating even one field rewrites that value.
  A same-profile action uses a verification slot and spends zero rewrite
  bytes after recapture confirms the profile already equals the target.
  Exceeding either cap blocks the upgrade. The final activation also
  needs an approved overall row and write budget across all action families.
- In the final activation transaction, recheck every stage with admission
  closed and scope locks in ascending order. Verify complete one-to-one
  coverage against the retained evidence inventory before any write.
  Only update `importBaseline.profile` on the matched data row. Preserve
  canonical source bytes, source metadata, native content, source revision,
  protocol versions and timestamps. The transaction advances the affected
  scope generations and active timezone identity together. Deliveries
  and other pending work need their own verified dispositions before this
  write can run. Any failure rolls back the baseline writes and the
  activation update together.
- Verify old-build and candidate-build parsing of the canonical source,
  stale source and scope rejection, same-profile verification, byte and row
  limits, retry after process loss, abort ordering and no partial writes
  when final activation fails. After a successful switch, verify that the
  same imported state remains usable through a candidate host and that an
  old-generation host stays fenced.

The [owner staging procedure](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_baseline_staging_v1.sql)
implements the page, equivalence and budget checks. The
[candidate proof mode](../../packages/serverpod_calendar/serverpod_calendar_server/tool/timezone_retained_import_source_proof.dart)
validates an in-memory copy with the candidate profile under the exact
compiled candidate build. Both operations preserve the live baseline.

The [baseline stage status procedure](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_baseline_stage_status_v1.sql)
rechecks each staged source, recorded equivalence, derived target profile,
and measured bytes under the closed gate. It accounts for every retained
source required by the captured scope inventories. Missing or blocked
proofs prevent completion. A complete baseline scope satisfies only the
baseline staging prerequisite for the final activation transaction. The
[owner baseline write step](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_final_baseline_write_v1.sql)
uses the preflight totals and preserves all fields outside the baseline
profile. The
[owner activation procedure](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_final_activation_v1.sql)
calls these writes under the final gate locks and in the same transaction
as the scope and artifact updates and the completion receipt. It requires
an exact replay and blocks unresolved work in families without an action.
The [source proof preflight](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_source_proof_activation_preflight_v1.sql)
recaptures event, task and availability inputs and checks that every
required current result is present. The [separate reopen procedure](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_final_reopen_v1.sql)
requires cleanup, the exact candidate probe, and the trusted host's
reconciliation and rehearsal evidence. The
[coordinated two-host rehearsal](../timezone-coordinated-host-rehearsal-proposal.md)
exercises nonempty organizer and attendee scheduling queues. It checks
the activation receipt on the candidate build, resumes eligible
deliveries with their original payload and key, and verifies a fresh
reverse upgrade against the same submission history.

## Alternatives and rollback

Changing the pinned artifact in a rolling deployment can expose mixed
projections without a database fence. A process-local check cannot stop
an older worker or a conditional request on another host. Rewriting
canonical user timing to freeze old UTC projections would change the
meaning of named-zone data.

Before activation, discard staged preparation and resume the old build
only after checking its state and resolving any fenced pending work.
After activation, rollback is another offline upgrade with a fresh
comparison and generation. Do not restore an old snapshot over newer
writes or replay transport work from an old lease.

## Acceptance conditions

Approve concrete model and deployment mechanics before implementation.
Use two pinned synthetic artifacts that differ in a named zone and an
alias while preserving the application horizon. Verify shared gate
enforcement with old and candidate hosts, interrupted preparation,
source and revision races, missing/unknown keys and budget exhaustion,
changed COUNT or orphaned original, legacy profile incompatibility,
DATE and explicit UTC behavior, booking conflict reporting, affected
feed revalidation and cursor fencing. Verify real process loss at
preparation and activation boundaries and around synthetic transport
acceptance. Prove successful and refused rollback paths. Run populated
and fresh migrations, worker, feed and connected client checks before
claiming a deployment-ready upgrade.

# Timezone calculation limits and database updates

Current profile: [ADR 0041](adr/0041-whole-second-1970-2100-profile.md). Keep `timezone` 0.11.2; this project does not use `time_machine2` at runtime or to generate data.

[RFC 9636](https://www.rfc-editor.org/rfc/rfc9636.html) is a tracked reference in the [standards inventory](standards.md) and [TZif coverage matrix](rfc/rfc-9636.md). It specifies the binary TZif format, not the IANA database's rules or release version. Our build uses pinned IANA tzcode/tzdata, reads generated TZif 64-bit transition tables and converts them to the `timezone` package's own TZF runtime format. The build reader does not independently evaluate footer rule strings or implement every TZif version/leap-second feature; no general RFC 9636 reader-conformance claim follows. The 2100 application boundary is our selected profile, not a TZif format limit.

## Supported meaning and horizon

Ordinary calendar dates are **1970-01-01 inclusive to 2100-01-01 exclusive**. Precision is whole seconds. The final ordinary date is 2099-12-31. The explicit 2100-01-01 midnight boundary exists only for exclusive event/query ends. Named-zone conversion can place these valid local boundaries into UTC in 1969 or 2100; generated calculation data therefore covers **1969-12-30T00:00:00Z to 2100-01-03T00:00:00Z exclusive**. This padding does not extend ordinary storage acceptance.

Generated transitions after 2037 use the selected IANA rules, including future recurring rules, calculated by IANA's own compiler. They are not guessed from past offsets. A government can change future rules; current output is conditional on the pinned data version. Some historical records deliberately use unknown `-00` offsets. Such periods and the unknown-only Factory entry fail explicitly. Failures must never become free time, skipped content or a partial successful feed.

Exact case-sensitive names and aliases are retained. Do not guess Windows names, abbreviations or spelling/case. Explicit gaps use the pre-gap offset, folds use their first instant, and generated recurrence gaps are omitted without consuming COUNT. Nominal calendar days remain different from 24 elapsed hours. The resolver's immutable tables do not alter the host's global timezone registry.

## Reproducible generation

The runtime artifact is generated source at `packages/serverpod_calendar_core/lib/src/bounded_timezone_data.dart`. Never hand-edit its payload. `toolchain.json` records the package/IANA/profile versions, archive SHA-256 values, padded coverage and serialized TZF SHA-256.

Prerequisites: pinned Dart SDK; Linux or WSL with Python 3.9+ (`zoneinfo`), a C99 compiler and GNU make. The generator builds **the pinned IANA zic compiler**, not the distribution's possibly older timezone compiler. Archives/intermediate files/build products stay under ignored `.local/timezone-build`. Compiler sources and compiled zone files use release-specific subdirectories so an update cannot retain removed aliases from an older release.

From repository root in PowerShell:

```powershell
wsl --exec sh -c 'cd /mnt/k/sources/serverpod_calendar && python3 tool/build_timezone_source.py'
& K:/sources/flutter/bin/cache/dart-sdk/bin/dart.exe run packages/serverpod_calendar_core/tool/encode_timezone_data.dart
Get-FileHash .local/timezone-build/bounded.tzf -Algorithm SHA256
```

Adapt the repository/SDK mount paths to your checkout. On Linux, run `python3 tool/build_timezone_source.py`, then the pinned `dart run` encoder from repository root.

The Python step verifies tzcode/tzdata archives before extracting only top-level regular files, builds zic, compiles the padded horizon and verifies explicit TZif boundary transitions. It also generates the test reference using Python's separate TZif reader. The Dart step constructs `timezone` locations, serializes them, checks round-trip zone count and emits embedded data/version metadata. It intentionally does not apply the dependency's first-transition sentinel filtering. The decoder/serializer are internal package APIs: changing the package pin requires checking format compatibility and the whole generation/validation workflow.

The reference fixture covers January and July of all 130 supported years across 597 usable names (155,220 samples), including explicitly unknown periods. Additional tests check exact transitions and non-hour changes. Two data generations with the same pins must produce identical runtime/reference artifacts and the recorded checksum. These checks do not prove legislation cannot change.

## Updating to another IANA release

1. Preserve the previous intermediate tables/version for comparison. Obtain the desired IANA **tzcode and tzdata** archives from the official releases site. Verify the chosen release and archive integrity against independently obtained release information; never replace a failed checksum with a newly downloaded checksum merely to make generation succeed.
2. Update `VERSION` and both archive SHA-256 pins in `tool/build_timezone_source.py`. Keep the generated horizon unchanged unless a separately approved profile change requires it. Update the IANA/archive/profile metadata in `toolchain.json` consistently. Do not edit upstream dependency files or generated payloads.
3. Run both generation commands. Record the generated TZF checksum in `toolchain.json`. Regenerate twice and check byte-for-byte stability, including formatting of the reference fixture. Review added/removed aliases, unknown-offset changes and offset/transition changes, especially after 2037. A new expected digest alone is not an explanation of a change.
4. Run focused date/zone/profile tests, then the complete core VM/Chrome suites and workspace format/analysis checks. Exercise 1970/2099, the exclusive endpoint, UTC spillover, DST gaps/folds, negative/half-hour changes and affected zones. When stored module features exist, run their integration and multi-instance checks too.
5. Update release notes, the ADR/profile/version documentation and compatibility evidence. Commit the generator/pins, runtime data and reference fixture together. Deployment must make one intended data version consistent across hosts/workers; mixed-version calculation results must not silently overwrite one another.
6. Before publishing or dispatching affected future work, compare old/new projections. Preserve authoritative named-zone local fields, exact zone identity and original recurrence IDs; recompute UTC projections from those fields. Recheck booking conflicts and rebuild affected availability/feed output/ETags. Invalidate and recreate superseded pending alarms/outbound work transactionally with generation/revision checks. Do not blindly move an explicitly UTC event to preserve a local clock reading.
7. Persist the version used for derived data, coordinate recalculation across hosts, and define rollback of projections/pending work if deployment is reverted. Already delivered notifications or exported calendar data cannot simply be recalled. Durable upgrade/recalculation and these module workflows remain required future implementation, not functionality supplied by the core package.

Source archives are available from [IANA releases](https://data.iana.org/time-zones/releases/). [RFC 9636](https://www.rfc-editor.org/rfc/rfc9636.html#section-3.3) describes future-rule information in TZif. This repository retains its Apache 2.0 LICENSE; IANA source/data provenance is recorded in the pins and generated header.

## Artifact comparison

[ADR 0209](adr/0209-transactional-timezone-data-upgrade.md)
defines the application-layer gate and staged recalculation needed to
activate a new artifact. It keeps generated-data maintenance and durable
database activation separate.

Retain the generated `bounded.tzf` and independently reviewed
`toolchain.json` for each release before generating its candidate. From
the repository root, compare those artifacts with the pinned SDK.

```powershell
dart run packages/serverpod_calendar_core/tool/compare_timezone_artifacts.dart OLD.tzf OLD_TOOLCHAIN.json CANDIDATE.tzf CANDIDATE_TOOLCHAIN.json
```

The command verifies both checksums and the supported calculation
profile. The JSON report lists added and removed exact keys, changed
UTC offset functions and changed publication daylight flags. Each
artifact's unknown coverage appears separately. A difference report is
valid output. A checksum, profile, format, or bounds failure exits
nonzero without a partial report. This comparison checks artifacts only.
Persisted data, source-proof revalidation and activation require the
later database batch.

For availability-zone preflight, pass a fifth argument with a JSON array
of exact zone keys. The tool reports each distinct key in
`availabilityZoneImpact`. Missing or unknown coverage in either artifact
blocks a proof for that key. Changed offsets flag DATE booking and
availability windows for recalculation. Changed daylight flags identify
publication differences. The report classifies zone keys. Comparing
individual bookings and storing findings remain candidate-scan work.

A sixth argument can supply up to 64 DATE booking spans for an offline
geometry check. Each JSON object contains `zone`, `start` and
`endExclusive`. Use exact zone keys and dates in `YYYYMMDD` form. The
tool returns current and candidate UTC windows in input order. It retains
empty geometry for a wholly skipped date and marks missing or unprovable
coverage as blocked. It uses the same midnight gap and fold rules as the
native DATE projection. The report supplies proof for the event scan.
It does not establish booking authority or persist changes.

A seventh argument can supply non-recurring zoned event timing as a JSON
array. Use `zone` and local `start` in `YYYYMMDDTHHMMSS` form, with
either `endExclusive` in the same form or a `duration` object with
integer weeks, days, hours, minutes or seconds. Omit both for a point.
The comparator reports the two UTC geometries, including calendar-first
duration behavior and blocked coverage. DATE and zoned inputs share a
64-item budget. Use empty arrays for preceding lists when they are unused.

An eighth argument can supply non-recurring task timing as a JSON array
and shares the 64-item budget with event proofs. Omit `zone` for DATE
milestones in `YYYYMMDD` form, or supply an exact zone key and local
milestones in `YYYYMMDDTHHMMSS` form. Supply `start`, `due`, or both.
A positive `duration` may replace `due` when `start` is present. DATE
results remain civil dates. Zoned results give UTC milestones for each
artifact and block on missing coverage or invalid bounds. Task milestones
carry no occupied-time meaning. The offline inputs do not read retained
task rows or prove relative alarms or recurring task timing.

A ninth argument can supply availability geometry as a JSON array, under
the same 64-item budget. Use one item for each validity envelope or
non-recurring opening. Set `kind` to `envelope` or `opening`. Represent
`start` and `endExclusive` as objects containing a `local` value in
`YYYYMMDDTHHMMSS` form and an optional exact `zone` key. Omitting the
zone means UTC. An envelope may have either bound or both bounds omitted.
An opening requires a start and positive length, with the same profile
for explicit start and end. A positive `duration` may replace the end
when a start is present. The report compares each UTC projection and
blocks when coverage or valid geometry is unavailable. These inputs
describe geometry outside the availability query. They do not prove
recurrence, overrides, rule precedence, or authorized free time.

For a stored rule, pass `true` as the fifth argument to the owner-only
availability input reader and pass its page to the timing preflight CLI
with `--availability-horizon`. The typed `compareAvailabilityHorizon`
entry point compares the envelope separately from raw UTC and zoned
opening spans, including RRULE, RDATE, EXDATE and PERIOD geometry.
Each digest binds opening UIDs to original civil identities and projected
spans. All openings and both artifacts share a 200,000-unit work cap and
each artifact has a 10,000-span aggregate bound. Missing coverage or
exhausted work yields a blocker without partial span counts or digests.
Retained single and future timing changes and individual cancellations
require their original identities to survive under both artifacts.
The report includes retained spans for cancelled originals. Unsupported
override state blocks the rule. The separate
`serverpod_calendar_record_timezone_availability_horizon` function records
the horizon report after rebinding it to the current page under the gate.
The separate `openingCoverage` summary compares the union of surviving
openings after clipping to the projected validity envelope. Its count and
digest describe one rule. Use fresh horizon input pages with the
coverage preflight and recorder because the input digest includes the
proof kind.

For calendar-wide availability, pass the active calendar UUID as the
sixth argument, with a null rule cursor and the fifth argument set to
`true`. Pass the bound page to `--calendar-availability`. The command
compares the complete background partition using all captured definitions
and the stored fallback. At most 64 rules and 64 configured openings
share 200,000 units of recurrence work across both artifacts. Each
artifact has a 5,000 projected opening limit. Missing or unprovable rule
inputs block the entire partition. The
`serverpod_calendar_record_timezone_calendar_availability` function
rechecks the page and stores the result or blocker.

The owner-only `serverpod_calendar_read_timezone_calendar_bookings`
function binds a complete calendar event input to the captured scope,
calendar, event revisions and artifact pair. Pass the page to
`--calendar-bookings`. The booking partition covers DATE, UTC and named
timing, recurrence, overrides and native blocking status. The report
includes changed event IDs even if overlapping bookings mask a change
in the partition. One 200,000-unit expansion budget covers both artifacts
and the entire page. The limits are 256 events and 5,000 occupied intervals
per artifact. The recorder rechecks the input and stores the result or
blocker.

For combined background and booking coverage, pass the paired page from
`serverpod_calendar_read_timezone_combined_coverage` to
`--calendar-coverage`. Both source sets share the 200,000-unit expansion
budget. The proof uses the runtime overlay order, produces no partition
when either source set is blocked, and keeps changed booking identities
for review. The recorder rechecks both input digests under the closed
gate.

Pass the same bound booking page to `--calendar-booking-overlaps` to
compare intersections between distinct events. The offline result
carries both artifact identities, the booking input digest and a
bounded list of changed event pairs with interval count and digest per
artifact. A shared 50,000-comparison cap and 512-change limit apply.
Host resource mapping, recording review decisions, and authorized
free/busy require separate evidence.

The owner-only `serverpod_calendar_read_timezone_retained_source`
function returns one private captured source. Supply the returned JSON
to standard input of `timezone_retained_import_source_proof.dart` and
pass the paired reviewed TZF files and manifests in the same order as
the timing CLI. Use a private local pipe and keep the raw capture out of
logs and version control. The build must exactly match the current TZF.
The tool reuses the old baseline validators, requires canonical equality,
and checks the complete offset and daylight functions for referenced
zones. Tasks with detached state or history block this proof. The tool
returns a digest-bound report without source content. Pass the report to
`serverpod_calendar_record_timezone_retained_source` to recheck the bound
capture and record its result under the closed gate. The evidence stores
only revisions, digests, the validated profile and a bounded outcome.
`serverpod_calendar_timezone_retained_source_status` reports pending,
blocked and equivalent results by family after source inventory
completion. The proof and recorder leave the live baseline in place.

The owner-only `serverpod_calendar_read_timezone_delivery_inventory`
function reads bounded worker-state pages for a captured scope. The
family and cursor must match the captured scope and active preparation.
Returned observations include state, attempt count, lease presence and
proof classification. A past lease expiry never by itself establishes
that a delivery can be retried. The read-only page is preparation input
for the subsequent disposition and reconciliation workflows. After
the event, task and availability inventories complete, use
`serverpod_calendar_capture_timezone_delivery_inventory` to persist a
page. Start at checkpoint revision zero and continue with the returned
revision. For the last committed page, repeating the previous revision
and page size returns the saved result. The returned review count
remains independent of whether the scan is complete.

After the free/busy delivery checkpoint is complete,
`serverpod_calendar_read_timezone_freebusy_delivery_evidence` rechecks an
unresolved delivery and summarizes its bounded attempt history. Its
source and transport requirements are independent. Treat a prior or
uncertain attempt as review work. A snapshot-based command still needs
candidate projection proof, while a request or refusal needs its current
source and route checked. The result contains digests and counts and
performs no delivery or database writes.

For pending publish or share commands, pass the private page from
`serverpod_calendar_read_timezone_freebusy_snapshot_inputs` to
`--freebusy-snapshot`. The command compares the saved occupied periods
with both reviewed artifacts for the command's original UTC window.
An invalid or stale saved projection blocks the comparison. The
`serverpod_calendar_record_timezone_freebusy_snapshot` recorder binds
the result to the captured delivery, command, attempts and both calendar
input digests. Source and route authorization and delivery disposition
still require their own decisions. Keep the private input out of logs
and version control.

For the same publish or share delivery, pass the private page from
`serverpod_calendar_read_timezone_freebusy_source_refs` to
`--freebusy-source-refs`. It checks the complete saved source set
against the captured booking and availability inputs, then uses the
exact old artifact compiled into the tool to validate source values
and reproduce the worker's digests. The page can contain private
event and availability content. The offline result reports digests,
a count or a blocker. Submit the result to
`serverpod_calendar_record_timezone_freebusy_source_refs`. It rechecks
the private capture and stores the binding digest and a bounded result.
Retrying the same report is idempotent. Abort removes the evidence.
Current source and route authorization still need review.

For organizer invitation and information deliveries, use
`serverpod_calendar_read_timezone_organizer_delivery_evidence` after
the organizer scheduling checkpoint is complete. It validates the saved
payload digest, binds the current publication and route, and summarizes
attempt history. The result contains digests, counts and review
requirements. Candidate projection and host authorization are still
required before a delivery decision.

Pass the private page from
`serverpod_calendar_read_timezone_organizer_wire` to
`--organizer-wire` to check the saved scheduling packet using the old
build. The result binds the wire, publication and delivery evidence
and checks its named zones across both artifacts. Keep the captured page
out of logs and version control. Submit the result to
`serverpod_calendar_record_timezone_organizer_wire`. It rechecks the
capture and stores an idempotent wire result that abort can remove.
Use `serverpod_calendar_read_timezone_organizer_checkpoint` and
`--organizer-checkpoint` for the private retained publication and
meeting capture. The check runs the same checkpoint readers as the
worker under the exact old build and verifies the saved binding. Its
output contains digests and the publication kind or a blocker. Keep
the capture out of logs and version control. Run
`--organizer-checkpoint-candidate` with the candidate build and the same
inputs. Verify that both reports carry the same checkpoint input digest
and identify their respective builds. Each mode rejects a different
compiled artifact. Submit both reports to
`serverpod_calendar_record_timezone_organizer_checkpoints`. It
recaptures the exact input and stores the paired result. The current
event and host authorization still need their own checks before any
delivery disposition.

For retained import baselines with accepted old-build equivalence,
run `timezone_retained_import_source_proof.dart --candidate` on the same
private capture under the exact candidate build. The candidate parses the
unchanged canonical value under the derived profile in memory. Submit at
most 64 equivalent candidate reports per scope to
`serverpod_calendar_stage_timezone_baselines`. The owner function rechecks
both proofs against the current source, stages only digests, profiles and
byte counts, and enforces the approved 256-action and 32 MiB rewrite caps
across the upgrade. Exact retries are idempotent and abort removes stages.
Call `serverpod_calendar_timezone_baseline_stage_status` under the same
gate to recheck the stages, count unresolved evidence, and confirm complete
baseline staging for a scope. The owner-only
`serverpod_calendar_preflight_timezone_baseline_activation` locks and
rechecks the complete scope set under the exact pending gate and reports
baseline stage and rewrite totals. Applying these stages requires the
final activation transaction.

Use `serverpod_calendar_read_timezone_alarm_firing_evidence` after
the alarm firing checkpoint is complete. It binds the firing to its
alarm, plan, personal action and bounded same-original history.
The result gives timing and transport review requirements independently.
It omits recipient identities, original keys and lease owners.
For an absolute trigger or current snooze, pass the private page from
`serverpod_calendar_read_timezone_fixed_alarm_inputs` to
`--fixed-alarm`. The output binds the fixed timing result to the firing
evidence. Keep the private page out of logs and version control.
Submit the result to `serverpod_calendar_record_timezone_fixed_alarm`.
It rechecks the captured inputs under the gate and records the result.
Parent and recipient authority still require review.

For a relative firing against an event or task, pass the
private page from `serverpod_calendar_read_timezone_relative_alarm_inputs`
to `--relative-alarm` on the old build and
`--relative-alarm-candidate` on the candidate build. The old result
requires a matching saved plan digest, original and due time. The
candidate compares its computed due time against the same saved firing.
Submit both results to
`serverpod_calendar_record_timezone_relative_alarm`. The recorder
checks the matching capture and artifact sides before recording the
pair. Recurring originals require an exact match within the worker's
bounded projection. The task capture binds stored occurrence edits and
effective progress. A task cutoff excludes masked originals.

After completing both alarm inventories, use
`serverpod_calendar_read_timezone_alarm_plan_evidence` to bind a plan
to its pending firings and recorded results. The counts show which
firings have evidence available for review. For a ready plan, capture the
private page with `serverpod_calendar_read_timezone_alarm_plan_inputs`.
Run `--alarm-plan` on the old build and `--alarm-plan-candidate` on the
candidate build. Submit both reports to
`serverpod_calendar_record_timezone_alarm_plan`. The result compares
automatic timing geometry. Current firing proofs, snoozes and
delivery decisions still need review.

The typed `compareZonedRecurrenceMembership` tool entry point checks up
to 128 requested original wall identities for one exact named-zone series.
It applies the runtime recurrence rule to each artifact with a shared
200,000-unit work cap and at most 10,000 generated results per artifact.
Explicit additions and exclusions share a 256-entry cap. Generated gaps
do not consume COUNT. Explicit additions retain their wall identity,
including in a gap. The comparison reports whether each requested original
is a member and its instant when present. Lost originals, missing coverage,
or exhausted work block the proof. A change to a surviving original's
instant is reported separately. The comparison covers the requested
originals only. Binding them to stored overrides or history and proving
their full geometry require further work.

The same typed entry point accepts `masterGeometry` for selected
occurrences that inherit the master's timing. Its geometry result
compares both start and exclusive end, or just the start for a point.
An explicit end determines an elapsed length under each artifact.
DURATION retains nominal units and uses each occurrence's wall time.
Supply `timingChanges` alongside `masterGeometry` for selected originals
with replacement timing. The comparison applies a single replacement
first, then the active future timing and its civil shift, then a PERIOD
span, and finally the master. Without `timingChanges`, supply only
originals that inherit the master span.

The typed `compareRecurringEventHorizon` entry point compares all
originals and retained spans of one UTC or zoned event over the supported
civil horizon. It compares count and digest per artifact and reports
added, removed, and moved originals or spans. Named-zone comparisons
require both artifacts to cover the entire calculation window. UTC
profiles use one invariant expansion with both artifact identities. Expansion and projection share a
200,000-unit work cap with at most 10,000 occurrences per artifact.
Losing a retained original or reaching a work limit blocks the
comparison. The result describes retained geometry, including for
cancelled originals. Proof of busy contribution remains separate.

The typed `compareDateRecurringHorizon` entry point expands DATE
identities once as civil dates, applies single and future span changes,
and projects each retained span's boundaries under the parent calendar's
availability zone. Wholly skipped civil dates retain their original
identity with empty UTC geometry. The same work and occurrence limits
apply.

The typed `compareTimedTaskHorizon` entry point compares UTC or zoned
recurring task start and due milestones. UTC uses one bounded expansion.
Zoned tasks use both artifacts and the runtime's elapsed explicit DUE or
nominal DURATION semantics. The proof checks retained originals and
reports added or removed identities and changed milestones.

## Imported definition comparison

The first [VEVENT/VTIMEZONE adapter](icalendar-event-adapter.md) under [ADR 0065](adr/0065-first-vevent-wire-adapter.md) compares entire normalized offset functions through NamedZoneResolver.calendarProfileSnapshot over fixed UTC [1969-12-31, 2100-01-02). This is calculation-only edge padding; ordinary event dates stay [1970-01-01, 2100-01-01), with the existing explicit endpoint exception. Validation-only earlier seeds do not widen storage. Unknown rules still fail, and a correct modern/event-date-limited definition may reject because full-history agreement is required. Metadata labels do not determine offsets; imported rules never update the database automatically.

After a pinned-data update, revalidate accepted source definitions and recalculate derived projections before trusting their old version evidence. The update/generation procedure above is unchanged; do not hand-edit the generated payload. Database persistence/import upgrade coordination remains a later layer.


## Availability export observances

[ADR 0074](adr/0074-authenticated-availability-export.md) exposes immutable pinned observance evidence, preserving IANA daylight flags independently of offset increases. Availability export groups explicit onsets into bounded VTIMEZONE definitions and revalidates their full offset function through calculation-only UTC [1969-12-31, 2100-01-02). This adds no generated payload edits, dependency change, wider date support or indefinite future rules. The update procedure above remains required; generated export evidence changes with pinned data and must be retested. Original imported timezone syntax/labels are not archived by native storage.

# Delivery roadmap

Status reconciled **2026-11-13**, including durable alarm planning/actions, live notification delivery, timing-only adoption, optional feeds and pure scheduling-message increments under ADRs 0112–0121; scoped organizer publication/replies under ADRs 0122–0133; native metadata/category search under ADRs 0134–0136; and trusted non-recurring invitation review, addition, updates and cancellation application/reopening under ADRs 0137–0141, pure decoded iMIP under ADR 0142 and synthetic host-owned MIME composition under ADR 0143 (batch validation is recorded separately). ADRs 0144–0145 add bounded raw MIME and trusted native ingress; accepted ADR 0146 adds explicit private non-recurring attendee responses with independent calendar actions and durable synthetic delivery (complete batch checks recorded separately). Accepted ADR 0147 adds bounded calendar-wide occurrence pages with private cursors and mandatory timing/state disclosure (complete batch evidence recorded separately). Accepted ADR 0148 adds the scoped recurring-master recipient workflow; complete validation is recorded separately. The bounded temporal core, calendar/event/task services and scoped availability/interchange have local validation evidence. Read-only event source metadata, participants, references and unarmed alarms under ADRs 0107–0110 and native personal definitions/editors under ADR 0111 extend that scope; the validation record separates completed checks from remaining release gates. The full first release remains incomplete. The [RFC tables](rfc/README.md) are the latest feature-scope source; [requirements](requirements.md) define acceptance targets and [ADRs](adr/README.md) distinguish confirmed choices from reviewable mechanics.

ADRs 0149-0168 further implement trusted instance/range review and explicit source application/composition, native future cancellation, first incoming range cancellation and restoration, and master REQUEST/CANCEL/reopening that preserves the active or explicitly cleared cutoff. Whole lifecycle after restoration is covered by ADR 0166; ADRs 0167-0168 add subsequent single/range REQUEST application. Accepted ADR 0170 adds bounded repeated source cancellation/restoration with continued composition and protected active-cutoff views; actual batch and hosted evidence are recorded separately. ADR 0172 implements the bounded outgoing range cancel/restore/cycle profile; arbitrary anchors, active-cutoff whole lifecycle, RANGE replies and other selected scheduling methods remain incomplete. Serverpod 4.1.0 dependency alignment passed full exact-head hosted validation (PR #168, run 41632502899). Detailed checkboxes and actual validation below take precedence over older increment summaries.

ADRs 0173–0177 implement initial complete-bundle adoption, clean complete-set updates, whole lifecycle, master replies and per-original bundle responses. ADR 0178 supplies the pure effective-notice selector. Accepted ADR 0179 adds fresh-history ordinary recurring responses with shared master/instance state and independent source-only restoration proof; its final grouped validation is tracked below. Incoming bundle instance/range lifecycle, suffix participation and real transport remain separate release work.

Accepted ADR 0180 now implements the bounded per-calendar VFREEBUSY publish/request/reply lane, with private informational intake, explicit share/refuse, source-deletion scrubbing and synthetic durable delivery. ADR 0208 adds explicit single-subject PUBLISH with synthetic delivery. Registered group publication, subject REQUEST and REPLY, real mail and the remaining selected scheduling methods stay open.

This roadmap tracks the implementation represented by the current branch, including stacked draft PRs; an implemented checkbox does not mean the change is merged into main, released, or that every ADR mechanic is accepted. Check existing GitHub work before filing issues, and link each implementation issue to the relevant requirements and roadmap section.

Checked items describe only the stated implemented slice or explicitly selected product boundary. Unchecked items remain delivery/review gates. A broader requirement stays incomplete when only part of it has evidence. [Scaffold validation](scaffold-validation.md) records actual commands/results; [temporal validation](temporal-core.md) retains historical increments whose older precision/range choices are superseded by ADR 0041.

## Current delivery position

The maintainer prioritized a first working version on 2026-12-01.
The [task cutoff](https://github.com/jimmyspets/serverpod_calendar/pull/243)
and [attendee suffix](https://github.com/jimmyspets/serverpod_calendar/pull/244)
batches are integrated. The current baseline includes the coordinated
timezone rehearsal, the published Relic 304 fix and Serverpod 4.2.0.
The selected first-release acceptance criteria remain in
[release evidence](#release-evidence).

The maintainer paused hosted Repository checks on 2026-11-30 while
roadmap implementation continues. Local validation remains active.
Full hosted readiness gates are deferred during the pause.
[Repository CI status](continuous-integration.md)

**Previous baseline on 2026-11-28.** The Flutter 3.50.1/Dart 3.14.0 and
Serverpod 4.1.2 upgrade PR's hosted inspection and runtime jobs passed
with the maintainer-approved feed-test exception. The run records PR head
`a683145`. The eventual merged tree includes later changes. The follow-up
repository check at merge commit `f6c2994` passed inspection and runtime
with the approved feed-test exception. See the [upgrade validation
record](serverpod-4.1-upgrade.md#serverpod-412).
The normal dependency graph now uses published Relic IO 2.1.1 and passes the strict two-host conditional GET and HEAD checks. See the [feed 304 validation](feed-304-compatibility.md#published-release-validation).

The Serverpod 4.2.0 runtime tree passed the complete pinned local checks
at `b71c4c054dce`, including the upstream future-call migration,
two-host recovery, connected Flutter and strict feeds on both HTTP
adapters. The merge at `89b4fad6` differs from the tested tree only in
the roadmap and upgrade documentation. Hosted validation remains
deferred. [4.2.0 upgrade record](serverpod-4.2-upgrade.md)

ADR 0187's approved exceptional-anchor durable implementation is merged through
[PR #205](https://github.com/jimmyspets/serverpod_calendar/pull/205).
Focused checks, two-host process-loss recovery and command races, and the
connected exceptional-anchor Flutter journey passed. The merged baseline
passed both hosted jobs with the feed exception, as recorded in
[its validation record](validation-durable-exceptional-range.md). The earlier
pure projection's hosted free/busy Flutter failure remains open; focused
retries passed twice after the journey's tap visibility was strengthened.
The [hosted check for commit 4d4b735](https://github.com/jimmyspets/serverpod_calendar/actions/runs/43927075625)
failed at the same 4.1.2 feed 304 length assertion after its earlier database
and two-host checks passed; the inspection job passed. This is not a full
runtime success or a successful check for a later commit.

The maintainer-approved [ADR 0188](adr/0188-published-whole-series-lifecycle-with-active-range.md)
finite-suffix pure projection was merged through
[PR #206](https://github.com/jimmyspets/serverpod_calendar/pull/206).
The [pure implementation](published-finite-suffix-projection.md) has twenty-one
focused VM tests covering finite DATE/UTC/zoned series, DST, source exclusions
and RDATE/PERIOD additions, detached results and bounded rejection. The complete
module unit suites passed locally (815 VM and 31 browser-compatible Chrome
tests before the last three focused cases were added); workspace analysis passed.
Review and full exact-head checks remain separate.
The [hosted run for PR #206 at commit 213f112](https://github.com/jimmyspets/serverpod_calendar/actions/runs/44041990550)
passed inspection but failed its runtime job at the same 304 length assertion:
zero reported for a 692-byte representation. It does not establish a passing
full repository check.

The scheduling lane has implemented [ADR 0189](adr/0189-whole-series-lifecycle-with-published-cutoff.md)
through [ADR 0195 organizer ADD](adr/0195-organizer-event-add.md).
[ADR 0196 recurring-master REFRESH](adr/0196-recurring-master-event-refresh.md)
implements both directions for a complete ordinary recurring master.
[Local validation](recurring-master-refresh.md#validation) passed. Its
full hosted check is tracked below.
[ADR 0197 single-occurrence REFRESH](adr/0197-single-occurrence-event-refresh.md)
implements recovery of one retained detached component.
[Local validation](single-occurrence-refresh.md#validation) passed.
[ADR 0198 single-occurrence COUNTER](adr/0198-single-occurrence-event-counter.md)
implements timing proposals and correlated declines for a known detached
occurrence. [Local validation](single-occurrence-counterproposals.md#validation)
passed.
[ADR 0199 detached timing REQUEST projection](adr/0199-detached-counter-timing-projection.md)
implements the [pure projection](detached-counter-timing-projection.md)
required for a later durable acceptance action.
[ADR 0200 durable occurrence COUNTER acceptance](adr/0200-accept-occurrence-counterproposal.md)
implements an [atomic timing change and detached invitation](occurrence-counter-acceptance.md)
for the published roster.
[Accepted ADR 0201](adr/0201-bounded-occurrence-reply-projection.md)
defines the [pure REPLY projection](bounded-occurrence-reply-projection.md)
for a proved finite recurring suffix. ADR 0202 implements verified
organizer intake and ADR 0204 adds authorized attendee sending.
[Finite-suffix attendee guide](finite-suffix-attendee-replies.md)

Tasks have a [confirmed create-only import contract](task-import.md) under ADR 0097 and [implemented source storage](task-source-storage.md) under ADR 0098. Create-only authenticated import follows under ADR 0099; explicitly authorized [current-state task export](task-export.md) follows under ADR 0100, with separate rich-source disclosure. Imported non-recurring tasks retain unknown prior progress, so neutral source values do not enable recurrence conversion. Selected event occurrence content is implemented under ADR 0106. Native metadata editors and exact master-category search now extend events/tasks under ADRs 0134–0136. Trusted non-recurring invitation review, stable calendar addition and explicit conflict-protected REQUEST/CANCEL application/reopening extend scheduling under ADRs 0137–0141; receipt alone changes no calendar data. Broader source adoption/overwrite and future content/cancellation remain open; scoped alarm runtime, live delivery and timing-only source adoption have implementation evidence under ADRs 0112–0115.

| Area | Implemented and locally validated | Remaining for the first release |
| --- | --- | --- |
| Workspace and example | Pinned SDKs, module/client packages, JWT sign-in, local scripts and GitHub CI orchestration | Broader feature integration and release evidence |
| Temporal core | Selected bounded Gregorian/ISO, timezone, duration, recurrence, exception/range timing and task-timing calculations | Durable upgrade/recalculation integration; pure full-horizon wire-zone validation is implemented under ADR 0065 |
| Calendars and authorization | CRUD/associations, native/protocol metadata separation, UID/time, host policy, disclosure, revisions and cursors | Retention/cleanup, production coordinated-policy evidence and enforcement for remaining services |
| Events | DATE/UTC/zoned CRUD, separate lifecycle rights, recurrence storage, bounded previews and single/future timing edits/cancellation, stored PERIODs/annotations, independent component versions, explicit source replacements, bounded one-calendar occurrence pages under ADR 0147, selected occurrence content under ADR 0106 and read-only grouped source metadata under ADR 0107 and inert participants/references/unarmed alarms under ADRs 0108–0110 | Future content, remaining metadata/participant editors and richer source profiles and indexed larger-calendar querying |
| Tasks | Durable CRUD/assignments, recurrence/previews, independent occurrence progress/history, orphan protection, source-preserving progress/metadata/component storage, create-only VTODO import, authorized current-state export, single/future timing, selected single-content fields, baseline-aware source replacements and Flutter example, scoped personal alarms and metadata/category editors | Future content and cancellation, richer filtered queries, broader source reconciliation/adoption and advanced alarms |
| Availability | Per-calendar complete/unknown free/busy; scoped rule CRUD, recurring openings, priority/range/fallback composition, explicit opening zones, scoped subject/common-free search, opening edits/metadata, duration envelopes and source-preserving UID/group/CONTACT/PERIOD/component-version storage | Indexed larger calendars and cross-scope/group-expansion coordination; scoped create/export/replacement APIs exist under ADRs 0073-0076 |
| iCalendar and HTTP feeds | Bounded strict syntax/value codecs; scoped VEVENT recurrence/PERIOD/timing components and VTIMEZONE validation; availability timing/composition/publication metadata adapters and scoped authenticated import/export and explicit replacements; optional event-feed implementation under ADR 0116 with full local batch validation passed | Remaining selected wire properties/components, remaining component profiles/reconciliation, production feed infrastructure and external-client evidence |
| Scheduling and alarms | Bounded unarmed source alarms; private definitions/editors, planner, durable handoff/actions and generic live delivery under ADRs 0111–0115; pure scheduling codecs under ADRs 0117–0121; native explicit REQUEST/whole-series CANCEL outbox, complete supported occurrence REQUEST bundles, retained resets and historical single-CANCEL and published-value restoration and preserved-cancellation reopening under ADRs 0122–0130; trusted non-recurring/recurring-master/single-instance replies under ADRs 0131–0133; non-recurring invitation review/add/apply and cancellation/reopening under ADRs 0137–0141; pure decoded iMIP and synthetic outbound MIME under ADRs 0142–0143; bounded raw MIME/native ingress and explicit private attendee responses under ADRs 0144–0146; authenticated per-calendar VFREEBUSY exchanges under ADR 0180; native information PUBLISH/update and whole lifecycle under ADR 0182 | RANGE replies, broader outgoing range lifecycle/anchors and incoming bundle reconciliation, broader lifecycle/participants and remaining authenticated methods/inbound reconciliation; RFC 6047 mail, richer adoption/private export, advanced profiles and external-client/release evidence |
| Validation and release | Local unit/browser/database/upgrade checks, two real hosts and Flutter journeys; GitHub CI orchestration for implemented features | Remaining protocol/worker/recovery journeys, interoperability and publication readiness; verify hosted conclusions for each release commit |

The timing-only single/future batch is implemented under [ADR 0055](adr/0055-native-occurrence-timing-edits.md). The first per-calendar booking/fallback free/busy increment is implemented under [ADR 0056](adr/0056-first-calendar-free-busy.md), including the accepted tentative-blocking classification. Scoped RFC 7953 working-hours rules and host-resolved person/resource/common-slot search are implemented under ADRs 0057–0058; source-preserving wire adaptation follows under ADRs 0069–0070. Scoped availability create/export/replacement APIs now exist; scoped event import/export now exist; remaining profiles and concrete mechanics still need implementation/review. Review and merge the draft PR stack separately; passing local checks does not approve unresolved design mechanics.

## Execution priorities and batching

The maintainer explicitly permits dependency-driven reordering of this roadmap. Use these lanes as the working priority, preserving the full selected release scope and the explicit ADR/model review gates:

1. Use the merged Serverpod 4.2.0 baseline for local checks. The complete pinned local suite covers the runtime tree and the upstream feed 304 fix. Collect exact-commit hosted evidence for the release candidate when the maintainer resumes repository checks. [4.2.0 validation](serverpod-4.2-upgrade.md)
2. Finish shared recurring scheduling primitives, then their durable workflows. ADRs 0169–0170 now implement the scoped incoming repeated-cycle prerequisites/workflow, with full exact-head hosted success for PR #172. ADRs 0171–0172 implement the bounded outgoing range cancellation/restoration group. Initial REQUEST-bundle review/adoption under accepted ADR 0173 passed full exact-head hosted checks in PR #178. Accepted ADR 0174 implements the scoped complete-update slice, with actual batch validation recorded separately; ADR 0175 adds scoped whole-series cancellation/reopening; ADRs 0176–0177 add bundle master/original replies, and ADRs 0178–0179 add pure/durable ordinary recurring effective-notice responses. Preserve guards for partial bundle updates, component-wise lifecycle, suffix participation and other unimplemented reconciliation. Group code that shares original identity, version, source retention and retry machinery instead of repeatedly rebuilding the same boundary.
3. Complete the other selected authenticated VEVENT/VFREEBUSY methods and participant/lifecycle reconciliation, reusing the stable series and outbox machinery. Pure parser support alone does not complete these operation rows. Host/provider trust and real-mail trials require their own concrete configuration and authorization.
4. Close remaining native task/event metadata, future-content/cancellation, disclosure-safe query and availability gaps in coherent service/client/Flutter batches. Time-indexed candidates, timezone-update invalidation and production authorization coordination must retain existing completeness and concurrency guarantees.
5. Consolidate operational cleanup/retention and feed/mail host integration, then collect external-client interoperability evidence against the declared subsets. Provider-specific mobile delivery remains outside repository implementation scope.
6. Finish clean-checkout, full multi-host/Flutter/recovery and exact-commit hosted evidence, licenses, package metadata/changelogs and publication dry runs. Actual publication/deployment remains a separate decision.

This is an execution order, not a reduction of requirements or blanket approval of future mechanics. Move independent work forward when a lane is waiting on explicit review or external evidence; avoid overlapping branches for the same implementation. Use focused checks during development, broader checks once per complete related batch, and no intermediate feature-code check-ins. New required decisions should be presented as concrete reviewable contracts.

## Work packages and dependencies

| Work package | Requirements / decisions | Prerequisites |
| --- | --- | --- |
| [Design contracts](#design-contracts) | Selected RFC profiles and detailed ADR review | Current scope is available; earlier-source recovery is optional |
| [Scaffolding](#scaffolding) | FR-01; NFR-03/06; ADR 0001 | Package/boundary decisions |
| [Temporal core](#temporal-core) | FR-03/04/05/06; ADRs 0002/0013/0017 | Scaffolding and temporal contracts |
| [Persistence and authorization](#persistence-and-authorization) | FR-02/03/04/07/08/09; ADRs 0003/0005 | Scaffolding and core types |
| [iCalendar and metadata](#icalendar-and-metadata) | FR-06/07/08/24; ADRs 0010/0014 | Core, persistence and legal profile constraints |
| [Tasks](#tasks) | FR-25/27; ADRs 0008/0011/0017 | Core, persistence and task lifecycle/interchange contracts |
| [Feeds](#feeds) | FR-10/11/12/13/14; NFR-04/07/08; ADRs 0004/0016 | Persistence and iCalendar output |
| [Availability](#availability) | FR-15/16/17/18/19/26/27; NFR-09; ADRs 0006/0008/0012 | Core, persistence and bounded interchange |
| [Scheduling](#scheduling) | FR-20/21/22/23; NFR-10/11; ADRs 0007/0011/0015 | Core, persistence, interchange and availability |
| [Alarms and notifications](#alarms-and-push) | FR-28/29/30/31; NFR-12/13; ADRs 0009/0020 | Core, persistence, task lifecycle and notification-port contract |
| [Automated deployment tests](#automated-deployment-tests) | NFR-14/15; ADR 0018 | Scaffolded real host/app; extend tests as each feature is delivered |
| [Release evidence](#release-evidence) | All FR/NFR evidence; NFR-05 | Required work packages and automated deployment tests complete |

Independent packages can progress in parallel after their contracts are defined. Finalize relevant field, lifecycle and authorization contracts before dependent schema/API implementation. Feature selection does not require every legal RFC combination. Keep architecture PRs draft while material design questions remain.

## Design contracts

Confirmed product choices and implemented interfaces are distinct from acceptance of every physical/API detail. [ADRs 0043–0054](adr/README.md) and their implementation guides refine the earlier [model catalog](models.md); that catalog is not a blanket implementation claim.

- [x] Record the host-owned identity/policy boundary, actual collection/object/parent context, separate permissions, predefined disclosure groups and no-total detail pages under ADRs 0043/0044. Calendar/event enforcement is implemented; see [host authorization](host-authorization.md), [operation catalog](authorization-operations.md) and the service checklists below.
- [x] Record declared coordinated/external authorization guarantees without silent downgrade under [ADR 0045](adr/0045-authorization-consistency-guarantees.md). Installation capability checks, bounded callbacks and final checks exist; production host coordination and revocation ordering remain open below.
- [x] Implement the selected native calendar creation/name/storage/deletion slice under [ADRs 0046–0049](adr/0049-first-calendar-crud-implementation.md): explicit named zone, nonempty trimmed single-line name up to 256 Unicode code points, duplicate labels, server UUIDs, separate identity/active rows and dependency-blocked content deletion. [Storage](calendar-storage.md), [schema](calendar-schema.md) and [the implementation guide](calendar-crud-implementation.md) distinguish the selected boundary from reviewable mechanics.
- [x] Record native/protocol/feed name separation and implement distinct native/protocol calendar metadata, protocol UID/time and scoped event/recurrence contracts under ADRs 0050–0054. This does not implement feed metadata or ICS interchange.
- [x] Select a separate optional HTTP feed module under [ADR 0042](adr/0042-optional-http-feed-module.md); implementation is tracked under [feeds](#feeds).
- [ ] Review concrete API/storage/limit mechanics in the [adapter interfaces](authorization-adapter-contract.md), [CRUD contract](calendar-crud-contract.md), [query design](authorization-queries.md) and [consistency guide](authorization-consistency.md) against the implemented slices. Add production coordinated-policy and two-host revocation/commit-order evidence without implying that a final external check closes its residual race.
- [ ] Decide deletion-marker retention/purge, global cursor/scope cleanup and publication/dependency removal for remaining item families. Existing minimal markers do not select indefinite retention or archive/restore behavior.
- [x] Implement the confirmed timing-only single/future event actions, single cancellation/restoration and preserved-override/orphan-rejection policy under ADR 0055.
- [x] Implement selected single-occurrence event/task content and task occurrence progress/history under their scoped ADRs. Future cancellation and broader content propagation remain separate contracts.
- [x] Define native cutoff and reopening behavior for later exceptions. Event and task cutoffs preserve later edits and individual cancellations, and explicit restoration uses retained state. [Events](native-event-future-cancellation.md) · [Tasks](native-task-future-cancellation.md)
- [ ] Review remaining model fields, ownership, component cardinalities, physical constraints, typed changes, identity mappings, limits and diagnostics against [ADR 0019](adr/0019-model-contracts.md) and the selected RFC tables before dependent schema/parser implementation.
- [x] Implement the bounded imported known-zone VTIMEZONE matching profile with full-horizon comparison and earlier observance seeds.
- [x] Document the approved transactional zone upgrade, including mixed-version fencing, retained source proof, pending work reconciliation and rollback. [ADR 0209](adr/0209-transactional-timezone-data-upgrade.md)
- [ ] Specify remaining publication/scheduling trust, resource blocking/exclusivity/capacity and external client variants. Existing native alias/DST/duration rules are already implemented.
- [ ] Finalize structured-component nesting/shared fields, DERIVED update authority, graph/reference scope, cycles/missing/filtered targets and privacy-aware UID mapping. Selected relationships remain metadata; they do not execute workflows.
- [ ] Define private alarm UID/acknowledgement/snooze wire/lifecycle constraints and notification-port cancellation/retry contracts. Keep requirements, compatibility and implementation acceptance criteria aligned. Recover earlier discussion only as optional additional evidence.

## Scaffolding

The initial workspace/authentication milestone under [ADR 0021](adr/0021-initial-workspace-scaffold.md) is implemented and locally validated. See [the scaffold plan](scaffolding-plan.md), [development guide](development.md) and [validation record](scaffold-validation.md). Notification and iCalendar scaffolds are not evidence of their complete services.

- [x] Pin and validate Serverpod 4.0.4, Flutter 3.47.7 and Dart 3.13.5 with workspace dependencies, the module template and repeatable generated-code workflow. Other SDK versions need separate evidence.
- [x] Scaffold independent core/iCalendar packages, calendar and notification Serverpod server/client pairs, and the authenticated host/Flutter example. Keep Serverpod/Flutter/provider dependencies out of the pure calendar core.
- [x] Implement synthetic seeded host authentication using Serverpod JWT, generated-client module connection checks and host-resolved private demo scopes. Calendar stores opaque associations; the host owns users/membership.
- [x] Supply local setup, synthetic database seed/reset, generation, formatting/analysis, database/upgrade and real generated-client/Flutter checks. Namespaced calendar/event tables and fresh/upgrade migrations are exercised.
- [x] Run two independent local host processes sharing test storage with distinct ports and real cross-instance operations. This foundation now exercises calendar/event features as well as JWT.
- [x] Add [CI orchestration](continuous-integration.md) for the existing local checks and single-/two-host topologies. Actual hosted conclusions are recorded per commit in GitHub checks; local execution alone does not establish hosted success.
- [ ] Complete verified mail-provider integration and remaining MIME profiles. Scoped synthetic outbound composition, bounded raw extraction, and explicit native ingress are implemented under ADRs 0143–0145.

## Temporal core

The **bounded pure-core calculation milestone is complete** under [ADR 0040](adr/0040-bounded-temporal-core-completion.md), with the current precision/range/data profile defined by [ADR 0041](adr/0041-whole-second-1970-2100-profile.md). [Temporal validation](temporal-core.md) and [timezone data/update guidance](timezone-data.md) contain evidence and historical increments. This is calculation support, not complete service or wire support.

- [x] Validate Gregorian date-only and civil time fields with whole seconds, explicit leap-second/nonzero-fraction rejection and ordinary dates **1970-01-01 inclusive to 2100-01-01 exclusive**. Only approved midnight exclusive endpoints may reach 2100; UTC padding does not extend ordinary storage.
- [x] Implement calendar-day arithmetic, weekday and ISO week-year/week projection. Native labels/presentation use Monday-first ISO weeks; recurrence honors explicit WKST and its rule-specific week numbers. See [week conventions](week-conventions.md) and ADRs 0023/0026/0032/0034.
- [x] Generate pinned IANA coverage for the supported horizon, including calculated future transitions and exclusive-end padding. Preserve exact names/aliases, explicit gap/fold policies, generated-gap skipping and unknown-offset rejection; the former 2037 restriction is superseded, not a current limit. Document reproducible updates and independent reference validation.
- [x] Preserve DATE, UTC and named-zone civil meanings, resolved instants and version evidence; provide no floating-time factory. Support finite zone snapshots and equal-horizon offset-function comparison without claiming to parse VTIMEZONE.
- [x] Implement half-open UTC windows, exact arithmetic and unit-preserving signed durations. Apply named-zone weeks/days in civil fields before elapsed clock units, retaining P1D versus PT24H semantics across DST.
- [x] Preserve DATE/UTC/zoned event end/duration/default forms, one-day DATE defaults, omitted timed points, overlap/lookback, explicit DATE-to-zone occupancy and endpoint/coverage failures.
- [x] Implement the selected bounded DATE/timed recurrence profile, canonical filters, start alignment, COUNT/UNTIL, all WKST values, RDATE/EXDATE and core timed PERIOD additions. Earlier inclusions remain additions and exclusions do not replenish COUNT. SECONDLY/BYSECOND remain outside the native profile.
- [x] Implement pure-core original occurrence identities, single cancellation/replacement and THISANDFUTURE timing projections with moved-in/out/changed-length overlap and shared validation/query budgets. These are not durable occurrence edit APIs.
- [x] Implement pure-core DATE/timed task milestones and recurring projections, including undated/start-only/due-only forms and legal due/duration combinations. Task completion, assignment and history remain service work.
- [x] Test supported boundaries, ISO/WKST, Stockholm/Lord Howe/Apia gaps/folds/skipped dates, nominal/exact durations, recurrence/exception/range projections and atomic limit failures on VM and Chrome.
- [x] Validate/expand the bounded explicit/yearly known-zone VTIMEZONE profile before full-horizon comparison under ADR 0065; reject custom/mismatched/floating wire forms atomically. Calculation evidence alone does not authorize database import or unprofiled observance forms.
- [x] Compare checksum-verified current and candidate timezone artifacts offline over the full padded horizon, including exact keys, unknown coverage and publication daylight flags. [Artifact preflight](timezone-data.md#artifact-comparison)
- [x] Implement the shared database activation gate and transactional recalculation for durable projections, bookings and future alarm work. The [baseline gate rollout](adr/0209-transactional-timezone-data-upgrade.md#baseline-gate-rollout) supplies the gated transaction paths. [Candidate preparation](adr/0209-transactional-timezone-data-upgrade.md#candidate-preparation-review-proposal) includes resumable scope inventories and stored geometry or timing proofs for supported non-recurring and recurring events, tasks, and availability openings. Per-rule opening coverage is recorded separately from retained geometry. Calendar-wide background availability proofs include priority and fallback. Calendar booking coverage and changed booking IDs are recorded independently. The combined per-calendar partition binds both source inputs. Same-calendar overlap comparisons can be recorded against the captured booking inputs for resource review. Offline retained-source equivalence covers supported imported events, tasks, and availability. Gate-bound capture binds retained-source proof inputs. Retained-source evidence recording and status tracking are in place. Resumable durable delivery inventories track completed pages and unresolved work separately. Free/busy delivery evidence distinguishes source and transport review and records exact-window snapshot projection proofs. Saved snapshot source-reference proof results are recorded against captured calendar inputs. The free/busy carry-forward reader verifies equivalent snapshot and source proofs for eligible publish and share commands. Command binding stages require complete sibling proof and account for one validation identity rewrite per command. Activation preflight checks completed free/busy inventory in every captured scope and reports each required command rewrite once. Eligible data-free requests and refusals have a zero-write disposition. Verified acceptance of an interrupted free/busy attempt can be staged against its exact packet and transport audit. Verified non-acceptance auditing binds every attempt and checks the remaining retry window. Data-free retry preflight combines that audit with current packet and route authority and measures any required lease reset. Snapshot retry preflight also requires the exact equivalent snapshot and command validation identity rewrite. Combined free/busy preflight checks every sibling and accounts for acceptance, lease resets and one shared command write. An owner-only write step verifies and applies those changes inside the activation transaction. A positively verified changed snapshot can stage withdrawal of never-attempted pending siblings and keep its existing packet and terminal history. Organizer invitation and information delivery evidence binds the publication and attempt history, and records offline proof of the saved wire and its exact timezone keys. Retained organizer checkpoint results from each exact artifact build are recorded as a pair. Organizer preflight checks complete rosters and current authority, including verified acceptance and retry of interrupted invitation and information deliveries. Equivalent retained baselines can be staged after candidate confirmation, and a scope check verifies their coverage and byte counts. Alarm firing evidence binds local plans, personal actions and delivery history. Offline checks verify and record fixed UTC alarm and snooze timing, and compare and record relative firings for events and tasks with bounded stored occurrence edits. Alarm plan evidence binds pending firings and recorded proofs. The saved plan window has a paired automatic timing projection. Unchanged alarm carry-forward preflight rechecks plan and firing coverage, coordinated recipient authority and exact handoff audits with zero rewrites. Approved changed relative alarm plans can prepare a bounded generation advance, dirty plan and terminal old firings for the final switch. Final activation has gate, scope-set, and overall write-budget checks, and exact retry receipt lookup. Baseline preflight checks staged coverage across all captured scopes and measures the proposed rewrites. The baseline write step changes only the staged profile field and checks the actual totals. Bounded cleanup removes committed preparation rows against the exact activation receipt. The candidate host can check that receipt and its exact compiled identity while admission remains closed. Separate synthetic artifact builds now verify a changed test zone and alias and their exact compiled identities. Two real hosts exercise ordinary admission and generation fencing across synthetic gate states. Booking preflight checks captured calendars, complete cross-calendar resource overlap proofs and explicit host decisions under the locked gate. The owner activation procedure rechecks all covered actions, records the complete receipt and keeps admission closed. Separate owner reopen checks the candidate probe, completed cleanup and trusted reconciliation and rehearsal evidence. A two-host rehearsal can exercise both switches with active calendar booking proofs and a retained UTC event. The [organizer withdrawal path](timezone-organizer-changed-withdrawal-proposal.md) can close an exact changed packet after verified no-handoff review, while preserving accepted siblings. The [organizer REFRESH path](timezone-organizer-refresh-proposal.md) checks unattempted resends against coordinated authority and the exact saved packet, then keeps unchanged resends eligible or withdraws verified changes. The two-host organizer withdrawal rehearsal verifies one live candidate control submission and no transport attempt for the withdrawn packet. The [historical checkpoint handover](timezone-organizer-historical-checkpoint-proposal.md) supports authorized status and explicit non-recurring replacement for an exact terminal publication, including one closed by a verified activation withdrawal. The [organizer ADD and DECLINECOUNTER path](timezone-organizer-add-decline-carry-forward-proposal.md) keeps verified never-attempted deliveries queued when both builds agree on the exact source and submission. The [ordinary attendee response path](timezone-attendee-response-carry-forward-proposal.md) keeps verified never-attempted replies queued after both builds agree on the exact message and private source. The [finite-suffix reply path](timezone-attendee-suffix-carry-forward-proposal.md) keeps verified never-attempted replies queued after both builds agree on the entire ordered target set and exact packet. The [attendee REFRESH and COUNTER path](timezone-attendee-refresh-counter-carry-forward-proposal.md) keeps verified never-attempted messages queued with matching proofs and a fresh current-side check in the activation transaction. [Changed scheduling follow-up withdrawal](timezone-changed-scheduling-followups-proposal.md) uses positive artifact differences and a fresh no-handoff decision to terminally fence exact unattempted deliveries. [Interrupted scheduling follow-ups](timezone-interrupted-scheduling-followups-proposal.md) can apply exact verified acceptance, retry and withdrawal decisions inside the owner transaction. The [coordinated host rehearsal](timezone-coordinated-host-rehearsal-proposal.md) exercises the owner transaction and live organizer and attendee queue handoff, restart and reverse upgrade across the two pinned synthetic builds.
- [x] Persist single/future occurrence timing and single cancellation/restoration with stable event identity/revisions under ADR 0055.
- [x] Implement the scoped per-occurrence content, cutoff lifecycle, and dependent alarm invalidation follow-up. Native events support selected single-occurrence content, retained PERIOD additions and future cancellation. Native tasks support future cancellation and per-field future content with reminder updates. [Event occurrence content](adr/0106-single-event-content-overrides.md) · [Event storage](event-storage.md) · [Event cutoff](native-event-future-cancellation.md) · [Task cutoff](native-task-future-cancellation.md) · [Task future content](native-task-future-content.md)
- [x] Add bounded calendar-wide occurrence queries under ADR 0147 and scoped complete/unknown availability under ADRs 0056–0058. Detail lists never establish availability; no limit failure may be reported free.

## Persistence and authorization

[Calendar implementation](calendar-crud-implementation.md), [native events](native-single-events.md) and [recurrence/previews](native-event-recurrence.md) now provide the slices below. Requirements FR-02/03/04/07/08/09 remain broader than these completed items.

- [x] Persist namespaced calendar UUID identities/active data, settings and opaque subject links; enforce host-owned identity/membership and separate management associations from availability contributors.
- [x] Implement calendar CRUD/association permissions, trusted actual object/proposal context, predefined group disclosure, immutable adapter snapshots, expected revisions, final authorization checks and declared no-downgrade capability checks. The shipped demo supplies fresh-check policy, not production coordinated authorization.
- [x] Implement native/protocol metadata permissions and isolated values, exact authorized category filtering, independently disclosed stable protocol UID and automatic whole-second modification projection using shared database time.
- [x] Implement DATE/UTC/named-zone event CRUD, optional summary, separate lifecycle authority, cancellation/reopening versus content deletion and actual parent/event policy context. Active events block parent deletion; child edits do not advance parent metadata time.
- [x] Persist optional recurrence rules/inclusion/exclusion dates in existing event JSON. Preserve and validate explicit dates during pattern edits unless deliberately replaced; preview saved revisions with separate preview/read authority and timing disclosure under ADR 0054.
- [x] Provide bounded authorized UUID detail pages with no totals and opaque continuations bound to actor/scope/policy/data/query. Per-event overlap previews are complete-or-failure; neither interface establishes free time.
- [x] Use durable scope-row transaction coordination across independent hosts. Test stale writes, isolation/forged references, immutable callbacks, denied/failing-policy rollback, cursor invalidation, calendar delete/attach and parent delete/event-create races, and competing event/pattern edits. Process-local locks/sticky routing are not correctness mechanisms.
- [x] Delete active calendar/event payloads while retaining only their approved minimal internal markers. Test dependency-blocked deletion, stable identities through edits and populated upgrades, including prior non-recurring JSON.
- [x] Persist single/future timing and independent single cancellation state outside master content. Reject orphaning/incompatible master edits, preserve original identity, expose actual action/proposal context and test two-host stale writes/rollback under ADR 0055.
- [x] Implement selected event occurrence content with clear/inherit, protected disclosure, stable timing inheritance and explicit lossy-export rejection under ADR 0106.
- [x] Implement native event future content with per-field precedence, protected previews, reminder recovery and wire representability guards. [Implementation and validation](native-event-future-content.md)
- [ ] Complete remaining richer native event metadata. Indexed and multi-calendar queries remain open. [Event cutoff](native-event-future-cancellation.md) · [Occurrence queries](calendar-occurrence-queries.md)
- [ ] Extend durable CRUD/query authorization and active-parent dependency coordination to tasks, availability rules, imports/exports, feeds, scheduling and alarm/worker families. Existing endpoints do not establish those services' enforcement.
- [ ] Validate real host-coordinated revocation/commit ordering, external-policy residual races/retries and instance-loss recovery for dependent workflows. Database scope serialization coordinates module data, not arbitrary host-policy revokers.
- [x] Implement atomic authenticated standalone imports for the supported event, task and availability profiles. These preserve scoped source identities and distinguish source masters and overrides from native and scheduling identities. [Events](event-import.md) · [Tasks](task-import.md) · [Availability](availability-import.md)
- [ ] Complete marker retention/purge, global cursor/scope cleanup and publication/dependency deletion effects. Scope-local expired-cursor cleanup already exists; no global cleanup worker or archive/restore feature is implied.

## iCalendar and metadata

Native metadata editing is partial evidence for FR-24, not ICS interoperability. The remaining wire/profile requirements retain their selected [RFC scope](rfc/README.md).

- [x] Implement separate native description/RGB and decoded language-specific NAME/DESCRIPTION/CSS3 COLOR values under ADR 0050; HTTP/HTTPS links, exact categories, URI-only images and unit-preserving refresh hints under ADR 0051; stable native calendar protocol UID/time under ADR 0052. Validate/disclose these through generated APIs and Flutter, without fetching images/URIs or starting polling.
- [ ] Implement the selected property/parameter/component profiles from the RFC tables and [ADR 0010](adr/0010-rfc5545-property-decisions.md)/[ADR 0014](adr/0014-rfc-extension-decisions.md). Keep native services, standalone interchange, scheduling and feed projections distinct.
- [ ] Preserve supported metadata through edits and semantic round trips: URI-only attachments/content, host-validated labels/classification, import-only CONTACT, language/display metadata, legal structured nesting and DERIVED read-only behavior. Reject invalid/unknown/inline/over-limit input atomically; do not fetch content, create directory entries or infer bookings/authority from metadata.
- [ ] Implement selected relationship search/grouping, legal UID/URI forms, allowlisted relations, signed GAP and cross-calendar links. Test private/ambiguous/missing/cyclic targets, independent authorization, collection-scoped LINK UIDs, publication mapping and rejection of XML-REFERENCE. Relationship edits alone cannot change dates, task state, bookings or alarms.
- [ ] Add ICS round trips/publication for stored calendar metadata and remaining selected RFC 7986 fields, including source/property-parameter preservation and aggregate-feed metadata/identity. SOURCE stays private, images stay URI-only and refresh hints do not create polling jobs. Validate language/multiplicity and moderator-link disclosure; native editing already exists as scoped above.
- [x] Add bounded generic syntax parsing/serialization with strict UTF-8/CRLF, byte-aware unfolding, ordered immutable trees, TEXT/RFC 6868 parameter codecs and rune-safe folding under [ADR 0062](adr/0062-bounded-icalendar-syntax-foundations.md). Syntax retention is not profile acceptance or domain import/export.
- [x] Add pure DATE, UTC/named-zone DATE-TIME and signed DURATION wire codecs under [ADR 0063](adr/0063-icalendar-temporal-value-codecs.md), preserving whole seconds, explicit endpoint gating, exact zone keys and duration units. Value conversion does not validate a component or authorize import/export.
- [x] Implement the first pure non-recurring VEVENT wire-to-core adapter including DATE/UTC/named-zone timing and full-horizon VTIMEZONE validation under [ADRs 0064](adr/0064-first-vevent-and-zone-validation-contract.md)/[0065](adr/0065-first-vevent-wire-adapter.md). Earlier observance seeds and UTC edge padding are calculation-only; ordinary event storage stays unchanged. This does not implement authorized database import/export.
- [x] Add recurring VEVENT masters with typed RRULE/start-only RDATE/EXDATE, first-period start validation, retained source and aggregate work limits under [ADR 0066](adr/0066-recurring-vevent-master-adapter.md). PERIOD additions and separate occurrence-override components follow under ADRs 0067–0068 below.
- [x] Add pure timed RDATE PERIOD start/end or positive-duration pairs under [ADR 0067](adr/0067-vevent-period-additions.md), retaining core exceptional spans/conflict rules and combined raw caps. Native PERIOD storage/import remains pending; pure occurrence components follow under ADR 0068 below.
- [x] Add pure single timing/cancellation and timing-only THISANDFUTURE components under [ADR 0068](adr/0068-vevent-occurrence-components.md), with exact original membership and shared work caps. In-file master/content-inheritance choices are confirmed; API mechanics remain under review, and content/future cancellation and native import/export remain pending.
- [x] Add pure standalone VAVAILABILITY/AVAILABLE timing/recurrence/overrides, priority/basic text/source stamps and bounded composition projection under [ADR 0069](adr/0069-first-availability-wire-adapter.md). Positive openings are selected; rich wire metadata follows under ADR 0070 below and authenticated import/export remains pending.
- [x] Validate the implemented envelope, component, property and value profiles above syntax and map them to authorized native projections. On `287ec5a`, the iCalendar package passed 659 VM and 659 Chrome tests covering Gregorian defaults and rejection, conflicting timezone definitions, malformed input, work limits, and deterministic UTF-8/CRLF output with escaping and folding. Two-host imports verified equal source UIDs in separate calendars. Standalone VFREEBUSY import remains deferred, with standalone output and authorized scheduling exchanges available. [Syntax validation](icalendar-syntax.md) · [Import evidence](scaffold-validation.md#authenticated-create-only-availability-import-2026-10-22) · [Free/busy evidence](authenticated-freebusy-exchanges.md)

- [x] Add pure availability publication metadata under [ADR 0070](adr/0070-availability-wire-metadata.md), preserving repeated source groups and legal annotations with a bounded trusted private registry. Organizer syntax is not host approval; CONTACT remains source-only.
- [x] Record the selected create-only import and prerequisite storage choices under [ADR 0071](adr/0071-create-only-availability-import.md): full supported wire shape preservation, destination-calendar active UID conflicts initial source protocol versions distinct from database audit times, separate import/create permissions, and opening UUID/protocol UID separation.
- [x] Implement [source-preserving availability storage](availability-storage.md) under ADR 0072, including separate opening UUID/protocol UID, grouped categories/read-only CONTACT/PERIODs, source component protocol state, populated migration and native editor retention. Detailed representations remain under draft review.
- [x] Implement [create-only authenticated availability import](availability-import.md#implemented-create-only-operation) under ADR 0073: full-file atomic writes, separate import/create and organizer authority, exact destination-active UID conflict checks, source version retention, authorized minimal receipts and example import journey.
- [x] Implement [authenticated current-state availability export](availability-export.md) under ADR 0074: explicit single-calendar selection, independent export/raw-read rights, complete-or-failure output, source versions/metadata and generated full-horizon VTIMEZONE. Unsupported native state rejects rather than losing data.
- [x] Record the confirmed [explicit availability replacement choices](availability-update.md) under ADR 0075: revision-bound existing targets, local-conflict rejection, recorded import baselines, source sequence checks, stable matching opening identities, true no-ops, separate replacement authority and exact source timestamps.
- [x] Implement [baseline-aware explicit availability replacement](availability-update.md#implemented-operation) under ADR 0076, including private active-data snapshots, current raw-read authority, source conflict/no-op handling, opening identity remapping and scoped end-to-end checks. Concrete mechanics remain under draft PR review.
- [x] Document separate proposals for availability source adoption, overwrite, mixed import and upstream synchronization. [ADR 0207](adr/0207-explicit-task-and-availability-source-reconciliation.md)
- [x] Implement approved equivalent-source adoption for availability definitions while preserving opening identity. [Verification](equivalent-source-adoption.md#validation)
- [x] Record [create-only VEVENT import/storage choices](event-import.md) under ADR 0078, including source preservation, independent permissions, private baseline, native defaults/version lifecycle and source envelope normalization.
- [x] Implement source-preserving event storage under [ADR 0079](adr/0079-source-preserving-event-storage.md): exact text UID candidates, PERIODs/annotations, independent component versions/presence, private baseline representation and data-preserving upgrades.
- [x] Implement [authenticated create-only VEVENT import](event-import.md#implemented-create-only-operation) under ADR 0080 with independent import/create/lifecycle authority, exact destination UID conflicts, private baseline persistence and full-batch atomicity.
- [x] Record the confirmed [event export boundary](adr/0081-authenticated-event-export-contract.md): explicit complete series from one calendar, all-or-nothing availability/authorization, separate export permission and full supported field disclosure.
- [x] Add [explicit event source replacement](event-source-replacement.md) under ADR 0105 with exact selection, recorded baselines, local conflicts, no-op retries and separate lifecycle authority.
- [x] Implement [current-state event export](event-export.md) under ADR 0082 with full disclosure, atomic selection, current semantic validation, regenerated zones and explicit unrepresentable-state rejection. Explicit event replacement follows under ADR 0105; adoption/overwrite remains separate.
- [x] Review the ADR 0079 event storage representation, limits and migration against the merged implementation and populated-upgrade evidence. Maintainer acceptance of the concrete contract remains separate. [Engineering review](event-storage.md#engineering-review-of-adr-0079)


- [x] Preserve bounded read-only VEVENT CLASS/URL and grouped CATEGORIES/COMMENT/CONTACT through storage, edits and authorized import/export/replacement under [ADR 0107](adr/0107-read-only-event-source-metadata.md), with independent source-read permission and bounded own-component matching. Native metadata editors remain separate.

- [x] Preserve bounded inert VEVENT ORGANIZER/ATTENDEE source claims and event-specific participant parameters through storage and authorized round trips under [ADR 0108](adr/0108-inert-event-source-participants.md). Native participant editing and scheduling remain separate.

- [x] Preserve inert VEVENT basic RELATED-TO source UIDs and URI-only ATTACH through storage, native retention and authorized round trips under [ADR 0109](adr/0109-inert-event-source-references.md). Native graph/file access and extended relationship semantics remain separate.

## Tasks

Pure-core task timing and recurrence projections are complete. [ADR 0083](adr/0083-first-native-task-contract.md) now confirms non-recurring task CRUD/assignments first, completion at 100 percent with server UTC time, reopening at 0 percent, and cancellation preserving percentage while clearing active completion time. [Non-recurring durable tasks](native-tasks.md) now implement CRUD, assignments and current progress under ADR 0084; [recurring task progress/history](recurring-tasks.md) now extend that slice under ADR 0086, implementing the confirmed ADR 0085 choices. The [pure VTODO master adapter](icalendar-task-adapter.md) now follows under ADR 0088, preserving the independently optional source progress confirmed in ADR 0087. Progress-only occurrence wire components now follow under ADR 0090. Text/link metadata now follows under ADR 0091. Source participants now follow under ADR 0092. Basic source references now follow under ADR 0093. Unarmed DISPLAY source alarms now follow under ADR 0094. Bounded sibling snooze source links now follow under ADR 0095. Storage, create-only authenticated import and current-state export now follow under ADRs 0098–0100. Explicit baseline-aware task replacements now follow under ADR 0104; extended profiles, adoption/overwrite and broader reconciliation remain pending.

- [x] Implement authorized non-recurring task CRUD, external assignment, opaque pagination, optional typed dates, progress/priority/current completion and expected revisions under ADR 0084.
- [x] Extend durable tasks with recurrence, bounded previews, independent occurrence progress/history and orphan protection under ADR 0086.
- [x] Add the pure bounded VTODO master wire profile under ADR 0088.
- [x] Add same-file-master progress-only VTODO occurrence components under ADR 0090.
- [x] Add pure VTODO CLASS/URL and grouped CATEGORIES/COMMENT/CONTACT under ADR 0091.
- [x] Add inert VTODO source organizer/attendee addresses and standard parameter claims under ADR 0092.
- [x] Add basic unresolved VTODO relationships and inert URI-only attachment references under ADR 0093.
- [x] Add unarmed task DISPLAY alarm source definitions under ADR 0094, without runtime/delivery.
- [x] Add bounded same-component task snooze source links under ADR 0095, without native action/delivery.
- [x] Preserve optional native task progress and complete recurring master defaults under ADR 0096, without fabricating history.
- [x] Extend storage for the complete supported VTODO source profile and implement create-only import/current-state export under ADRs 0098–0100, with separate source-read authority and no automatic alarm activation.
- [x] Add [baseline-aware task source replacements](task-source-replacement.md) under ADR 0104 with exact selection, independent authority, local-conflict protection, preserved assignments/history and true no-ops.
- [x] Document separate proposals for task source adoption, overwrite and upstream synchronization. [ADR 0207](adr/0207-explicit-task-and-availability-source-reconciliation.md)
- [x] Implement approved equivalent-source adoption for task masters while preserving native behavior and progress. [Verification](equivalent-source-adoption.md#validation)
- [x] Add single-occurrence complete timing replacements, progress/history preservation and effective-start queries under ADR 0101.
- [x] Add absolute this-and-future timing with anchor-only source progress under ADR 0102.
- [x] Add selected single-task content fields, explicit clear/inherit and protected previews under ADR 0103.
- [ ] Add extended task metadata profiles and disclosure-safe task filters. Native future content and cancellation are complete under ADRs 0203 and 0205.
- [x] Obtain maintainer approval for [ADR 0203](adr/0203-native-task-future-cancellation.md).
- [x] Implement native recurring task cancellation and restoration with protected previews and reminder invalidation. [Validation](native-task-future-cancellation.md#validation)
- [x] Obtain maintainer approval for [ADR 0205](adr/0205-native-task-future-content.md).
- [x] Implement and validate native future task content with per-field precedence, independent single overrides, protected preview and relative reminder projection. [Validation](native-task-future-content.md#validation)
- [x] Define and test independent per-occurrence progress/history, original identity, safe pattern edits, due/duration semantics and bounded queries under ADR 0086.
- [ ] Finish remaining standalone VTODO profile and reconciliation evidence. The native future-content and cancellation batches cover restart recovery and dependent alarm invalidation. [Task cutoff](native-task-future-cancellation.md#validation) · [Task future content](native-task-future-content.md#validation)
- [x] Expose the first non-recurring generated-client task management in Flutter under ADR 0084.
- [x] Extend Flutter with recurring task previews, independent progress and history under ADR 0086.
- [x] Extend Flutter with source-preserving task import/export under ADRs 0099–0100.
- [x] Extend Flutter with single-occurrence timing and clearing under ADR 0101.
- [x] Extend Flutter with future timing and clearing under ADR 0102.
- [x] Extend Flutter with selected task occurrence content editing under ADR 0103.
- [ ] Extend the Flutter task editors for richer source metadata. The native future-content controls have a connected Flutter journey. Task dates do not automatically block availability. Keep VTODO iTIP and mail scheduling excluded. [Task future content](native-task-future-content.md#validation)

## Feeds

The optional module now has a scoped event-subscription implementation under [ADR 0116](adr/0116-optional-event-subscription-contract.md). The approved four-table/default choices and working package pair are described in [the feed guide](http-event-feeds.md). Full local batch validation passed; calendar APIs remain independent of installing this module.

- [x] Implement bounded authorized feed/calendar selection, server-only identity/active/selection/credential rows, multiple independently revocable 256-bit URLs, digest-only storage, one-time disclosure and revision checks. Add model-approved retention and private management views.
- [x] Implement the server-only calendar publication/policy/transaction port and dependency/change observer, stable native-event-derived publication UIDs across feeds/URLs, whole-series rejection and alarm exclusion. Native labels and credentials do not change publication bytes; selected event changes/deletion update publication time transactionally.
- [x] Adopt the released Relic HTTP 304 fix, remove the test exception and verify the strict GET/HEAD profile on the normal package graph. [Upstream fix](https://github.com/serverpod/relic/pull/456) · [HTTP profile](adr/0016-subscription-http-profile.md) · [Compatibility evidence](feed-304-compatibility.md)
- [x] Add privacy-safe no-store errors and invalid/revoked-token 404s; require whole-startup console redaction in addition to a token-free route session. Focused two-host tests verify equal bytes/ETags, independent revocation before 304, publisher withdrawal, actual post-handler error redaction and unchanged authenticated exports.
- [x] Add example settings, explicit presentation, one-time URL and revocation screens, stale-edit recovery and a focused Flutter journey. The focused browser journey passed locally; final batch evidence is tracked below.
- [x] Complete full-batch validation, including concurrent cap/settings/selection-delete checks, populated upgrades, independent worker recovery and the combined browser journey. Keep the implementation PR draft while detailed mechanics remain under review.
- [ ] Verify production host coordination, request admission/rate limits, proxy/APM/trace redaction, custom encoding middleware and cache configuration. The module's console guard cannot configure external infrastructure; it must not rely on one IP per polling subscriber.
- [ ] Record subscription setup, updates/deletes, all-day/UTC/zoned recurrence/DST/exceptions, aggregation and URL lifecycle in Apple Calendar/iOS, Google Calendar From URL and the selected Outlook web/account variant. Record exact client/account/version/date/fixtures, metadata rendering, refresh delays and retained downloaded copies. The [subscriber guide](http-event-feeds.md#what-subscribers-should-expect) documents refresh and revocation behavior. Additional client variants require separate evidence.

## Availability

- [x] Implement the first per-calendar booking/fallback query under [ADR 0056](adr/0056-first-calendar-free-busy.md), with separate source busy authority, no detail-list filtering, tentative blocking/classification and complete/unknown merged UTC periods. This is not full rule/subject availability or VFREEBUSY serialization.
- [x] Store each calendar's explicit named availability zone and free/unavailable no-rule fallback, with distinct settings authority and opaque subject associations. The implemented free/busy/rule services use these settings; they do not provide exclusive reservations.
- [ ] Add proven time-indexed event candidates for larger calendars; the first free/busy increment scans all active source records and returns unknown above its bounded source cap.
- [x] Resolve complete host-selected person/resource contributors within one trusted scope under [ADR 0058](adr/0058-subject-availability-search.md), independently of direct calendar/detail permissions. Reuse per-calendar recurrence/overrides/zones/rules/bookings; reject incomplete, empty, denied, foreign or stale resolution as unknown/failure. Explicit group-member expansion and cross-scope coordination remain separate work.
- [x] Implement scoped native rule CRUD, optional validity bounds, explicit opening zones, recurrence/inclusion/exclusion dates and RFC 7953 priority/range composition under [ADR 0057](adr/0057-native-working-hours.md), integrated into per-calendar free/busy. Keep raw disclosure independent from projection; unknown never means free.
- [x] Add opening single/future timing, skip/restore/clear, preview and orphan-safe retention, plus legal native text/categories/comments/definition URL/CLASS under [ADR 0059](adr/0059-availability-occurrence-edits-and-metadata.md). Keep metadata authority separate and source projections private.
- [x] Add native organizer with dedicated host approval, legal LANGUAGE/ALTREP annotations and bounded host-validated private X-properties under [ADR 0060](adr/0060-availability-publication-metadata.md); registered IANA extensions require individual profiles.
- [x] Add native definition/opening protocol stamps, actual-change definition SEQUENCE and preserved envelope duration under [ADR 0061](adr/0061-availability-protocol-lifecycle-and-envelope-duration.md), with explicit legacy baselines and stable state on identical saves.
- [x] Preserve CONTACT and repeated metadata source groups in the pure wire adapter under [ADR 0070](adr/0070-availability-wire-metadata.md); native CONTACT editing/storage is not added.
- [x] Implement the selected bounded create-only availability import and explicit authenticated export under ADRs 0073/0074.
- [ ] Extend availability wire coverage deliberately beyond this profile where required; source reconciliation, occurrence text and future cancellation remain separate. Native calculation does not imply full RFC/client compatibility.
- [x] Apply per-calendar no-rule fallback (default free, unavailable alternative) only where no definition applies, including bounded/unbounded definitions and explicit closures.
- [x] Return host-selected subject summaries by intersecting independently evaluated contributor calendars after their rules, fallback and bookings; calendar priorities do not override one another. Summary projection has independent authority and no source calendar IDs/counts.
- [x] Implement bounded list-based per-target/common-free search with elapsed-second minimum, exact target deduplication, response snapshot metadata and complete/unknown coverage. Common-free requires every target complete; shared source/evaluation limits never manufacture free time.
- [ ] Design cross-scope/group-member expansion and production indexed contributor resolution as needed, preserving complete source coverage and declared policy coordination.
- [x] Export [authorized per-calendar VFREEBUSY UTC snapshots](freebusy-export.md) under ADR 0077, independently of subscriptions and detail/raw-rule reads, with complete-or-failure coverage, final source checks, private-data exclusion, committed cross-host changes and generated-client/Flutter evidence. Reads are not reservations.
- [x] Implement authenticated subject/common-free VFREEBUSY snapshot download under ADR 0181; raw rules remain authenticated-only.
- [x] Document the separate subject and common-free scheduling mail design, including mailbox ownership, complete source disclosure, and fenced delivery. [Proposed ADR 0208](adr/0208-subject-and-common-freebusy-mail.md)
- [x] Implement the approved explicit single-subject VFREEBUSY PUBLISH, with contributor deletion proof and a closed timezone activation gate for unresolved subject deliveries. [Implementation](authenticated-freebusy-exchanges.md#single-subject-publication)

## Scheduling

The [pure event adapter](itip-message-profile.md) now covers all eight selected VEVENT methods, bounded recurring masters and approved detached instances under ADRs 0117–0120. A separate [VFREEBUSY source adapter](itip-freebusy-profile.md) covers PUBLISH/REQUEST/REPLY under ADR 0121. These scoped codecs do not complete scheduling: missing property/delegation profiles, verified authority, stored reconciliation, durable intent and mail remain required. The validation guide records actual checks for each batch.

- [x] Add immutable pure four-method message parsing/serialization with independent method restrictions, source omissions, partial reply/cancellation timing, typed DATE/UTC/named-zone values and explicit unsupported-input rejection. This does not implement scheduling state transitions.
- [x] Add scoped pure reply-result, priority, exact coordinate and descriptive resource-group codecs under ADR 0118. Focused tests passed; selected broader extension validation passed. Reported results never execute retries or grant authority; native storage/editors remain separate.
- [x] Add separate pure VFREEBUSY PUBLISH/REQUEST/REPLY codecs under [ADR 0121](adr/0121-pure-freebusy-scheduling-messages.md), preserving source groups/results without inferring authorized coverage or generating replies.
- [x] Extend pure event validation to ADD/REFRESH/COUNTER/DECLINECOUNTER under [ADR 0120](adr/0120-remaining-pure-event-scheduling-methods.md). Source-only method constraints do not complete authenticated scheduling; authenticated VFREEBUSY reconciliation and delegation remain separate.
- [x] Implement the [ADR 0119 recurring-message slice](adr/0119-recurring-itip-message-boundary.md) using the confirmed detached-instance boundary. Original identities and per-component source omissions remain distinct from later authenticated reconciliation; ordinary import retains its matching-master requirement. Focused checks passed; selected broader batch validation passed.

- [x] Confirm explicit atomic Save and notify and native-created organizer meetings first under [ADR 0122](adr/0122-explicit-native-organizer-publication.md). Ordinary edits remain local; imported organizer adoption follows separately.
- [x] Obtain explicit approval for ADR 0122’s first non-recurring REQUEST batch, four server-only tables, event-origin marker, private publication retention and worker defaults before schema changes.
- [x] Implement [bounded native organizer publication](native-organizer-scheduling.md), source-generated migrations, independent authorization, atomic publication, fenced synthetic delivery and the example editor. See validation evidence for the exact checked scope.
- [x] Implement scoped recurring REQUEST bundles, retained single/future resets and historical single-CANCEL and published-value individual restoration under ADRs 0124–0129.
- [x] Implement explicit published-value whole-series reopening with retained individual cancellations and complete master-restoration under ADR 0130.
- [x] Implement the accepted ADR 0131 non-recurring organizer-side REPLY slice with trusted host ingress, private response/source/receipt storage, protected stale review and synthetic example; recurring-master replies now follow under ADR 0132; instance/range replies and other inbound methods remain open.
- [x] Implement accepted ADR 0133 single-instance REPLY: published-original membership, effective component versions, explicit legacy upgrade, private target state and the synthetic selector. RANGE replies remain open.
- [x] Implement initial complete REQUEST-bundle review and one-series atomic adoption under [ADR 0173](adr/0173-initial-bundled-invitation-adoption.md), with independent bundle authority, retained original identities/versions, permanent profile guards and synthetic multi-host/Flutter validation.
- [x] Implement the accepted ADR 0174 complete linked REQUEST-update slice with independent component ordering, clean-series application, preserved latest retries, private actions and bounded source evidence.
- [x] Implement private detached REQUEST review and explicit Apply for one represented original in an adopted active bundle, with a durable target checkpoint and subsequent complete REQUEST recovery. [ADR 0210](adr/0210-detached-request-for-adopted-invitation-bundles.md) · [Profile](bundled-invitation-updates.md#detached-request-updates)
- [ ] Complete partial bundle merging/removal, lifecycle and participation reconciliation; retain their current guards until reviewed. [Accepted ADR 0210](adr/0210-detached-request-for-adopted-invitation-bundles.md) covers the first detached update for an already represented original and its checkpoint storage. Alarm-bearing scheduling messages remain separate; the maintainer confirmed retaining VALARM rejection for ADR 0173.
- [ ] Complete range cancellation, recipient/lifecycle/resend flows, parallel partial coordination, authenticated inbound reconciliation and RFC 6047 mail; scoped outbound runtime does not complete scheduling.
- [ ] Implement all selected VEVENT and VFREEBUSY methods from [RFC 5546](rfc/rfc-5546.md), with exact roles/properties, host-verified address/delegate/SENT-BY authority and resource acceptance policy. Imported metadata, DNS checks or feed credentials never authorize scheduling.
- [ ] Separate protocol UID/SEQUENCE/DTSTAMP/RECURRENCE-ID from app revisions and publication/mail identities. Reconcile updates/replies/cancellations, range/instance changes and counter proposals; deduplicate/reject stale or replayed messages without resurrecting cancelled invitations.
- [ ] Commit event/state/inbound-ledger/outbound intent atomically and use durable observable retries. Test all methods, MIME/METHOD mismatches, forged/revoked authority, response loops, recipient/input bounds and crash recovery. VTODO methods remain excluded inbound/outbound, including mixed-component rejection without partial processing.
- [ ] Provide maintained MIME and trusted inbound/outbound host mail adapters under [ADR 0015](adr/0015-restricted-imip-profile.md). Validate/emit component hints; defer S/MIME signing/encryption, reject unsupported protection and avoid plaintext downgrade or full RFC 6047 conformance claims.
- [x] Exercise duplicate scheduling ingress and competing synthetic outbox consumers across independent hosts. Actual process-loss probes cover durable receipt/retry identity, takeover and stale-owner safety. [Organizer workflow validation](native-organizer-scheduling.md) · [Grouped REPLY intake](atomic-finite-suffix-reply-intake.md#validation)
- [ ] Test native Flutter scheduling and controlled mail directions independently from feed clients. Select external scheduling/mail targets separately and record invitation/reply/update/cancel/recurring-instance results; no mail server or identity directory is embedded. Real mail requires explicit authorization and configured recipients.

## Alarms and push

[ADR 0020](adr/0020-notification-delivery-scope.md) supersedes direct mobile push implementation: the required example uses authenticated Serverpod server events/streaming. iOS/Android/provider delivery remains illustrative/external, with no FCM/APNs or OS background-delivery gate.

- [x] Scaffold the reusable notification server/client package and authenticated module connection check; the later ADR 0114 increment adds the scoped live runtime below.
- [x] Implement bounded personal event/task definitions, explicit arm/disarm, repeat settings, DATE zones and private acknowledgement/dismiss/reset/snooze under ADRs 0111–0113. ADR 0115 adds explicit timing-only imported-alarm copying into unarmed personal definitions. Private state stays out of feeds.
- [x] Persist generation/original identity, complete rolling plans, bounded refill, transactional claims, durable handoff, recovery scans and retained actions. Exercise edits, exceptions, lifecycle, task progress, access, snooze, restart and stale work under the approved profile.
- [x] Revalidate current authorization/generation/expiry before dispatch and retries across the calendar/notification port. Calendar owns timing/state; the reusable notification module owns generic source-reference delivery and adapters. Acceptance, display and acknowledgement remain separate.
- [x] Exercise competing planners/delivery workers and retries across independent processes, including actual claim-holder loss, takeover and stale-owner rejection. Preserve stable retry IDs and the documented uncertain-acceptance limitation.
- [ ] Complete broader alarm profiles, production host/admission/retention review and coordinated timezone upgrade invalidation. Personal occurrence-definition overrides and private alarm interchange remain separate scope; scoped runtime checks do not establish every selected RFC 9074 feature.
- [x] Build the scoped reusable notification module and an example host adapter using Serverpod server events and authenticated streaming to Flutter under [ADR 0020](adr/0020-notification-delivery-scope.md). Keep recipient/scope routing host-verified and payloads minimal. No direct iOS/Android/FCM/APNs implementation is required.
- [x] Demonstrate the scoped live profile with connected Flutter receipt/actions, two-client consistency, logout/access revocation, stream disconnection/resubscription and authorized unexpired recovery. Verify cross-instance server-event transport with the pinned toolchain; persist intent independently of transient events and distinguish submission, receipt and acknowledgement.

## Automated deployment tests

The local harness already satisfies scoped parts of NFR-14/NFR-15 for implemented features. CI and future protocol/worker/recovery coverage remain required. See [the validation record](scaffold-validation.md) for commands, pinned versions and actual results; do not treat unchecked future journeys as unrun existing tests.

- [x] Run stable generation, formatting, fatal-info analysis, core VM/Chrome, module unit, Flutter widget, real database/policy, populated-upgrade and web-release checks through local scripts. Use focused tests during features and broader checks after a complete feature batch.
- [x] Run two independent Serverpod host processes concurrently against shared synthetic test storage, with distinct ports/identities. Exercise cross-host generated-client reads/cursors, JWT refresh/logout semantics, stale writes and calendar/event/recurrence races.
- [x] Drive real generated-client APIs and Flutter browser journeys for calendar CRUD/associations, native/protocol metadata, UID/time, event lifecycle/stale edits and recurrence inclusion/exclusion previews. Keep pure core tests independent from Serverpod/Flutter.
- [x] Provide isolated synthetic identities, database seed/reset and local recording authentication-mail behavior. Keep local controls/credentials/logs outside production endpoints and committed secrets.
- [x] Put the real module/migration/generated-client/Flutter and two-host suites in [CI](continuous-integration.md), retaining the existing launch/teardown and clean-checkout scripts. Hosted job conclusions and recorded versions establish evidence for their actual commit; local success alone does not.
- [x] Verify opening overrides and the supported event, task and availability import workflows across independently started hosts. The generated-client smoke run on the `287ec5a` source passed competing opening edits, remote preview and free/busy changes, import/parent races, remote source retention and availability export/reimport. Native task writes, feed requests, credential revocation and publisher withdrawal have their own two-host evidence. [Opening validation](scaffold-validation.md#opening-occurrence-edits-and-availability-metadata-batch-2026-10-21) · [Import validation](scaffold-validation.md#authenticated-create-only-availability-import-2026-10-22) · [Task validation](native-task-future-content.md#validation) · [Feed validation](http-event-feeds.md)
- [x] Exercise competing synthetic scheduling ingress and outbox work, alarm planning and notification publication on independent hosts. Stop claim holders and verify recovery, stable logical identities and stale-owner suppression. [Scheduling](native-organizer-scheduling.md) · [Alarm planning](durable-alarm-planning.md) · [Notifications](reusable-notification-delivery.md)
- [x] Verify the connected Flutter journeys for availability and subject/common-free search, native task completion, synthetic scheduling, and live reminder actions. On 2026-12-01, the two-host browser run passed with assertions that pause clears the reminder, resume reconnects the stream and recovers the same reminder ID, and acknowledgement removes it. Full repository and external-client release checks remain under [Release evidence](#release-evidence). [Scheduling](native-organizer-scheduling.md) · [Notifications](reusable-notification-delivery.md)
- [ ] Gather separate external feed-client and selected scheduling-client evidence. Local browser/native tests do not establish Apple/Google/Outlook interoperability; optional platform delivery needs its own evidence.

## Release evidence

On 2026-12-01, clean checkouts of `c941db7` resolved the pinned lockfile
and built the Windows example host and Flutter Web release output. The
connected Flutter browser target passed against two hosts on fresh
synthetic storage (`dart run tool/host_smoke.dart --browser-only --flutter`).
The attendee-refresh-only run also passed with an already populated test
inbox (`--browser-only --flutter --attendee-refresh`). Both browser runs
skipped the generated-client and worker-loss phases. The broader
invitation-only target reached later invitation cases before hitting its
four-minute limit. A repeat with the dedicated eight-minute cap passed all
invitation browser journeys in 5 minutes 19 seconds against two hosts and
fresh synthetic storage. These runs did not reproduce the missing refresh screen
seen during the earlier complete check at `85e80c4`. Full exact-commit
validation is still required.

The full `c941db7` run later stopped in the connected Flutter journey after
the inbox tried to dismiss a stale invitation. The regression test reproduces
the hidden progress indicator with the inbox scrolled. The inbox now keeps
progress and errors visible above the list, and the test verifies that
refresh clears the stale-dismiss error and shows the updated invitation.

On 2026-12-02, the separate generated-client and connected browser run
passed its cross-host checks and then stopped when the browser could not
find the protocol UID after tapping a calendar row in the populated list.
The calendar journey now settles the scroll before tapping the visible
title and waits for the editor and its protocol UID. The browser rerun
against the same synthetic database reached the subsequent calendar rename.
It later stopped while checking the invitation cancellation notice, although
the host had already selected the cancellation. The invitation journey now
finds the refreshed card by invitation ID and checks its notice there.
The focused attendee refresh and cancellation journey passed on the same
synthetic database.

On 2026-12-02, the connected browser run with phase markers reached the
invitation journey 8 minutes 33 seconds after the test started. Flutter
also spent about 85 seconds starting the web target. The outer harness
stopped at 15 minutes without a browser assertion result. The application
driver allows 20 minutes for the browser result. The outer connected
budget now allows 25 minutes for the driver plus startup and teardown.
The invitation-only and other focused budgets remain eight and four
minutes respectively.

The repeat with the 25-minute limit passed in about 16 minutes on
2026-12-02. It used the browser and harness source at `ae2220e` and
two independent hosts on fresh synthetic storage. The host bundle was
built at `4436702`. The two commits have identical server and package
sources and dependency pins. The browser-only command skipped the
separate generated-client and process-loss checks. Full clean-checkout
acceptance on a single revision still requires the complete suite.
[Timeout correction](https://github.com/jimmyspets/serverpod_calendar/pull/263)

The full local run on `4436702` passed the database checks and earlier
process-loss probes. It stopped before the connected browser when a
replacement process in the cutoff-lifecycle scheduling probe could not
bind its fixed Windows API port. The probe now requests OS-assigned
listener ports for its initial and replacement processes. The recovery
scenario passed with both former API ports deliberately occupied,
including actual process loss around cancel, reopen and restore commits.

The clean-checkout run on `a9510f7` passed the database, process-loss and
generated-client phases. The connected Chromium journey stopped while
trying to tap a range-invitation action before its inbox row was built.
The test now scrolls to the keyed invitation or source action and verifies
it can receive the tap. The focused range journey passed on the same
populated synthetic database.

Local runtime evidence exists for the implemented native slices under [scaffold validation](scaffold-validation.md) and [temporal validation](temporal-core.md). The full release gates below remain open; no full ICS/external-client compatibility or production worker-recovery claim is made.

- [x] Record local SDK pins, executable setup/check instructions and passing scoped unit/database/two-host/Flutter evidence through ADR 0056. This is the current baseline, not complete FR/NFR acceptance.
- [x] Verify the connected Flutter browser target against independently started hosts and fresh synthetic storage with the corrected timeout. The browser-only check covers the connected invitation and live-reminder journeys.
- [x] A clean checkout starts the pinned Serverpod/Flutter host with fresh migrations, synthetic host identities/resources and verified setup. Demonstrate calendars, recurring tasks/events, scheduling, rules/search, secret feeds and connected Flutter notifications through generated clients.
- [x] Run the complete local repository suite on the Serverpod 4.2.0 runtime tree, including strict two-host feed checks on native and I/O HTTP adapters. [Pinned validation](serverpod-4.2-upgrade.md)
- [ ] Gather evidence for FR-01 through FR-31 and NFR-01 through NFR-15, including authorization, stale revisions, restart/rollback, protocol/negative fixtures, cache isolation and alarm/mail crash recovery. Automated real-host/Flutter journeys and multiple-active-instance failure/recovery checks are required; feed-subset compatibility and connected notification example evidence remain independent release checks.
- [x] Index the available evidence and remaining acceptance checks for all first-release requirements. [First-release evidence](first-release-evidence.md)
- [x] Prepare package-level licenses, descriptions, READMEs and changelogs for the eight reusable packages at 0.1.0. See the [package release record](first-version-packaging.md).
- [x] Rehearse all eight package archives on the Serverpod 4.2.0 baseline with staged sibling dependencies and verify that the server archives include migration files. [Archive rehearsal](first-version-packaging.md#serverpod-420-archive-rehearsal)
- [ ] Record versions, directions, fixtures, known gaps, operational limits and best-effort delivery/refresh/downloaded-copy limitations. Finish publication dry runs in dependency order after package availability and version constraints are verified. Publication is a separate decision. Reuse existing local native evidence and supply the missing protocol, worker/recovery, CI and external-client evidence.

## Later scope

VTODO iTIP/inbound-outbound scheduling mail, CalDAV/CalDAV scheduling, general upstream synchronization, arbitrary custom zones, standalone VFREEBUSY import, VJOURNAL, proximity/geofencing, arbitrary audio/email alarm actions and an independently reusable Flutter UI package remain deferred or outside the selected first-release contract. Exact exclusions follow the RFC tables. Native recurring tasks, time-based alarms and the reusable notification module/connected streaming example remain first-release work.

## First calendar CRUD increment

The first name/settings/association slice is implemented under [ADR 0049](adr/0049-first-calendar-crud-implementation.md), with generated module/host migrations and replaceable host policy. Duplicate labels, private demo scopes and the basic-batch boundary are maintainer-confirmed. [The implementation guide](calendar-crud-implementation.md) records concrete API/storage/limits and remaining work. Broader persistence/authorization checks above remain open for remaining event lifecycle/metadata, task/rule/feed/worker families, production coordinated policy and retention/cleanup. Descriptions/colors and scoped protocol metadata editing are now implemented under ADRs 0050–0052 below; no availability calculation or interoperability is claimed by storing a fallback/subject link.

## Native presentation and protocol text increment

[ADR 0050](adr/0050-calendar-presentation-and-protocol-text.md) records maintainer-confirmed separation of native/protocol values, RGB versus CSS3 colors, preserved multiline native descriptions with a 16,384-code-point cap, and a first NAME/DESCRIPTION/COLOR editing batch. [The implementation guide](calendar-metadata.md) distinguishes scoped native editing/storage from pending parsing/export/feed publication. Native URLs, categories, images and refresh hints are implemented in the ADR 0051 increment below; source/property-parameter preservation and wire support remain pending.

## Links, categories, images and refresh increment

The maintainer selected HTTP/HTTPS links without user information, exact case-sensitive category text matching with optional language tags, and positive unit-preserving refresh hints with a one-year editing cap. [ADR 0051](adr/0051-calendar-links-categories-images-refresh.md) defines the cap as 365-day equivalent and keeps schema/limit/query mechanics under review. [The guide](calendar-links-and-categories.md) records this limited native FR-02/08/24 increment, including group-authorized category filtering, no link/image fetching or polling and pending parser/export/feed work.

## Native calendar protocol identity/time increment

The maintainer confirmed separate generated native calendar protocol UIDs and automatic whole-second UTC modification time for calendar metadata/settings/association changes. [ADR 0052](adr/0052-calendar-protocol-identity-and-revision-time.md) and [the guide](calendar-protocol-identity.md) describe read-only independent disclosure, shared database time, stable UID/backfilled upgrades and unchanged minimal deletion markers. This limited FR-02/08/24 increment does not implement imported-source identity, full VCALENDAR change tracking or feed validators; event/task and publication changes require separate handling.

## First native event increment

The maintainer selected non-recurring CRUD first, optional/empty summary with an example-only placeholder, separate cancellation/content deletion and separate lifecycle permission. [ADR 0053](adr/0053-first-native-single-events.md) and [the guide](native-single-events.md) describe this scoped FR-03/04/08/27 implementation, typed core timing, actual parent/event host context, bounded authorized lists, transactional revisions and minimal deletion markers. Recurrence definitions and previews now extend this slice under ADR 0054 below; individual/future occurrence edits, full metadata, free/busy, scheduling, alarms and ICS/feed interoperability remain pending; event changes do not update the parent calendar's metadata time.

## Native event recurrence increment, 2026-10-21

The maintainer selected recurrence storage/bounded API and example previews first, preserving and validating explicit inclusion/exclusion dates during pattern replacement. [ADR 0054](adr/0054-native-event-recurrence-and-previews.md) and [the native guide](native-event-recurrence.md) describe the FR-03/04/08 increment: DATE/UTC/named-zone definitions, sorted filters/dates, actual parent/event/query policy context, separate preview authority/timing disclosure and complete-or-failure overlap queries. Individual/future occurrence editing, cross-event chronological queries and complete availability, ICS/feed and external-client interoperability remain pending. Existing temporal/ISO/WKST/profile guards remain unchanged. This updates earlier statements that all recurring event persistence remains pending; it does not complete recurrence edit lifecycle or the first release.

## Native occurrence timing increment, 2026-10-21

[ADR 0055](adr/0055-native-occurrence-timing-edits.md) and [the guide](native-occurrence-timing.md) cover the accepted timing-only batch: dedicated single/future timing actions, single cancellation/restoration preserving prior timing, orphan-rejecting master edits and deferred future cancellation. The service uses separate nullable override storage, actual immutable host context, transactional event revisions and effective previews. Per-occurrence content and future cancellation remain pending; availability follows next. The validation record distinguishes focused tests from the broader completed-batch checks.

## First per-calendar free/busy increment, 2026-10-21

[ADR 0056](adr/0056-first-calendar-free-busy.md) and [the guide](calendar-free-busy.md) record the accepted partial availability order and tentative policy. The native service evaluates effective event/occurrence timing, calendar-zone DATE occupancy and saved fallback under independent busy authority, returning only complete partitions or unknown/failure without partial free time. Working-hours rules, host-selected contributors/common-free search, protocol output and exclusive reservation remain open; storing those future rule definitions must not bypass their integration here.

## Availability wire metadata increment, 2026-10-22

[Availability wire publication metadata](icalendar-availability-metadata.md) under [ADR 0070](adr/0070-availability-wire-metadata.md) now validates and preserves organizer, legal URL/class, repeated category/comment/contact groups and bounded trusted private extensions. This supersedes earlier pending/rejection wording only for this pure adapter slice. CONTACT remains source-only; authenticated database import/export, current host approval and feeds remain pending. The next selected import increment is create-only, rejecting existing protocol UIDs; updates/reconciliation remain separate.


## Event storage prerequisite, 2026-10-23

[ADR 0079](adr/0079-source-preserving-event-storage.md) and [the storage guide](event-storage.md) extend native events with stored PERIOD additions, retained text annotations, source property presence, independent component versions and a private baseline representation. Native edits, previews and occupied-time calculations use the retained values. Source conversion is pure and grants no authority; create-only VEVENT import now follows under ADR 0080; event export, source updates, feeds and scheduling remain pending. ADR 0080 now implements the selected create-only import. Current-state event export is the next recommended area.


## Event import increment, 2026-10-23

[ADR 0080](adr/0080-authenticated-create-only-event-import.md) implements the [create-only event endpoint](event-import.md#implemented-create-only-operation), preserving supported source state and private baselines under independent full-batch authority. Two-host UID/delete races and the Flutter import workflow are scoped integration gates. Event export/replacement, richer content, scheduling, feeds, tasks and alarm execution remain pending.


## Event export increment, 2026-10-23

[ADR 0082](adr/0082-authenticated-current-event-export.md) implements the confirmed explicit complete-series export boundary and the selected cancellation-restoration rejection. Read-only current-state output rechecks complete authority after serialization and excludes historical baselines. Native tasks and their progress/assignment/recurrence contracts are the next recommended major area; source replacement remains a separate reconciliation increment.

## Source-preserving task storage increment, 2026-10-23

[The storage guide](task-source-storage.md) records the ADR 0098 current source metadata/component-version and private-baseline prerequisite. Source values remain read-only, inert and unarmed; assignment-only edits keep protocol versions unchanged and occurrence progress versions its own component. Native projections must agree with source state, and incompatible edits reject. This supersedes the immediately preceding storage-pending/proposal notes only for the scoped storage increment; task import/export, native metadata editors, alarm runtime and external-client evidence remain separate.

## Create-only task import increment, 2026-10-23

[ADR 0099](adr/0099-authenticated-create-only-task-import.md) and [the import guide](task-import.md#implemented-create-only-operation) add atomic task ingestion with independent import/create/progress authority, complete final source proposals, destination UID conflicts and private baselines. Native assignments/history/activation are never inferred. This closes only the create-only import slice of task interchange; export and source reconciliation remain separate.

## Explicit task source replacement, 2026-10-24

Implemented [revision-matched task source replacements](task-source-replacement.md) under ADR 0104: exact selection, current import baseline/local-conflict checks, preserved assignments/history, independent permissions, equal/lower master SEQUENCE policy and true no-ops. Broader adoption/overwrite and synchronization remain open.

## Selected event occurrence content, 2026-10-24

ADR 0106 implements the confirmed selected-field/anchor-local policy with timing inheritance and explicit lossy-export rejection. Focused and broader phase checks, the corrected full two-host/Flutter rerun and release web build have passed; see the validation record for the initial browser deadline failure and affected reruns. The draft stack still requires review/merge.

## Read-only event source metadata, 2026-10-24

ADR 0107 follows the confirmed source-first/read-source/bounded occurrence choices. Wire/module/database checks cover persistence, privacy, matching, limits, retained source state, export and replacement; actual broader results are recorded in the validation record. Native metadata editors, other event profiles, feeds, scheduling and alarm runtime remain open.

## Inert event source participants, 2026-10-24

The confirmed task-style source-only choice now extends VEVENT under ADR 0108. Focused adapter, module and database checks cover data preservation, disclosure, validation, native retention and atomic rejection; the validation record tracks broader checks. Native participants, remaining source references/alarms, scheduling and runtime remain open.

## Inert event source references, 2026-10-24

ADR 0109 implements the confirmed task-style source policy, with no resolution, fetching or authority. Focused wire/module/database checks validate preservation, privacy, limits, occurrence matching, replacement/no-op and atomic rejection; broader results belong in the validation record. A narrow parameter-free participant baseline decoding correction preserves existing canonical v2 bytes. Native graph/file editors, extended profiles, alarm execution, feeds and scheduling remain open.


## Unarmed event source alarm increment, 2026-10-24

- [x] Preserve bounded VEVENT DISPLAY triggers, repeats, UID/ACKNOWLEDGED and sibling snoozes through wire, private storage, import/export/replacement and the example under [ADR 0110](adr/0110-unarmed-event-source-alarms.md). See [the guide](event-source-alarms.md) and [actual validation](scaffold-validation.md).
- [x] Implement native personal definitions/editors, explicit master timing adoption, separate arming, private actions and durable planning/delivery for the supported alarm profile. [Alarm definitions](native-personal-alarms.md) · [Adoption](imported-alarm-adoption.md) · [Planning](durable-alarm-planning.md) · [Actions](native-alarm-actions.md) · [Delivery](reusable-notification-delivery.md)

ADR 0111 introduced host-resolved personal recipients and required a named zone and midnight anchor for DATE-relative definitions. ADRs 0112–0115 extended that design with native planning and delivery, private actions and explicit timing-only adoption.


## Native personal definition increment, 2026-10-24

- [x] Implement host-resolved personal event/task timing definitions, bounded private CRUD, explicit DATE midnight zone settings and example editors under [ADR 0111](adr/0111-native-personal-alarm-definitions.md). Shared edits never depend on private alarm consent; deleted parents scrub definitions transactionally. See [the current limits](native-personal-alarms.md).
- [x] Implement bounded occurrence planning, arming, expiry/missed behavior, private actions, durable delivery and the connected Flutter example. [Planning](durable-alarm-planning.md) · [Actions](native-alarm-actions.md) · [Delivery](reusable-notification-delivery.md)

ADR 0111 established the definition/editor increment. The later batches below document the bounded worker policy, notification integration and recovery evidence.


## Confirmed alarm execution contract

[ADR 0112](adr/0112-bounded-durable-alarm-planning.md) records separate arm/disarm authority, complete 30-day coverage within the default 1,000-firing budget, configurable late grace, source lifecycle suppression and latest-eligible recovery. The three worker tables and separate 30-day terminal/action retention boundary were approved on 2026-10-25. Persistent acknowledgement and seven-day replacement snooze policies are confirmed, while their native command APIs remain a later increment. The scoped implementation and remaining gates follow below.

## Durable native planner batch, 2026-10-25

- [x] Pure UTC/DATE/zoned trigger calculations and complete candidate-plan validation.
- [x] Approved worker tables, additive migrations, explicit arming/private planning status and transactional invalidation/cleanup under [ADR 0112](adr/0112-bounded-durable-alarm-planning.md).
- [x] Complete rolling window, expiry/coalescing, guarded stable-ID handoff, separate terminal/action retention and example maintenance wake-ups; see [the bounded contract](durable-alarm-planning.md).
- [x] Finish batch validation, including independent-process recovery, full check phases and generated-client/Flutter journeys; see [actual outcomes and corrected/resumed runs](scaffold-validation.md).
- [x] Add native acknowledgement/dismiss/reset/snooze and private activity under ADR 0113.
- [x] Add the scoped reusable notification delivery module and connected Flutter streaming under ADR 0114. Adoption/private export, richer actions and provider integrations remain separate.

ADR 0114 connects the scoped native planner to durable live recovery and Redis/Flutter streaming. ADR 0115 adds explicit timing-only adoption. Broader alarm profiles remain under [Alarms and push](#alarms-and-push).

## Native alarm-action contract, 2026-10-25

- [x] Confirm snooze requires a due/accepted firing; reset restores future eligibility only and cancels pending snooze.
- [x] Review the concrete additive action/cursor model proposal in [ADR 0113](adr/0113-native-alarm-actions.md).
- [x] Implement private acknowledgement/dismiss/reset/snooze APIs, activity pagination and example controls after model approval.
- [x] Complete broader batch validation; publish the native action batch as a draft for review.

The action APIs have scoped implementation and focused validation. The next batch connects delivery and streaming.

## Previous completed batch: reusable notification delivery

[ADR 0114](adr/0114-reusable-notification-delivery.md) records the approved live profile, three tables and defaults. Durable idempotent acceptance, fenced publication/recovery authority and the example Redis/Flutter path are implemented together. Independent-process, source-authorization, reconnect, connected Flutter and full batch checks passed locally; consult the validation guide for exact evidence. ADR 0115 subsequently added the timing-only adoption profile.


## Reusable live notification increment, 2026-10-25

[ADR 0114](adr/0114-reusable-notification-delivery.md) approves the generic three-table storage/defaults and live-reminder profile. The [delivery guide](reusable-notification-delivery.md) describes durable idempotent acceptance, fenced retry/publication, fresh authorized source projection and the example Redis/Flutter streaming path. This supersedes earlier unconnected-delivery/scaffold-only wording for this scoped increment; the full local batch checks passed, with actual evidence recorded in the validation guide. Imported alarms remain unarmed; provider delivery, adoption and the remaining first-release requirements stay separate.


## Timing-only source alarm adoption, 2026-10-25

[ADR 0115](adr/0115-timing-only-source-alarm-adoption.md) implements [explicit master-timing copying](imported-alarm-adoption.md) into new unarmed personal definitions, using current authorized item text. It reuses existing storage without a migration and enforces source-read/adopt/create rights, actual parent revisions and trusted recipients. This supersedes earlier adoption-pending wording only for this bounded flow. Source text/UID/acknowledgement/snooze state stays inert; broader profiles, private exports and release gates remain separate. Full local batch validation passed; see the validation record for exact evidence.

## Current batch: optional event subscriptions

The first [event-feed module](http-event-feeds.md) under ADR 0116 is implemented in scope and undergoing final batch validation. Focused VM/database/two-host/browser evidence does not close external client, production infrastructure, scheduling or the other remaining first-release gates.


## Native organizer cancellation increment

The maintainer explicitly approved [ADR 0123](adr/0123-explicit-native-organizer-cancellation.md). [The implementation](native-organizer-scheduling.md#explicit-cancellation-and-reopening) adds non-recurring Cancel and notify using the last published snapshot, preserved local drafts, distinct native/outgoing authorization context and existing bounded delivery storage. Explicit reopening publishes a newer REQUEST; local reopen sends nothing. See validation for focused and broader evidence. Recurring scheduling, recipient changes, binding deletion, manual resend, inbound reconciliation and real mail remain separate.


## Recurring organizer master increment

The maintainer approved [ADR 0124](adr/0124-recurring-organizer-masters.md). [The implementation](native-organizer-scheduling.md#recurring-masters) adds recurring-master REQUEST and whole-series CANCEL using existing patterns and delivery storage. Native local exceptions remain editable and are preserved on cancellation; new REQUEST publication rejects stored occurrence components until its separate profile. Bound mode conversions remain blocked while local edits within recurring mode are allowed. See validation for actual results. Complete occurrence/instance/range scheduling, participant changes, inbound reconciliation and mail remain first-release work.


## Next occurrence scheduling design question

[ADR 0125](adr/0125-scheduling-occurrence-field-projection.md) approves materializing missing required inherited SUMMARY/organizer/attendee values only in outgoing occurrence REQUESTs. Its pure helper preserves source immutability; native inheritance and ordinary canonical export retain their current behavior. Accepted ADR 0126 extends this prerequisite with the scoped durable bundle below; remote reset/instance cancellation remain open.

The maintainer approved the complete [ADR 0126](adr/0126-independent-occurrence-publication-versions.md) batch. Scoped complete REQUEST bundles now reuse existing columns with bounded versioned checkpoints, independent outgoing occurrence versions and explicit complete-message host approval. Published identity removal/retargeting rejects until reset is designed; whole-series cancellation/reopening retains and advances the required version ledger. Native source versions and inheritance remain separate. See validation for actual evidence; instance reset/CANCEL, broader lifecycle/participant workflows, inbound reconciliation and mail remain required.

Accepted [ADR 0127](adr/0127-retained-occurrence-reset-projections.md) now adds v3 private checkpoints and bounded retained-original reset projections. Single/future timing/text can follow the native series again while outgoing current values remain explicit; native source versions/inheritance and ordinary export stay unchanged. Optional-text clearing and cancellation/cleanup/reopening preserve the independent ledger. Original membership/kind changes, first unrepresentable content-only publication and individual cancellation remain guarded. See validation for actual results; instance CANCEL, broader lifecycle/inbound/mail and external-client evidence remain separate.

Accepted [ADR 0128](adr/0128-explicit-single-occurrence-cancellation.md) now implements historical instance cancellation: one minimal detached CANCEL, preserved drafts, native mutation only for an exact current match, terminal-prior-delivery gating, independent outgoing versions and self-contained v4 state in existing columns. Generated request/status/host context and example journeys are included. Next are separately reviewed individual restoration and broader lifecycle/reconciliation; range cancellation, concurrent partial coordination, mail and release evidence remain open.

Accepted [ADR 0129](adr/0129-explicit-occurrence-restoration.md) now implements explicit published-value individual restoration with preserved drafts, native flag removal only, dedicated authority and terminal-prior-delivery gating. V5 state retains active/restored/cancelled versions separately through pruning and safe complete REQUEST transitions; unchanged masters keep their own versions. Next are separately reviewed cancelled-master reopening with remaining individual cancellations and broader publication coordination. Range, recipient/lifecycle, inbound/mail and release requirements remain open.

## Retained-cancellation reopening

Accepted ADR 0130 adds the separate published-value reopening action, publication-only exclusion masks and complete master-updating restoration. Newer native drafts remain local; ordinary complete publication stays guarded while cancellations remain. Next are broader lifecycle/participant coordination, inbound reconciliation, RFC 6047 transport and release evidence. See [ADR 0130](adr/0130-preserved-cancellations-reopening.md).

## Authenticated attendee replies

Accepted ADR 0131 now adds the scoped non-recurring organizer-side attendee REPLY implementation: trusted host ingress, atomic private source/receipt/response state, protected review and synthetic examples. Broader batch validation is recorded separately. Recurring-master replies now follow under ADR 0132. Next are instance/range reply reconciliation and attendee-side incoming invitations, followed by remaining inbound methods, RFC 6047 transport and release evidence. See [the reply guide](authenticated-attendee-replies.md) and [ADR 0131](adr/0131-first-authenticated-attendee-replies.md).

## Recurring master replies

Accepted [ADR 0132](adr/0132-recurring-master-attendee-replies.md) extends trusted organizer-side REPLY to recurring masters. The runtime resolves the actual master from validated self-contained publication evidence, including partial messages and v6 exclusion masks; it preserves private native drafts, complete host context and source distinctions. Responses describe the whole series, never inferred instance acceptance. Master-changing commits update source inactivity atomically; unchanged master versions retain ordering across occurrence publications. Existing tables/caps are reused with no migration. Generated views add `recurring`; trusted adapters receive the complete published message, selected master and carrier kind. Validation evidence is recorded separately. Instance/range replies, other inbound methods and mail remain required separate work.

## Single-instance replies

Accepted [ADR 0133](adr/0133-single-instance-attendee-replies.md) adds scoped trusted single-instance replies to any validated published original, with effective single/range/master versions and separate target response state. Existing reply tables gain source targetKey/originalStart/targetBasisKey and response targetKey, with a meeting/attendee/target uniqueness index. Legacy rows default to master; an explicit newer Save and notify upgrades legacy publication version profiles. New outgoing components cannot reuse earlier effective versions, range applicability changes advance affected versions, and native inheritance/source versions stay separate. Host contexts identify the exact original, selected component and effective occurrence; no source identity grants authority. Instance queries and private source review remain independently authorized. RANGE replies, broader inbound methods and mail remain separate. Validation evidence is recorded separately.

## Event descriptive fields

- [x] Implement accepted ADR 0134 native event priority, exact coordinates and grouped resource labels across metadata editing/disclosure, ordinary VEVENT interchange, source replacements, outgoing versions, feeds and the Flutter example. Batch validation is recorded separately.
- [ ] Continue remaining native/source property profiles and authenticated invitation reconciliation; RANGE replies, mail and release/interoperability work remain required.

## Native item text/link metadata

- [x] Implement accepted ADR 0135 selected-field event/task text/link metadata editing, independent disclosure, source/version preservation, event feed integration and Flutter editors, including the approved row-backed native task-state refinement. Validation is recorded separately.
- [x] Implement privacy-safe event/task master-category search under ADR 0136.
- [ ] Continue remaining participant/file/relationship/inbound profiles; CONTACT remains import-only.

## Event/task category search

- [x] Review [ADR 0136](adr/0136-authorized-item-category-search.md): exact master categories, categories disclosure, immutable query context and criteria-bound cursor reuse.
- [x] Implement accepted event/task master-category filters and Flutter Apply/Clear.
- [x] Complete feature-batch privacy/budget/cursor, real two-host/Flutter and broader checks in documented phases before one code commit.

The bounded query implementation is now present; validation is recorded separately. Remaining participant/relationship/file/inbound/mail and release gates retain their existing scope.

## Incoming invitation review

- [x] Confirm review before adding a new authenticated non-recurring invitation; receipt alone books nothing and sends no reply.
- [x] Review [ADR 0137](adr/0137-trusted-invitation-intake-and-review.md): trusted intake, private summary/source review, dismissal, three tables, ordering/idempotency and bounded retention.
- [x] Implement the approved intake/private-review batch and synthetic-only example.
- [x] Complete its focused/fresh-upgrade/two-host/process-loss/client/Flutter and broader batch checks before one code commit.
- [x] Complete the scoped adoption validation below; explicit existing-meeting updates follow under ADR 0139.
- [x] Add scoped participation, recurring invitation and cancellation correlation follow-ups. Remaining transport and interoperability are tracked under [Scheduling](#scheduling) and [Release evidence](#release-evidence). [Recurring invitations](recurring-master-invitations.md) · [Cancellation review](invitation-cancellation-review.md) · [Grouped range replies](atomic-finite-suffix-reply-intake.md)

The approved review queue is calendar scheduling state, separate from the reusable notification module; it does not add a persistent notification inbox. The scoped implementation now exists; validation is recorded separately.


## Explicit invitation calendar addition

- [x] Confirm one linked event in one explicitly chosen calendar per recipient invitation, with stable retries.
- [x] Review [ADR 0138](adr/0138-explicit-single-event-invitation-adoption.md): binding storage, atomic adoption, authority, retention and deletion/retry boundaries.
- [x] Implement the approved atomic adoption/storage/API/Flutter batch.
- [x] Complete focused and broader batch validation in recorded phases before one implementation commit.

Accepted [ADR 0138](adr/0138-explicit-single-event-invitation-adoption.md) implements explicit Add to calendar with one private stable-link table, atomic imported-origin event/link/review writes, independent source/create/import/link authority and retained retry checks. The maintainer approved the complete model/API/retention batch on 2026-10-29. See [the scoped guide](invitation-calendar-adoption.md) and the separate batch validation record. Adding a local copy sends no participation reply and grants no organizer authority; existing-meeting reconciliation remains separate.


## Explicit linked invitation updates

- [x] Confirm explicit Apply update and rejection of local content conflicts.
- [x] Review [ADR 0139](adr/0139-explicit-linked-invitation-updates.md): accepted-source checkpoint, atomic writes, authority, ordering and latest-result retry boundary.
- [x] Implement the approved checkpoint/API/Flutter update batch.
- [x] Complete focused and broader validation before one implementation commit.

Accepted [ADR 0139](adr/0139-explicit-linked-invitation-updates.md) implements explicit conflict-protected application of newer linked non-recurring REQUEST sources. One private checkpoint tracks current acceptance and the latest retry result, while the creation receipt stays unchanged. See [the scope, permissions and retry limits](linked-invitation-updates.md) and separate batch validation. Receipt remains review-only; local changes reject replacement and no participation reply is sent.


## Incoming cancellation review

- [x] Review [ADR 0140](adr/0140-trusted-cancellation-intake-and-review.md): bounded whole-meeting intake, source kind, correlation, authority and accepted-version ordering.
- [x] Implement approved cancellation intake/private review with generated source-kind migration and protected views.
- [x] Validate independent-host races/loss, populated upgrades, retained REQUEST retries and Flutter review/dismissal before one batch commit.
- [x] Separately review explicit cancellation application and later reopening under ADR 0141; no native mutation or participation response follows from intake itself.

Accepted [ADR 0140](adr/0140-trusted-cancellation-intake-and-review.md) adds scoped trusted non-recurring whole-meeting CANCEL intake/private review, current source-kind storage/DTOs, independent cancellation authority and known-correlation/accepted-version ordering. Receipt leaves native events, baselines/checkpoints, personal alarms and outbound intent unchanged. See [the supported profile and limits](invitation-cancellation-review.md) and separate batch validation; explicit application/reopening follows under accepted ADR 0141 below; attendee removal, recurring intake and mail remain separate.

The maintainer confirmed that the next explicit Apply cancellation design must require a clean accepted-source baseline and reject local content changes. The complete checkpoint/API/projection mechanics were subsequently approved under ADR 0141; see the implementation and validation checklist below.


## Explicit incoming cancellation application

- [x] Confirm clean-baseline-only application; local content changes reject.
- [x] Review [ADR 0141](adr/0141-explicit-linked-cancellation-application.md): explicit status/version projection, checkpoint kind, authority/retries and later REQUEST reopening.
- [x] Implement the approved action/model/API/Flutter batch.
- [x] Complete focused and broader validation before one implementation commit.

Accepted [ADR 0141](adr/0141-explicit-linked-cancellation-application.md) adds explicit clean-baseline cancellation application and later explicit newer REQUEST reopening. The existing checkpoint/latest result now records accepted kind, with legacy REQUEST digests preserved and cancellation actions separated. See [the projection, permissions and retry limits](linked-invitation-cancellation.md) and separate batch validation. Receipt still changes nothing; local changes reject and no participation message is sent.


## Decoded iMIP calendar-part prerequisite

- [x] Review [ADR 0142](adr/0142-pure-decoded-imip-calendar-parts.md): pure carrier, method/component/charset checks, bounded mailbox subset, protection rejection and limits.
- [x] Implement the approved pure profile.
- [x] Complete pure batch validation before one implementation commit.
- [x] Select/evaluate host MIME composition and bounded extraction under ADRs 0143/0144.
- [ ] Separately complete verified provider integration, wider message handling and trusted ingress before external mail evidence.

This scoped pure prerequisite does not complete the RFC 6047 mail requirement or imply authority from parsed addresses. Existing event/free-busy iTIP payloads remain independent of mail binding. No real sending is authorized.


## Synthetic outbound MIME composition

- [x] Inspect published MIME candidates and run an isolated public-API/byte-preservation probe; this does not select a workspace dependency.
- [x] Review [ADR 0143](adr/0143-synthetic-host-outbound-imip-composition.md): example-host-only dependency, deterministic bounded MIME and recording.
- [x] Implement the approved synthetic composition batch.
- [x] Complete focused and broader host batch validation before one implementation commit.
- [x] Complete the scoped inbound MIME ambiguity/protection and flat multipart prerequisite under ADR 0144.
- [ ] Separately complete trusted delivery/ingress, remaining scheduling lifecycle and external-client evidence.

No real sending or complete mail conformance follows from this synthetic batch.


## Bounded raw iMIP MIME extraction

- [x] Inspect nonrecursive binary framing/duplicate retention and run isolated single/flat multipart byte-preservation probes.
- [x] Review [ADR 0144](adr/0144-bounded-host-raw-imip-mime.md): raw ambiguity/protection, shapes, transfer semantics and fixed budgets.
- [x] Implement the approved extraction group.
- [x] Complete focused/broader batch validation before one code commit.
- [x] Add the scoped explicit native invitation/reply bridge under ADR 0145.
- [ ] Separately complete verified provider ingress and real transport, remaining MIME/participant lifecycle and interoperability.

This scoped extraction group grants no authority, applies no native state and sends no mail.


## Host MIME native-ingress prerequisite

- [x] Review [ADR 0145](adr/0145-host-mime-native-ingress.md): explicit invitation/reply wrappers, existing host trust, exact bytes and native receipt boundaries.
- [x] Implement the explicitly approved host wrappers, synthetic example and native process-probe integration.
- [x] Complete route/auth/limit/retry, two-host/process-loss, Flutter and broader batch checks before one code commit.

The raw MIME/parser and explicit-wrapper boundaries do not establish production provider trust. The scoped native bridge is implemented; complete provider ingress, real transport and remaining scheduling/mail/release requirements retain their existing scope. See [the guide](host-imip-ingress.md).


## Private attendee response sending

- [x] Confirm response actions are separate from Add to calendar/Apply; declining requires no event.
- [x] Review [ADR 0146](adr/0146-explicit-private-attendee-responses.md): minimal non-recurring REPLY, explicit authority, three private tables, clocks/retries/source pins and bounded synthetic delivery.
- [x] Implement the explicitly approved non-recurring response API/storage, worker, synthetic MIME and Flutter controls.
- [x] Validate privacy, atomicity, ordering/retention, fresh/populated upgrades, independent workers/loss, generated clients, Flutter and complete batch checks before one code commit.

The maintainer explicitly approved the complete contract. See [the scoped guide](private-attendee-responses.md). Recurring attendee sending, wider scheduling/provider work and external interoperability retain their existing required scope.

## Calendar-wide occurrence query batch

Accepted [ADR 0147](adr/0147-bounded-calendar-occurrence-queries.md) implements the scoped FR-04 increment: one-calendar occurrence pages, mandatory timing/state plus optional text, cancellation-aware projections, deterministic ordering and one nullable private cursor JSON field. See [the implementation guide](calendar-occurrence-queries.md). Full batch validation is recorded separately.

- [x] Review the complete query/authorization/overlap/cancellation, limits and cursor-storage contract.
- [x] Implement the approved API/storage/host integration, generated clients and the example view.
- [x] Validate boundary/privacy/cursor/budget cases, fresh/populated upgrades, two hosts and Flutter, then complete batch checks before one code commit.

The original release scope remains; this native detail query does not establish availability or complete the remaining scheduling/interoperability/release gates.


## Recurring-master recipient workflow

Accepted [ADR 0148](adr/0148-recurring-master-invitation-workflow.md) follows completed occurrence-query PR #124 and groups the [recurring-master recipient path](recurring-master-invitations.md) before instance/range reconciliation. The maintainer approved the complete workflow and private mode field on 2026-10-30. The scoped implementation and complete batch checks are complete; evidence is recorded separately.

- [x] Review the complete recurring-master intake/adoption/update/cancellation/response contract, immutable mode and additive storage.
- [x] Implement the approved group with generated clients/migration and explicit whole-series Flutter controls.
- [x] Run focused temporal/privacy/conflict/retry tests during development, then fresh/populated upgrades, two-host/process-loss, complete Flutter and full batch checks before one implementation commit.

This increment leaves detached/bundled exceptions, instance/range recipient reconciliation, delegation, other methods and real transport in the original remaining scope.


## Single-instance recipient intake/review

Accepted [ADR 0149](adr/0149-trusted-single-instance-invitation-review.md) follows recurring-master implementation PR #126 and CI wiring PR #127. The first slice separates private original targets and validates a known series at receipt; native instance application/responses follow separately. Existing master workflows stay independent.

- [x] Review known-series admission, private typed target retention, target/index refinement, authority and master-action guards.
- [x] Implement the approved review-only storage/API/host/MIME/Flutter batch.
- [x] Verify target/privacy/version/retry and populated upgrade boundaries, two hosts/process loss and complete grouped checks before one implementation commit.

This scoped implementation retains the original remaining instance/range reconciliation and response requirements; receipt alone never changes calendars or participation. See the [review guide](single-instance-invitation-review.md) and separate complete-batch evidence.


## Pure occurrence-application projection

Completed ADR 0149 implementation is in PR #129. The maintainer confirmed whole-series clean-baseline protection for later explicit occurrence writes. Accepted [ADR 0150](adr/0150-pure-instance-invitation-projection.md) validates faithful pure projection before reviewing durable target-checkpoint storage.

- [x] Review selected REQUEST replacement and CANCEL retain/reject rules, source/canonical separation and bounded pure result.
- [x] Implement the approved [pure projection](instance-invitation-projection.md), with focused VM tests and broader package/database checks recorded separately.
- [x] Review and implement scoped durable application/checkpoints and retry/retention under ADR 0151; master-update composition remains a following contract.

Instance mutation/replies and RANGE remain original-scope requirements; this prerequisite alone completes none of those runtime paths.

## Explicit occurrence application

Completed ADR 0150 implementation is in PR #131. Accepted [ADR 0151](adr/0151-explicit-single-instance-invitation-application.md) groups the approved durable batch; the clean entire-series rule is enforced.

- [x] Review one private acceptance table, independent target versions, bounded active source retention/quotas, latest-only per-link retries and explicit master-composition guard.
- [x] Implement approved transactional preview/apply, generated migrations/clients, independent authority and Flutter controls.
- [x] Verify focused boundaries, fresh/populated upgrades, actual two-host/process-loss recovery and complete batch checks before one implementation commit.
- [x] Add reviewed master/instance composition under ADR 0152 below; instance responses and RANGE reconciliation remain incomplete.

## Master application with accepted occurrences

Completed ADR 0151 implementation is in PR #133. The maintainer confirmed preservation of accepted occurrences and rejection of orphaning master changes. Accepted [ADR 0152](adr/0152-master-invitation-application-with-accepted-occurrences.md) implements the scoped composition batch; see [the guide](master-invitation-occurrence-composition.md) and actual validation record.

- [x] Confirm preserve/reject-orphan product policy.
- [x] Review existing-table JSON v2/master-layer separation, command revision fencing, composition authority, preserved historical retries and conservative whole-cancellation floor.
- [x] Implement approved master REQUEST/CANCEL/reopening composition and clients/Flutter; actual two-host/loss and complete batch checks passed and are recorded in validation.
- [x] Add selected-instance responses, authorized ordinary recurring original selection and bounded finite-suffix REPLY handling. [Ordinary original responses](durable-recurring-occurrence-responses.md) · [Finite-suffix responses](finite-suffix-attendee-replies.md)

## Selected-instance attendee responses

Completed ADR 0152 implementation is in PR #135. Accepted [ADR 0153](adr/0153-explicit-single-instance-attendee-responses.md) implements the scoped recipient response increment; calendar actions remain independent.

- [x] Inspect existing response service/worker/tables, known-series resolver, host/MIME/Flutter and primary RFC 5546 instance REPLY rules.
- [x] Review selected-notice admission, exact target/version projection, known-series lifecycle checks, separate authority, reused storage and protected view/host refinements.
- [x] Implement approved native/worker/MIME/client/Flutter behavior; focused and complete batch checks passed across the documented full run and browser/build continuation.
- [ ] Extend original selection and RANGE participation beyond the ordinary recurring and bounded finite-suffix profiles. Wider delegation, reconciliation and real mail remain under [Scheduling](#scheduling).

## Trusted range invitation review

Completed selected-instance response implementation is in PR #137; local batch checks passed and hosted CI is a separate result. Accepted [ADR 0154](adr/0154-trusted-range-invitation-review.md) is the next bounded prerequisite for original-scope range reconciliation.

- [x] Inspect existing intake/target/source/receipt, known-series, MIME, response and application boundaries plus primary RFC range rules.
- [x] Obtain explicit review of target separation, source-kind/view changes, receive authority and guarded review-only behavior.
- [x] Implement scoped trusted range intake/private review, source binding, every master/single action guard, synthetic MIME, generated clients and Flutter.
- [x] Complete focused and broader batch validation before one implementation commit; the broader aggregate run and final-source focused continuation passed and are recorded separately.
- [x] Review and implement the separately authorized range application, cancellation, restore-only and bounded participation slices. [Application](range-invitation-application.md) · [Cancellation and restoration](bounded-source-range-cycles.md) · [Participation](atomic-finite-suffix-reply-intake.md)

## Pure range REQUEST projection

Completed range-review implementation is in PR #139. Accepted [ADR 0155](adr/0155-pure-range-invitation-projection.md) is the next prerequisite for faithful range application.

- [x] Inspect source/core future projection, explicit singles/later ranges, independent versions and primary RFC original-range rules.
- [x] Obtain review of the pure helper, selected-anchor collision/replacement, bounded anchor-content profile and work/slot limits.
- [x] Implement scoped pure REQUEST projection with unchanged durable range guards.
- [x] Complete focused and broader grouped checks before one batch commit; all scoped checks passed. Full repository hosted CI remains a gate before PR readiness.
- [x] Design the durable clean-series application, private checkpoint/version/retention mechanics and the separate bounded cancellation, restore-only and participation workflows. [Application](range-invitation-application.md) · [Cycle controls](bounded-source-range-cycles.md) · [Participation](atomic-finite-suffix-reply-intake.md)

## Explicit range REQUEST application

Completed pure projection implementation is in PR #141; grouped local evidence passed and full hosted CI remains a readiness gate. Accepted [ADR 0156](adr/0156-explicit-range-invitation-application.md) is the next grouped durable increment.

- [x] Inspect single checkpoint/source/version/retry, canonical master composition, existing view/receipt/API and native write/cleanup boundaries.
- [x] Obtain explicit model/ADR review for v3 source/component/latest-target bindings, derived view/API fields, independent authority and master/range composition.
- [x] Implement explicit clean-series range REQUEST application, master composition and generated-client/Flutter controls with unchanged retention limits.
- [x] Validate focused rejection/atomicity, legacy/corrupt checkpoints, actual two-host/loss recovery, generated clients/feed and Flutter; grouped checks passed as recorded in validation.
- [x] Pass full hosted CI at PR #143 head `4bc3237`. Inspection and runtime both succeeded. [Run 41342877929](https://github.com/jimmyspets/serverpod_calendar/actions/runs/41342877929)
- [ ] Complete unimplemented same-anchor conversions and wider method reconciliation. The follow-up ADRs now cover bounded future cancellation/restoration and finite-suffix responses. [Source range cycles](bounded-source-range-cycles.md) · [Finite-suffix replies](finite-suffix-attendee-replies.md)

## Event future-cancellation prerequisite

ADR 0156 implementation PR #143 passed grouped local checks and full hosted inspection/runtime. The maintainer confirmed cancellation of every original at/after the anchor, including later moved/edited exceptions, with their data preserved. Accepted [ADR 0157](adr/0157-pure-future-event-cancellation.md) implements the [pure core prerequisite](event-future-cancellation-core.md); actual validation and broader integration remain separate.

- [x] Inspect DATE/timed range expansion and original membership/work limits; verify primary RFC context.
- [x] Confirm cancel-all/preserve-exceptions policy.
- [x] Obtain review of optional original-identity cutoffs, same-anchor coexistence, bounded validation/expansion and pure-only boundaries.
- [x] Implement the approved pure DATE/UTC/named-zone batch; focused tests passed.
- [x] Complete grouped core/iCalendar/module VM+Chrome and affected DB checks before one code commit; all passed as recorded in validation.
- [x] Pass full hosted CI at PR #145 head `5743597`. Inspection and runtime both succeeded. [Run 41344401381](https://github.com/jimmyspets/serverpod_calendar/actions/runs/41344401381)
- [x] Review and implement the scoped durable native/query/alarm/feed integration, explicit restoration and outgoing range controls as separate batches. [Native cutoff](native-event-future-cancellation.md) · [Published controls](published-range-controls.md)

## Native event future cancellation and restoration

Pure-core implementation PR #145 passed full hosted inspect/runtime CI. The maintainer confirmed restoration by clearing the complete saved cutoff using current retained timing/content, preserving individually cancelled occurrences. Accepted [ADR 0158](adr/0158-native-event-future-cancellation.md) implements the [native increment](native-event-future-cancellation.md); actual validation and remaining wire/reconciliation work are separate.

- [x] Confirm clear-cutoff/preserve-individual-cancellations policy.
- [x] Inspect existing override JSON/actions, protocol/baseline comparison, occurrence views, busy/alarm projections, worker digests and export boundaries.
- [x] Obtain model/ADR review of the nullable JSON cutoff, typed native actions and complete query/worker/publication integration.
- [x] Implement native actions, generated clients, complete projections and Flutter; focused unit/DB, actual two-host commit loss and client/feed/browser checks passed.
- [x] Complete broader grouped checks before one code commit; all pure/module VM+Chrome, 116 DB/alarm regressions and independent worker-loss checks passed as recorded in validation.
- [x] Pass full hosted CI at PR #147 head `93d91b1`. Inspection and runtime both succeeded. [Run 41417854910](https://github.com/jimmyspets/serverpod_calendar/actions/runs/41417854910)

## Incoming range CANCEL projection prerequisite

Native cutoff implementation PR #147 passed full hosted inspect/runtime CI. The maintainer selected strictly newer SEQUENCE than all affected accepted components for incoming range cancellation. Accepted [ADR 0159](adr/0159-pure-range-cancellation-projection.md) implements the [pure projection](range-cancellation-projection.md), preserving retained component versions and a separate cancellation source version. Actual validation and durable integration remain separate.

- [x] Confirm newer-than-all-affected product policy.
- [x] Inspect source matching, original/effective timing, independent version floors, native cutoff and accepted-baseline/checkpoint boundaries.
- [x] Review separate pure result/source version, bounded original-order floors (including the segment beneath an anchor single), and no persistence/baseline weakening.
- [x] Implement the approved projection and focused regressions.
- [x] Complete grouped pure/module VM+Chrome and affected database checks before one code commit; all passed as recorded in validation.
- [x] Pass full exact-head hosted CI before readiness (PR #149, run 41433233920).
- [x] Review and implement durable acceptance, exact retries, master composition and explicit source restoration. [Acceptance](range-cancellation-acceptance.md) · [Master composition](range-cancellation-master-composition.md) · [Restoration](source-range-restoration.md)

## First durable incoming range cancellation

Pure projection implementation is in PR #149; grouped local and full exact-head hosted checks passed. The ADR 0160 implementation has its own readiness gate. [Accepted ADR 0160](adr/0160-first-range-cancellation-acceptance.md) defines explicit first acceptance with a private cancellation layer in existing checkpoint JSON. The approved first-acceptance implementation adds private v4 source binding, protected views and explicit application with temporary composition guards; see [the scoped profile](range-cancellation-acceptance.md). Composition, source restoration and wider range scheduling remain required separate work.

- [x] Inspect cutoff-free baselines, v1/v2/v3 target/source/component/receipt bindings, native/host rights, views and invalidation/deletion paths.
- [x] Obtain review of v4 binding/expected-native comparison, separate cancel authority/API, protected derived view state, latest-only retries and first-acceptance guards.
- [x] Implement the approved batch with generated clients/Flutter, atomic query/reminder/feed effects and actual two-host recovery; grouped checks passed before the single code commit.
- [x] Pass full repository CI for this implementation head before readiness (PR #151, run 41446477368).
- [ ] Design overlapping or simultaneous cancellation anchors. Accepted-mask composition, explicit source restoration and bounded successive replacement cycles are implemented. [Source range cycles](bounded-source-range-cycles.md)

The maintainer confirmed the next master-composition policy: preserve the accepted cutoff and reject updates that remove its original anchor. A higher master SEQUENCE alone must not reopen the range. Concrete storage/version/API mechanics remain subject to separate ADR review.


## Master updates preserving accepted range cancellation

The maintainer confirmed preserve-cutoff/reject-orphan behavior. [Accepted ADR 0161](adr/0161-master-updates-with-accepted-range-cancellation.md) defines a bounded master REQUEST composition batch after PR #151. Historical cancellation validation uses its frozen original basis; current composition has its own verified binding. This avoids incorrectly comparing an already accepted cancellation with a later master version. Concrete JSON/API/authority mechanics were explicitly approved; scoped implementation and validation are recorded separately.

- [x] Confirm preservation policy and inspect v4 source/basis/native/receipt and master-composition boundaries.
- [x] Obtain explicit review of v5 frozen/current bindings, retained content, independent composition authority, stable retries and protected master-view flag.
- [x] Implement/test the approved batch with existing byte/work limits, two-host recovery and Flutter; grouped checks and final integrity regressions passed before the single code commit.
- [x] Pass full implementation-head repository CI before readiness (PR #153, run 41471005145).
- [x] Review and implement source restoration and whole-master lifecycle with bounded successive cancellation/restoration cycles. [Lifecycle](range-cancellation-master-lifecycle.md) · [Source range cycles](bounded-source-range-cycles.md)


## Whole-master lifecycle preserving accepted range cancellation

[Accepted ADR 0162](adr/0162-master-lifecycle-with-accepted-range-cancellation.md) follows PR #153. It reuses the confirmed cutoff-preservation policy for whole-series cancellation and explicit reopening, with a concrete strict source floor and v6 current-kind/composition/receipt binding. Existing APIs/views/SQL and retention caps remain. The concrete lifecycle/v6 mechanics were explicitly approved; implementation and validation are recorded separately. Source restoration and occurrence applications stay guarded.

- [x] Inspect existing master status/version projection, conservative component floors, v4/v5 frozen/current bindings, source authority, views and atomic invalidation.
- [x] Obtain explicit review of the added floor, lifecycle/kind binding, stable retries and v4/v5/v6 compatibility.
- [x] Implement/test the approved lifecycle batch with focused and grouped checks before the single code commit; all grouped checks passed.
- [x] Pass full new implementation-head repository CI before readiness (PR #155, run 41499432959).
- [x] Review and implement explicit cutoff restoration and bounded successive cancellations and restorations. [Restoration](source-range-restoration.md) · [Source range cycles](bounded-source-range-cycles.md)

The maintainer confirmed the next source-restoration scope: a restore-only action at the exact saved cutoff with matching retained uncancelled values, clearing the whole cutoff while preserving exceptions. Rescheduling or another anchor follows separately; concrete projection/acceptance mechanics still require ADR review.

## Restore-only range source projection

[Accepted ADR 0163](adr/0163-pure-restore-only-range-source-projection.md) separates [pure matching](range-restoration-projection.md) from later durable acceptance.

- [x] Confirm same-cutoff restoration, matching retained uncancelled values and preservation of exceptions.
- [x] Prepare exact identity/timing/content, independent version-floor and unchanged canonical-state mechanics for review.
- [x] Obtain explicit approval of the concrete pure proposal.
- [x] Implement focused pure tests and complete grouped checks before one code commit.
- [x] Pass full implementation-head repository CI before readiness (PR #157, run 41504774528).
- [x] Review durable restoration authority, checkpoint/version evidence, clean-state concurrency and exact retries. The approved ADR 0164 scope is implemented. [Durable restoration](source-range-restoration.md)

## First durable source range restoration

[Accepted ADR 0164](adr/0164-first-durable-source-range-restoration.md) follows the [pure validator](range-restoration-projection.md) in PR #157. It separates accepted restoration evidence from unchanged canonical component versions.

- [x] Inspect current v4/v5/v6 source/basis/receipt validation, clean-state comparison, native invalidation and latest-only command slots.
- [x] Prepare explicit acceptance, bounded predecessor v7, separate authority, retries, protected flags and temporary composition guard for review.
- [x] Obtain explicit agreement on the concrete storage/API mechanics.
- [x] Implement/test the approved batch with generated APIs, focused/grouped checks, two-host recovery and Flutter before one code commit.
- [x] Pass full implementation-head repository CI before readiness (PR #159, run 41513403508).
- [x] Review and implement post-restoration composition, version floors and bounded repeated cancellation/restoration cycles. [Master composition](restoration-master-composition.md) · [Source range cycles](bounded-source-range-cycles.md)

The maintainer confirmed the next post-restoration master REQUEST policy: preserve restored state and individual cancellations, rejecting updates that remove the original restoration anchor. Concrete frozen-evidence/composition mechanics require the next ADR review; current v7 guards remain.

## Master REQUEST composition after restoration

[Accepted ADR 0165](adr/0165-master-updates-after-source-range-restoration.md) follows PR #159. The maintainer confirmed preservation of restored state/individual cancellations and rejection of orphaned restoration originals.

- [x] Confirm the preservation/orphan policy and inspect v7 predecessor/master/baseline/receipt bindings.
- [x] Prepare bounded frozen acceptance versus current v8 composition, private retention/caps, independent authority and stable retry mechanics.
- [x] Obtain explicit agreement on the concrete JSON/authority mechanics.
- [x] Implement/test the approved active-master REQUEST batch with focused/grouped checks, two-host recovery and Flutter before one code commit.
- [x] Pass full implementation-head repository CI before readiness (PR #161 exact head; see validation).
- [x] Review and implement post-restoration whole-series lifecycle, subsequent single/range requests and further bounded cycles. [Lifecycle](restoration-master-lifecycle.md) · [Single application](restoration-single-applications.md) · [Range application](restoration-range-applications.md) · [Source range cycles](bounded-source-range-cycles.md)

## Whole-master lifecycle after restoration

[Accepted ADR 0166](adr/0166-master-lifecycle-after-source-range-restoration.md) follows PR #161. It reuses current frozen restoration evidence for explicitly approved cancellation/reopening and current-kind v9 binding.

- [x] Inspect active-only v8 guards, historical restoration/current master/component versions, existing lifecycle projection and private retry bindings.
- [x] Prepare preserved-clear-cutoff/individual-flag behavior, conservative source floor, v9 kind/status proof and existing API/authority mechanics for review.
- [x] Obtain explicit maintainer agreement on the lifecycle/version proposal.
- [x] Implement/test the approved batch with focused/grouped checks, two-host recovery and Flutter before one code commit.
- [x] Pass full implementation-head repository CI before readiness (exact-commit hosted inspect/runtime success recorded in validation).
- [x] Review and implement post-restoration transitions and additional bounded cycles. [Single application](restoration-single-applications.md) · [Range application](restoration-range-applications.md) · [Source range cycles](bounded-source-range-cycles.md)

## Single-instance applications after source restoration

[Accepted ADR 0167](adr/0167-single-instance-applications-after-source-range-restoration.md) follows PR #163. The maintainer confirmed that a new occurrence command supersedes the restoration retry receipt while retaining its evidence privately.

- [x] Confirm latest-only receipt policy and inspect restored-state guards, target/source bindings and independent master/lifecycle receipts.
- [x] Prepare existing-table v10 current-ledger/frozen-proof, effective-component version, authority, quota and composition mechanics for review.
- [x] Obtain explicit maintainer agreement on the concrete proposal.
- [x] Implement/test the approved single-instance batch with focused/grouped checks, actual two-host recovery and Flutter before one code commit.
- [x] Pass full implementation-head repository CI before readiness (exact-commit hosted inspect/runtime success recorded in validation).
- [x] Review and implement the next post-restoration range REQUEST and bounded cancellation/restoration transitions. [Range application](restoration-range-applications.md) · [Source range cycles](bounded-source-range-cycles.md)

## Range REQUEST application after source restoration

[Accepted ADR 0168](adr/0168-range-request-applications-after-source-restoration.md) follows PR #165. The maintainer confirmed both strict sequence floors; later independent exceptions remain preserved.

- [x] Confirm effective-anchor/historical-restoration floors and inspect current v10 range-key/receipt/composition guards.
- [x] Prepare bounded v11 targets, unchanged historical proof, authority, latest-only retries and continued single/master lifecycle mechanics for review.
- [x] Obtain explicit maintainer agreement on the concrete proposal.
- [x] Implement/test the approved range REQUEST batch with focused/grouped checks, actual two-host recovery and Flutter before one code commit.
- [x] Pass full implementation-head repository CI before readiness (PR #167 exact head, run 41628109855).
- [x] Review and implement repeated cutoff/restoration cycles and bounded finite-suffix replies. Broader method and release requirements remain under [Scheduling](#scheduling) and [Release evidence](#release-evidence). [Source range cycles](bounded-source-range-cycles.md) · [Finite-suffix replies](finite-suffix-attendee-replies.md)

Serverpod SDK dependencies and generation are aligned with CLI 4.1.0 in PR #168, with full exact-head hosted success in run 41632502899. This does not establish success for a later implementation head.

## Serverpod 4.1.0 maintenance alignment

The maintainer requested dependency alignment after ADR 0168. See [the upgrade record](serverpod-4.1-upgrade.md). Resolve and pin matching CLI/runtime/client/auth/test versions, regenerate all artifacts, inspect generated migrations, and verify existing/fresh synthetic storage plus affected workers and connected Flutter before one batch commit. Exact-head hosted checks remain a readiness gate; no new calendar capability is selected by the SDK update.

The 4.1.0 maintenance batch completed local generation, analysis, existing/fresh migration and database checks, client/feed/JWT checks, actual competing-worker/process-loss recovery and the full connected Flutter journey. Exact-head hosted results remain separate; see validation.

## Post-restoration range cancellation prerequisite

[Accepted ADR 0169](adr/0169-pure-range-cancellation-after-source-restoration.md) follows PR #168. First validate a new CANCEL against current canonical values and an independent previous-restoration version, before selecting durable multi-cycle storage.

- [x] Inspect first-CANCEL, restoration and v7-v11 boundaries and existing source/version preservation.
- [x] Prepare separate pure API/carrier, shared bounded projection and historical sequence floor for review.
- [x] Obtain explicit agreement on the additional floor and pure protocol mechanics.
- [x] Implement the approved complete pure batch and focused/grouped regressions before one code commit.
- [x] Pass full exact-head hosted checks at `de61d7e` for PR #170 in [run 41714871324](https://github.com/jimmyspets/serverpod_calendar/actions/runs/41714871324).
- [x] Review and implement bounded durable cycle history, source retention, permissions, receipts/composition and generated-client/Flutter behavior under accepted ADR 0170.

## Grouped bounded durable range cycles

[Accepted ADR 0170](adr/0170-bounded-repeated-source-range-cycles.md) follows the pure prerequisite implementation in PR #170. Group repeated CANCEL/restore-only controls and continued composition/lifecycle into one feature batch rather than separate reviews for each state.

- [x] Inspect legacy frozen proof, current targets/masking, source/version/receipt and authority boundaries.
- [x] Prepare flat retained cycle evidence, unchanged caps, derived active-cutoff views, atomic retries and grouped validation for review.
- [x] Obtain explicit agreement on v12, retained history and derived view mechanics (2026-11-04).
- [x] Implement the approved entire cycle/composition/client/Flutter group; focused and broader related checks, actual two-host recovery, generated clients/feed and connected Flutter passed before the single code commit.
- [x] Pass full implementation-head hosted checks before readiness (PR #172, exact commit 1a60b349, run 41787397096).
- [ ] Review overlapping cutoffs and partial or rescheduling restoration. Scoped outgoing lifecycle and finite-suffix responses are implemented under separate ADRs. Wider methods and real mail remain under [Scheduling](#scheduling).


## Bounded repeated source range cycles

[Accepted ADR 0170](adr/0170-bounded-repeated-source-range-cycles.md) implements [bounded repeated source range cycles](bounded-source-range-cycles.md): explicit cancellation/restore-only controls, continued composition/lifecycle, flat v12 retained evidence, unchanged byte/slot/shared-work caps and protected active-cutoff views. Historical proof stays private until deletion; capacity exhaustion rejects without compaction. Actual validation is recorded separately. No SQL migration or real mail is added.


## Pure published range-cancellation prerequisite

[Accepted ADR 0171](adr/0171-published-range-cancellation-bundles.md) implements [pure published range-cancellation bundles](published-range-cancellation-bundles.md): a primary suffix target plus explicit later-component cancellations, exact originals, conservative whole-basis version bounds and shared bounded validation. It proves no accepted publication history or authority and adds no native mutation, SQL/generated endpoint, restoration or delivery. Existing outgoing runtime guards remain; actual validation is recorded separately.

- [x] Inspect organizer v4–v6 published values, partial delivery/receipt/version rules and current guards; check RFC 5545/5546 primary sources.
- [x] Prepare the complete minimal-bundle, participant, version, membership and resource-limit contract for review.
- [x] Obtain explicit agreement on ADR 0171's protocol/API-value mechanics (2026-11-04).
- [x] Implement the complete approved pure batch; focused bundle/codec/native-guard checks and complete module/iCalendar VM+Chrome passed before one code commit.
- [x] Pass full exact-head hosted checks before readiness (PR #174, f4c8a290, run 41821548615).
- [x] Review and implement durable outgoing cancellation/restoration, composition, target proofs and receipts in separately approved batches. [Published controls](published-range-controls.md) · [Exceptional anchors](durable-exceptional-range-controls.md) · [Organizer reply intake](atomic-finite-suffix-reply-intake.md)


## Durable outgoing range controls

[Accepted ADR 0172](adr/0172-durable-published-range-controls.md) groups explicit published suffix cancellation/restoration, repeated cycles, preserved individual cancellations and private drafts, independent authority, bounded outgoing v7 current-state checkpoints in existing columns, and generated-client/Flutter/synthetic-delivery validation. The maintainer confirmed faithfully restorable anchors initially; the maintainer explicitly approved the grouped model/API/checkpoint mechanics on 2026-11-04. The scoped runtime, generated clients and Flutter controls are implemented; there is no SQL change or real mail. Active-cutoff lifecycle restrictions and conservative native revision ownership are approved for this increment; local grouped runtime validation passed; exact-head hosted readiness is recorded separately.

- [x] Confirm initial faithful-anchor restriction and inspect outgoing v1–v6, restoration masks, versions and receipts.
- [x] Prepare the grouped cancel/restore/cycle, native ownership, v7, authority, retention and validation proposal.
- [x] Obtain explicit maintainer agreement on ADR 0172 before runtime/model changes (2026-11-04).
- [x] Implement and locally validate the entire approved group before one code commit (pure/SDK/fresh storage, actual two-host/process-loss, generated-client and connected Flutter checks).
- [x] Pass full exact-head hosted checks at `8ae3f21` for PR #176 in [run 41872667601](https://github.com/jimmyspets/serverpod_calendar/actions/runs/41872667601).
- [ ] Extend the supported anchor/participation profiles and bundled recipient reconciliation. Exceptional anchors, whole-series lifecycle with an active published cutoff, and bounded finite-suffix responses have scoped implementations. [Exceptional anchors](durable-exceptional-range-controls.md) · [Published controls](published-range-controls.md) · [Finite-suffix replies](finite-suffix-attendee-replies.md)

See [published range controls](published-range-controls.md) for the scoped implementation and local validation.

## Initial bundled REQUEST adoption

[Accepted ADR 0173](adr/0173-initial-bundled-invitation-adoption.md) adds initial complete REQUEST-bundle review and atomic one-event calendar adoption, with an immutable private link-profile flag, read-only receipt/host evidence and independent bundle permissions. Every supported component and source version is retained; exact retries preserve local edits and cannot recreate deleted events. ADR 0174 supersedes the initial known-series REQUEST/vector guards for complete supported updates; conversions, bundle replies/cancellations and partial reconciliation remain guarded. Existing limits and synthetic transport remain; see [the scoped implementation and actual validation](initial-bundled-invitations.md). This is not full scheduling completion.

- [x] Inspect producer bundles, single-component admission/source/adoption/response assumptions, source limits and link/pruning boundaries.
- [x] Prepare one-event create-only bundle intake/adoption and permanent profile marker for concrete review.
- [x] Obtain explicit ADR/model agreement before source/model changes.
- [x] Implement/test the entire initial-adoption group before one code commit and pass full exact-head hosted checks (PR #178, run 41913066740).
- [x] Implement scoped complete-set component ordering and known-series REQUEST updates under ADR 0174; its actual validation is recorded separately.
- [ ] Complete partial bundle reconciliation, range-history composition and interoperability evidence. Whole-series cancellation/reopening and scoped master/original replies are implemented under ADRs 0175–0177.

## Complete bundled REQUEST updates

[Accepted ADR 0174](adr/0174-complete-bundled-invitation-updates.md) implements [complete linked REQUEST-bundle updates](bundled-invitation-updates.md): component-aware intake/review, explicit clean-series Apply, independent authority, protected version views and existing acceptance-checkpoint reuse. Complete sets and non-regressing component tuples are required; child-only changes do not invent master advancement. Latest exact retries preserve drafts and creation identity; missing pending evidence fails unavailable. No SQL/cap expansion or real transport is added. Partial merges/removal, roster changes, component-wise cancellation/replies and VALARM remain separate; whole-series lifecycle follows under ADR 0175. Actual batch validation is recorded separately.

## Bundled whole-series lifecycle

[Accepted ADR 0175](adr/0175-bundled-invitation-whole-lifecycle.md), including the explicitly approved lossless-baseline refinement, implements [whole-series bundled cancellation/reopening](bundled-invitation-lifecycle.md): trusted private review, explicit clean-series actions and repeated cycles, independent component-wide floors/authority and latest-only retries. The last complete REQUEST baseline remains exact; the existing cancellation checkpoint separately binds actual cancellation versions. Protected views distinguish these sources. No SQL or limit expansion is added. Scoped validation is recorded separately; instance/range cancellation, partial reconciliation, bundle participation and faithful cancelled-child publication remain required separate work. Existing export/feed guards reject unrepresentable data instead of manufacturing child cancellations. No real transport or external-client compatibility is claimed.

- [x] Obtain explicit agreement on the grouped contract and lossless retained-REQUEST baseline refinement.
- [x] Implement the scoped lifecycle, independent authority, protected views and example/client/recovery paths.
- [x] Finish complete local grouped validation before one implementation commit, including pure/SDK/client/two-host loss and connected Flutter checks.
- [ ] Obtain a successful full hosted run for the bundled lifecycle. Inspection passed and runtime failed at PR #182 head `3aa493d`. [Run 42051903920](https://github.com/jimmyspets/serverpod_calendar/actions/runs/42051903920)
- [ ] Review faithful cancelled-bundle publication, component-wise cancellation/composition, and partial removal/merging. Scoped master and occurrence participation is implemented under ADRs 0176–0177.

## Bundle master attendee responses

[Accepted ADR 0176](adr/0176-bundled-master-attendee-responses.md) groups explicit master-only Accept/Tentative/Decline, protected state/activity, existing durable response tables, independent authority and synthetic MIME/Flutter/recovery checks for complete REQUEST bundles. The approved contract uses dedicated APIs and digest-family binding with no new stored/model field, SQL or cap expansion. A master REPLY does not acknowledge independently versioned exceptions; source changes still withdraw unsent work. Calendar actions remain independent. Legacy response APIs keep bundle guards; occurrence/range replies and real transport remain separate required work.

- [x] Obtain explicit approval of the master-only response/API/digest/retention mechanics before implementation.
- [x] Correct the observed browser layout wait and pass its focused local rerun; preserve the earlier failed hosted conclusion.
- [x] Implement and validate the complete affected local response group before one code commit.
- [x] Pass full exact-head hosted checks at `5e08bf2` for PR #184 in [run 42103864853](https://github.com/jimmyspets/serverpod_calendar/actions/runs/42103864853).

ADR 0176 passed 422 local invitation/MIME integration tests for the dedicated API, Flutter, MIME and durable response group. See [the scoped guide](bundled-master-attendee-responses.md).


## Bundle occurrence attendee responses

[Accepted ADR 0177](adr/0177-bundled-occurrence-attendee-responses.md) implements the approved any-validated-original/effective-component-version policy in one grouped durable API/Flutter/recovery batch. The mechanics add a private target key and typed response original to each of the two existing response state/delivery tables, replace the state uniqueness index, and retain old target/hash identity and aggregate caps. The complete grouped mechanics have explicit maintainer agreement; actual implementation validation is recorded separately. Master and occurrence responses remain independent; RANGE/real mail stay separate.



- [x] Confirm any validated original selection and effective controlling-component version.
- [x] Obtain explicit agreement on the grouped target/storage/API/quota/migration mechanics in ADR 0177.
- [x] Implement and validate the complete affected batch before one code commit.
- [x] Pass full exact-head hosted checks at `ab4f20f` for PR #186 in [run 42169918438](https://github.com/jimmyspets/serverpod_calendar/actions/runs/42169918438).

See [the scoped occurrence-response guide](bundled-occurrence-attendee-responses.md) for the selected-original API, current versus recorded versions, independent authority/state, generated migration and unchanged shared quotas.

ADR 0177 passed 467 serial invitation/MIME SDK cases, the complete core/iCalendar/module VM and Chrome suites, populated migration, two-host recovery and connected Flutter checks; see [actual validation](scaffold-validation.md#adr-0177-grouped-occurrence-responses-2026-11-05). Ordinary recurring-master arbitrary-original selection, RANGE responses and broader reconciliation remain separate. Prerequisite ADR 0176 head 5e08bf2 passed full hosted inspect/runtime in run 42103864853; this does not establish a later head.


## Ordinary recurring invitation response selection prerequisite

The maintainer confirmed selecting the effective separately received instance/range notice and its version when responding to an original from an ordinary recurring invitation. [Accepted ADR 0178](adr/0178-pure-recurring-response-source-selection.md) profiles a bounded pure selector with complete packet/membership validation, single/range/master precedence and explicit cancellation blocking. ADR 0178 itself changed no stored response state, generated API, worker eligibility or Flutter flow. Accepted ADR 0179 now provides the opt-in durable multi-source integration described below; RANGE participation remains separate required work. Actual checks are recorded separately.

- [x] Confirm effective-notice rather than stale-master selection.
- [x] Obtain agreement on the concrete bounded pure selector contract.
- [x] Implement and validate the pure selector, with actual batch checks recorded separately.
- [x] Observe successful full exact-head hosted checks: run 42181250708 at 666e1ec.
- [x] Review durable multi-source selection/evidence/retention and client integration under accepted ADR 0179.

See [pure selection behavior and limits](recurring-response-source-selection.md). This does not enable a new response endpoint.


## Durable ordinary recurring occurrence responses

Accepted [ADR 0179](adr/0179-durable-shared-recurring-occurrence-responses.md) implements the scoped durable ordinary-recurring occurrence response profile: fresh-history enrollment, bounded source-only cancellation/restoration proof, one shared state per original across master/instance paths, independent host authority and synthetic delivery. See [the implementation guide](durable-recurring-occurrence-responses.md). Validation is recorded separately; real mail, RANGE participation, legacy-history adoption and broader reconciliation remain required separate work.

- [x] Confirm independent restore-only eligibility and shared per-original state.
- [x] Obtain explicit agreement on the complete storage/API/history/retention/authority contract (PR #189).
- [x] Implement and validate the grouped durable feature locally: source proof, protected APIs, migrations, recovery, MIME/JWT and connected Flutter. Remaining unchanged local recovery is handed to full exact-head CI; no full local-script success is claimed.
- [x] Inspect ADR 0179 exact-head hosted run 42248235619: inspect/runtime succeeded for aaaf1f47d18a293f611ecb8b5fde27112081b4be.


## Authenticated free/busy exchanges

Accepted [ADR 0180](adr/0180-authenticated-bounded-freebusy-exchanges.md) adds the scoped authenticated VFREEBUSY PUBLISH/REQUEST/REPLY runtime: private intake/review, explicit per-calendar publish/request/share/refuse, immutable intent, actor-free source authorization and fenced synthetic MIME delivery. Seven private tables and one nullable cursor state preserve bounded proof, receipts and ordered retention. Deleting a calendar or contributing event/rule atomically withdraws pending reports and scrubs queued and retained report payloads; accepted external delivery cannot be recalled. Incoming reports remain informational and never establish native free coverage. See [the implementation guide](authenticated-freebusy-exchanges.md) and the separate validation record. ADR 0208 adds [single-subject publication](authenticated-freebusy-exchanges.md#single-subject-publication). Registered group reports, real mail and remaining scheduling and release requirements stay open.

- [x] Approve withdrawal and scrubbing for queued and retained private reports on contributing-source deletion.
- [x] Explicitly approve ADR 0180's grouped model/API/authorization/retention contract before sources and migrations.
- [x] Implement and locally validate the grouped exchange feature: generated migrations/clients, source/role/rollback/retention tests, two-process recovery, JWT and connected Flutter; commit the whole feature once.
- [x] Pass full exact-head hosted checks at `2514636` for PR #192 in [run 42343617150](https://github.com/jimmyspets/serverpod_calendar/actions/runs/42343617150).

This next method-family contract is dependency-driven work in the scheduling lane. It does not defer the remaining bundle/range lifecycle, other selected methods, operational cleanup or release evidence.


## Subject/common-free snapshot downloads

Accepted [ADR 0181](adr/0181-subject-common-freebusy-export.md) implements stateless authenticated subject/common-free VFREEBUSY download: ordered per-target components or one complete aggregate, independent subject export authority, exact final source/resolution checks, shared budgets and anonymous snapshot identities. Unknown or denied contributors reject the whole file. One immutable request DTO and a generated endpoint extend the Flutter example without SQL, durable mail, workers or feed changes. See [the implemented profile](subject-freebusy-export.md) and the separate validation record. Subject/common-free mail and remaining release requirements stay separate.

- [x] Obtain explicit agreement on ADR 0181 before model/API implementation.
- [x] Implement and locally validate the grouped stateless export: pure VM/Chrome, independent/final-source SDK checks, two-host JWT and connected Flutter, stable generation and release web build; commit once.
- [x] Inspect exact-head full hosted outcomes for ADR 0181 feature commit `8aef79e`: inspect/runtime succeeded in [run 42349570142](https://github.com/jimmyspets/serverpod_calendar/actions/runs/42349570142).


## Native event information publication

Accepted [ADR 0182](adr/0182-native-event-information-publication.md) authorizes grouped native VEVENT PUBLISH/update and whole cancellation/reopening. The [scoped implementation](native-event-information-publication.md) keeps fixed routing recipients separate from attendees, preserves private drafts and exact retries, and reuses the four outbox tables with one purpose column. Independent permissions, strict cross-purpose guards, generated migration, synthetic MIME and client/worker/Flutter validation form one batch. Actual validation is recorded separately; ADRs 0183–0184 separately extend incoming master adoption and supported outgoing occurrences; incoming components and real mail remain required work.

- [x] Obtain explicit approval for the complete ADR 0182 model/API/purpose/lifecycle contract.
- [x] Implement and locally validate the complete ADR 0182 publication/lifecycle group, generated migration, two-host/worker/Flutter checks and broad batch regressions; retain one feature commit.
- [ ] Obtain successful full hosted checks for ADR 0182. Inspection passed and runtime failed at PR #196 head `4e8ff4a`. Real mail remains open under [Scheduling](#scheduling). [Run 43386362933](https://github.com/jimmyspets/serverpod_calendar/actions/runs/43386362933)


## Approved incoming event publication workflow

[Accepted ADR 0183](adr/0183-incoming-event-publication-workflow.md) groups one-master PUBLISH/private review, explicit Add/update, whole cancellation/reopening and synthetic MIME/Flutter/two-host validation. The maintainer confirmed review first, explicit Add/Apply and clean-baseline conflict protection; receipt sends no reply or automatic calendar mutation. The maintainer approved the four private tables, nullable cursor state, complete workflow/limits and the separate cancellation source-basis refinement on 2026-11-13. The [scoped runtime](incoming-event-publications.md) and grouped local validation are complete; [actual results](validation-incoming-event-publications.md) remain distinct from full exact-head hosted readiness. Existing invitation and outgoing-publication purpose guards remain.

- [x] Confirm private review, explicit Add/Apply and clean-series conflict protection for incoming PUBLISH.
- [x] Review ADR 0183’s complete grouped storage/API/purpose/version/retention mechanics and separate cancellation source basis.
- [x] Implement and locally validate the approved master-publication consumption/lifecycle group, source-basis refinement, fresh/upgraded schema, generated clients, two-host/process-loss and connected Flutter coverage in one feature batch.
- [ ] Obtain successful full hosted checks for ADR 0183. Inspection passed and runtime failed at PR #198 head `98159c2`. Real transport remains a separate release gate. [Run 43489862190](https://github.com/jimmyspets/serverpod_calendar/actions/runs/43489862190)

## Approved information-publication occurrence group

[Accepted ADR 0184](adr/0184-event-information-occurrence-publication.md) groups supported outgoing PUBLISH timing/content components, independent outgoing versions, retained reset projections and complete whole cancellation/reopening. It reuses the approved outbox, fixed recipients and current limits with flat v2 checkpoint JSON; no SQL expansion is expected. This extends only faithfully representable exceptions under the existing REQUEST reset policy. Native inheritance remains unchanged; first unrepresentable content-only exceptions, individual/range cancellation, alarms and incoming component publication remain guarded. The complete contract is explicitly approved. The grouped implementation and local VM/Chrome/SDK/worker/JWT/Flutter/release-web validation are complete; [actual results](validation-information-occurrence-publication.md) retain corrected command errors and separate exact-head hosted readiness. The baseline CI repair is checked independently.

- [x] Obtain explicit agreement on the complete ADR 0184 checkpoint/projection/version/lifecycle contract.
- [x] Implement and locally validate the complete outgoing occurrence-publication group in one feature batch; keep incoming-bundle and remaining scheduling gates explicit.
- [x] Verify exact-head hosted inspection and runtime for PR #200 at `d692fa5` in [run 43576285169](https://github.com/jimmyspets/serverpod_calendar/actions/runs/43576285169).


## Approved incoming complete information-publication bundles

[Accepted ADR 0185](adr/0185-incoming-information-publication-bundles.md) groups initial complete PUBLISH review/Add, component-aware updates and whole cancellation/reopening. The maintainer approved the entire storage/API/version/authority contract and complete-set/regression policy. The [grouped implementation](incoming-information-publication-bundles.md) preserves sender/native cancellation bases and native drafts under unchanged caps. [Actual validation](validation-incoming-information-publication-bundles.md) includes successful hosted repository checks at draft PR #202's exact head; remaining partial-message and real-transport gates stay explicit.

- [x] Review and explicitly approve the complete ADR 0185 contract and complete-set policy.
- [x] Finish the grouped implementation and batch-end VM/Chrome/SDK/migration/recovery/JWT/Flutter checks before one feature commit.
- [x] Inspect full exact-head hosted inspection/runtime before readiness.


## Exceptional range restoration projection

[Accepted ADR 0186](adr/0186-exceptional-range-restoration-projection.md) authorizes a bounded pure candidate builder for exceptional published anchors. The maintainer approved the contract; the [scoped implementation](exceptional-range-restoration-projection.md) and its focused and batch unit checks are complete, with [full exact-commit validation](validation-exceptional-range-restoration.md) separate. The existing runtime rejection remains in force until separately reviewed durable integration. See [the investigation](range-anchor-restoration-investigation.md).

- [x] Obtain explicit agreement on the pure projection contract.
- [x] Implement and validate the pure projection's bounded supported profile and explicit rejection cases as one batch.
- [x] Inspect the exact feature commit's hosted result. [Run 43743181489](https://github.com/jimmyspets/serverpod_calendar/actions/runs/43743181489) passed inspection and failed the connected free/busy withdrawal assertion. PR #204 has since merged.
- [x] Review and implement durable exceptional-anchor publication and authority under ADR 0187. External interoperability remains under [Release evidence](#release-evidence). [Durable exceptional range controls](durable-exceptional-range-controls.md)

## Durable exceptional range controls

[ADR 0187](adr/0187-durable-exceptional-range-controls.md) approves grouped exceptional-anchor cancellation, restoration and repeated cycles with provenance, collision-safe outgoing versions and bounded v8 checkpoint proof. The [scoped implementation](durable-exceptional-range-controls.md) is merged. Full release evidence remains open.

- [x] Review and approve the concrete checkpoint, source-exclusion versus individual-cancellation provenance, version and transaction contract.
- [x] Exercise focused ordinary and exceptional database cases, source-proof corruption and limits, two-host process loss, and the connected exceptional-anchor Flutter journey. See [actual results](validation-durable-exceptional-range.md).
- [x] Implement the scoped durable feature group and record its focused, database, two-host and Flutter validation.
- [x] Verify the 4.1.2 upgrade PR's inspection and runtime jobs with the approved test exception.
- [x] Validate a narrow Relic I/O patch against the strict two-host feed smoke in an isolated checkout. See [the candidate and actual result](feed-304-compatibility.md#adapter-candidate-and-local-validation).
- [x] Verify full hosted inspection and runtime on the merged stack at `f6c2994` with the approved feed exception. [Run 46131904608](https://github.com/jimmyspets/serverpod_calendar/actions/runs/46131904608)
- [x] Adopt a compatible fix for [Relic issue #454](https://github.com/serverpod/relic/issues/454), remove the exception and pass the strict two-host smoke test and full repository checks.

## Whole-series lifecycle with a published cutoff

- [x] Merge the approved pure finite-suffix projection under ADR 0188 and the draft durable investigation under ADR 0189.
- [x] Obtain maintainer agreement on the bounded v9 proof, version/reply authority and restoration contract in ADR 0189.
- [x] Implement the finite-cutoff lifecycle, prove exact v7/v8 restoration after pruning and validate two-host process-loss recovery. See the [implementation and validation record](published-range-controls.md#adr-0189-validation).
- [x] Verify the connected Flutter scheduling journey against the freshly built example.
- [x] Verify full exact-head hosted inspection and runtime results at `bd2e7b9` in [run 46135475702](https://github.com/jimmyspets/serverpod_calendar/actions/runs/46135475702).

## Authenticated organizer handling of VEVENT REFRESH

[Accepted ADR 0190](adr/0190-authenticated-event-refresh.md) advances the
independent scheduling-method lane. It groups trusted private intake,
organizer review and explicit single-recipient resend from the current
non-recurring published REQUEST.

- [x] Obtain maintainer agreement on the first profile and its permission, storage and retention contract.
- [x] Implement and validate approved ingress, review and durable synthetic resend across the generated client, two hosts and Flutter. See the [organizer guide and validation](native-organizer-scheduling.md#invitation-refresh-requests).
- [x] Verify full exact-head hosted inspection and runtime at `9ef1651` in [run 46144717756](https://github.com/jimmyspets/serverpod_calendar/actions/runs/46144717756).

## Explicit attendee VEVENT REFRESH

[Accepted ADR 0191](adr/0191-attendee-event-refresh.md) covers the other
direction of the same non-recurring profile. It groups an
explicit attendee action, pinned-source delivery and a synthetic round trip
through organizer review/resend and ordinary REQUEST intake.

- [x] Obtain explicit maintainer approval of the source profile, permission, storage and retention contract.
- [x] Implement and validate attendee REFRESH, including trusted synthetic loopback, generated clients, two hosts and Flutter. See the [attendee validation record](private-attendee-responses.md#attendee-refresh-validation).
- [x] Verify full exact-head hosted inspection and runtime at `85dfce7` in [run 46184876680](https://github.com/jimmyspets/serverpod_calendar/actions/runs/46184876680).

## Incoming VEVENT ADD for known recurring invitations

[Accepted ADR 0192](adr/0192-known-series-event-add.md) advances the next
VEVENT scheduling method. It groups verified private receipt and explicit
application of one representable new original to an adopted recurring
invitation.

- [x] Obtain explicit agreement on the first ADD profile, application and lifecycle contract, and bounded private storage.
- [x] Implement the agreed ADD workflow and validate synthetic trusted transport, generated clients, two hosts and Flutter. See the [ADD guide and validation](incoming-invitation-additions.md).
- [x] Verify full exact-head hosted inspection and runtime at `4a3cf61` in [run 46186653550](https://github.com/jimmyspets/serverpod_calendar/actions/runs/46186653550).

## Organizer review and resolution of VEVENT COUNTER

[Accepted ADR 0193](adr/0193-organizer-event-counter.md) groups verified
private intake on a published non-recurring meeting, explicit
rescheduling through the existing REQUEST workflow, and addressed
DECLINECOUNTER delivery to the proposer.

- [x] Obtain maintainer agreement on the timing profile, decision and permission boundaries, and private delivery and retention contract.
- [x] Implement and validate organizer COUNTER review and explicit resolution with synthetic trusted transport, generated clients, two hosts and Flutter. See the [organizer guide and validation](organizer-event-counterproposals.md).
- [x] Pass full exact-head hosted inspection and runtime at `f86e5fc` in [run 46257724517](https://github.com/jimmyspets/serverpod_calendar/actions/runs/46257724517).

## Explicit attendee VEVENT COUNTER and private DECLINECOUNTER receipt

[Accepted ADR 0194](adr/0194-attendee-event-counter.md) covers a private
attendee timing proposal from a retained non-recurring invitation and
verified decline receipt with exact trusted correlation.

- [x] Obtain explicit agreement on timing, source and route authority, exact decline correlation and bounded storage.
- [x] Implement and validate proposal delivery and verified decline review across two hosts and connected Flutter, including the synthetic organizer round trip. See the [attendee guide and validation](attendee-event-counterproposals.md).
- [x] Pass full exact-head hosted inspection and runtime at `9b07e93` in [run 46260271727](https://github.com/jimmyspets/serverpod_calendar/actions/runs/46260271727).

## Explicit organizer VEVENT ADD of one inherited occurrence

[Accepted ADR 0195](adr/0195-organizer-event-add.md) covers atomic
native RDATE addition and durable publication from a known recurring
organizer REQUEST, with explicit absorption into a later full REQUEST.

- [x] Obtain explicit agreement on the first organizer ADD profile, lifecycle, bounded storage and delivery contract.
- [x] Implement and validate the approved workflow with synthetic recipient intake, explicit Apply and later full REQUEST absorption, generated clients, two hosts and connected Flutter. See the [organizer guide](organizer-event-additions.md).
- [x] Pass full exact-head hosted inspection and runtime at `f15f35e` in [run 46264759104](https://github.com/jimmyspets/serverpod_calendar/actions/runs/46264759104).

## Explicit recurring-master VEVENT REFRESH

[Accepted ADR 0196](adr/0196-recurring-master-event-refresh.md) covers
an explicit attendee recovery request and an explicit organizer resend
of a complete ordinary recurring master REQUEST.

- [x] Obtain explicit agreement on source mode, eligible current publication, authority and reuse of existing private storage.
- [x] Implement and validate both directions, preserved recurrence and versions, historical retries, synthetic loopback, two hosts and connected Flutter. See the [validation record](recurring-master-refresh.md#validation).
- [ ] Verify full hosted inspection and runtime for PR #226. Its merged head `189d742` has no hosted check results.

## Explicit single-occurrence VEVENT REFRESH

[Accepted ADR 0197](adr/0197-single-occurrence-event-refresh.md) covers
recovery of an exact published detached REQUEST for one known original
in an adopted ordinary series.

- [x] Obtain explicit agreement on eligible instance sources, route and source authority, and nullable additions to existing private storage.
- [x] Implement both directions, exact detached-component selection and immutable retries, and validate compatibility with master recovery.
- [x] Validate fresh and populated migrations, synthetic loopback, two-host process loss and connected Flutter. See the [validation record](single-occurrence-refresh.md#validation).
- [ ] Verify full hosted inspection and runtime for PR #228. Its merged head `aad4cac` has no hosted check results.

## Single-occurrence VEVENT COUNTER and explicit decline

[Accepted ADR 0198](adr/0198-single-occurrence-event-counter.md) covers
an explicit attendee timing proposal, private organizer review and
explicit decline for one known published detached original.

- [x] Obtain explicit agreement on source scope, typed version proof, decline and nullable private storage.
- [x] Implement and validate exact attendee origination, verified organizer review and decline, and private correlated receipt.
- [x] Validate fresh and populated migrations, two-host process loss, generated clients and connected Flutter. See the [validation record](single-occurrence-counterproposals.md#validation).
- [ ] Verify full hosted inspection and runtime for PR #230. Its merged head `69746a6` has no hosted check results.

## Pure detached timing REQUEST projection

[Accepted ADR 0199](adr/0199-detached-counter-timing-projection.md) covers
one newer detached REQUEST and its corresponding complete REQUEST
projection for an existing ordinary published original.

- [x] Obtain explicit agreement on eligible source, timing and supplied version validation, and complete projection evidence.
- [x] Implement and validate the pure bounded projection on VM and Chrome. See the [validation record](detached-counter-timing-projection.md#validation).
- [x] Draft the separate [durable organizer acceptance design](adr/0200-accept-occurrence-counterproposal.md).

## Accept one occurrence timing counterproposal and notify

[Accepted ADR 0200](adr/0200-accept-occurrence-counterproposal.md) covers
an explicit native timing change, detached REQUEST for the fixed roster,
and subsequent explicit full REQUEST absorption.

- [x] Obtain explicit agreement on scope, new checkpoint, exact host authorization and absorption.
- [x] Implement atomic proposal acceptance, native change and durable delivery.
- [x] Validate [synthetic loopback with explicit recipient Apply, recovery, and full REQUEST absorption](occurrence-counter-acceptance.md#validation).

## Pure recurring occurrence REPLY batch

[Accepted ADR 0201](adr/0201-bounded-occurrence-reply-projection.md)
covers an explicitly bounded finite suffix and a single REPLY with one
component for each exact original and its controlling invitation version.

- [x] Obtain explicit agreement on the finite-suffix proof and component profile.
- [x] Implement and [validate the pure projection on VM and Chrome](bounded-occurrence-reply-projection.md#validation).
- [x] Draft the separate [organizer intake design](adr/0202-atomic-finite-suffix-reply-intake.md).

## Verified organizer intake for a finite-suffix REPLY

[Accepted ADR 0202](adr/0202-atomic-finite-suffix-reply-intake.md)
covers dedicated organizer receipt, authorization and atomic update of
every exact target in one valid bounded batch.

- [x] Obtain explicit agreement on target proof, receipt storage and retention.
- [x] Implement and [validate the grouped organizer intake](atomic-finite-suffix-reply-intake.md#validation).
- [x] Draft the separate [authorized attendee sending design](adr/0204-send-finite-suffix-attendee-reply.md).

## Explicit attendee sending for a finite-suffix REPLY

- [x] Obtain maintainer approval for [ADR 0204](adr/0204-send-finite-suffix-attendee-reply.md).
- [x] Implement and validate exact authorized preview, atomic personal responses and durable dispatch.
- [x] Verify serialized scalar and grouped writes, two-host recovery, Flutter confirmation and synthetic MIME loopback into ADR 0202. [Validation record](finite-suffix-attendee-replies.md#validation)

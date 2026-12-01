# Documentation

The maintainer has specified first-release capabilities in [requirements](requirements.md). The workspace/authentication scaffold and scoped native calendar CRUD/metadata increments have local implementation evidence. Broader domain designs remain proposals; pure wire adapters are limited to the explicitly documented profile and no external-client compatibility is claimed.

The [pure scheduling-message profile](itip-message-profile.md) documents the ADR 0117 initial adapter, ADR 0119 recurring/detached extension and ADR 0120 remaining event methods, independently of durable reconciliation and email. The separate [VFREEBUSY scheduling profile](itip-freebusy-profile.md) covers source periods and method constraints under ADR 0121. The approved [ADR 0122](adr/0122-explicit-native-organizer-publication.md) has a [scoped native organizer implementation](native-organizer-scheduling.md): explicit atomic publication, bounded durable REQUEST delivery and synthetic example transport. Broader scheduling and email remain separate.

| Document | Purpose |
| --- | --- |
| [Discussion migration](discussion-migration.md) | Source evidence, current instructions and remaining gaps |
| [Timezone data](timezone-data.md) | Whole-second range limits, future-rule generation and database update/recalculation procedure |
| [Requirements](requirements.md) | First-release capabilities and acceptance evidence |
| [Calendar schema](calendar-schema.md) | Selected native name validation and identity/active-data layout; proposed fields and transactional invariants |
| [Calendar storage](calendar-storage.md) | Separate native/protocol names, UUID identity, minimal deletion markers and proposed physical layout |
| [Calendar CRUD contract](calendar-crud-contract.md) | Confirmed creation/deletion rules and proposed first native command/view batch |
| [Authorization interfaces](authorization-adapter-contract.md) | Concrete proposals for context resolution, batch decisions, queries and commit guards |
| [Authorization consistency](authorization-consistency.md) | Declared coordinated/external guarantees, revocation races and proposed transaction/retry handling |
| [Authorized queries](authorization-queries.md) | Separate detail/free-busy results, field groups, no-total pages and proposed filtering/cursors |
| [Authorization operations](authorization-operations.md) | Proposed action/target matrix, confirmed permission separations and composition examples |
| [Host authorization](host-authorization.md) | Host-supplied rules, module enforcement and trusted collection/object/change context |
| [Resource availability](adr/0006-resource-availability.md) | Proposed resource associations, free/busy semantics and privacy |
| [Alarm and notification boundaries](adr/0009-alarms-and-notification-boundaries.md) | Recommended calendar/notification/Flutter ownership and first-release alarm scope |
| [Architecture](architecture.md) | Module boundaries, proposed relationships and request flows |
| [ISO weeks and recurrence WKST](week-conventions.md) | Confirmed native ISO presentation, explicit RFC week starts and week-number examples |
| [Temporal core](temporal-core.md) | Implemented temporal foundations and bounded named-zone resolver, remaining temporal scope and validation |
| [Model catalog](models.md) | Proposed fields, relationships, storage/API boundaries, invariants and requirement coverage for all model areas |
| [Optional event feeds](http-event-feeds.md) | Approved optional module, publication policy/storage, secret URL lifecycle and HTTP profile |
| [Local development](development.md) | Pinned workspace, local setup/run/check commands and example boundaries |
| [Scaffold validation](scaffold-validation.md) | Commands actually run and limits of the initial milestone evidence |
| [Scaffolding plan](scaffolding-plan.md) | Confirmed walkthrough choices, installed-tool evidence and the first buildable milestone |
| [Compatibility](compatibility.md) | Full module/interchange profiles, subset feeds and independent scheduling evidence |
| [Standards scope](standards.md) | First-release RFCs, considered extensions and component/method boundaries |
| [RFC property coverage](rfc/README.md) | Latest feature-scope source: per-RFC properties, purpose, planned support and detailed constraints |
| [Automated tests and multiple instances](adr/0018-automated-example-and-multiple-instances.md) | Example host/app acceptance and concurrent Serverpod-instance requirements |
| [Roadmap](roadmap.md) | Delivery work packages, dependencies and acceptance checks |
| [First-version package preparation](first-version-packaging.md) | Package metadata, dependency order and publication dry-run results |
| [ADRs](adr/README.md) | Confirmed scope selections, rationale and proposed implementation details |
| [Documentation review](documentation-review.md) | Removed obsolete artifacts, reconciled conflicts and remaining design work |

Use the RFC tables as the latest feature-scope source when older narratives conflict; explicit newer maintainer instructions take precedence. The migration note records source limitations and is not a transcript. Requirements use stable identifiers so issues and tests can trace back to them.

## Diagram convention

Use Mermaid for documentation diagrams, including architecture, relationships, and request flows. Store diagram source directly in Markdown fenced code blocks labeled `mermaid` so it can be reviewed alongside the text. Keep diagrams consistent with the accompanying documentation and clearly label proposed designs.

- [First native calendar CRUD implementation and host integration](calendar-crud-implementation.md)

- [Calendar native presentation and scoped protocol text metadata](calendar-metadata.md)

- [Calendar links, categories, images and refresh hints](calendar-links-and-categories.md)

See [native protocol UID and modification time](calendar-protocol-identity.md) for the read-only identity/time increment under ADR 0052.

See [first native non-recurring events](native-single-events.md) for typed timing, separate lifecycle permissions, event storage and example behavior under ADR 0053.

See [native recurrence and occurrence previews](native-event-recurrence.md) for the next event increment under ADR 0054.

See [native occurrence timing editing](native-occurrence-timing.md) for single/future timing changes and single cancellation/restoration under ADR 0055.

See [per-calendar free/busy](calendar-free-busy.md) for the first bounded booking/fallback calculation under ADR 0056, with broader search scope still pending.

See [native working hours](native-working-hours.md) for scoped rule CRUD, recurring openings and integrated per-calendar composition under ADR 0057.

See [person/resource availability and common-free search](subject-availability-search.md) for host-resolved contributors, independent summary authority, bounded modes and unknown coverage under ADR 0058.

See [opening-occurrence edits and scoped availability metadata](availability-occurrences-and-metadata.md) for original-identity timing/skip/restore controls, exact categories and legal metadata contexts under ADR 0059.

See [native availability organizer, text parameters and private extensions](availability-publication-metadata.md) for scoped native editing and independent host approval under ADR 0060; interchange remains pending.

See [native availability versions, timestamps and envelope duration](availability-protocol-lifecycle.md) for ADR 0061, legacy baselines and unchanged-save behavior.

See [bounded iCalendar syntax foundations](icalendar-syntax.md) for strict input, immutable syntax, separate escaping and serialization limits under ADR 0062.

See [typed temporal wire values](icalendar-temporal-values.md) and [the first standalone VEVENT/VTIMEZONE adapter](icalendar-event-adapter.md) for the ADR 0063/0065 pure adaptation increments; authorized import/export and feeds remain pending.

See [recurring VEVENT masters](icalendar-recurring-masters.md) for ADR 0066 rule/set mapping, source/output normalization and shared candidate-work limits.

See [PERIOD-valued event additions](icalendar-recurring-masters.md#period-valued-rdate-additions) for ADR 0067 timed exceptional spans and their native-storage boundary.

See [occurrence timing and cancellation components](icalendar-occurrence-components.md) for ADR 0068 grouped master/override source-to-core adaptation and its proposed snapshot/inheritance profile.

See [standalone availability wire adaptation](icalendar-availability-adapter.md) for ADR 0069 source/profile validation, positive openings and bounded core composition inputs.

## Availability wire metadata increment, 2026-10-22

[Availability wire publication metadata](icalendar-availability-metadata.md) under [ADR 0070](adr/0070-availability-wire-metadata.md) now validates and preserves organizer, legal URL/class, repeated category/comment/contact groups and bounded trusted private extensions. This supersedes earlier pending/rejection wording only for this pure adapter slice. CONTACT remains source-only; authenticated database import/export, current host approval and feeds remain pending. The next selected import increment is create-only, rejecting existing protocol UIDs; updates/reconciliation remain separate.

## Availability import storage decisions, 2026-10-22

[ADR 0071](adr/0071-create-only-availability-import.md) records confirmed create-only availability import choices: extend storage to preserve the supported wire profile first, detect active UID conflicts within the destination calendar, retain source protocol versions separately from database import time/API revisions, require separate import authority plus per-definition create authority, and keep native opening UUIDs distinct from text protocol UIDs. [The storage/import contract](availability-import.md) proposes models, migration, authorization, atomicity and validation gates. These extensions and the import endpoint remain unimplemented; physical/API mechanics still require review.

## Availability storage prerequisite increment, 2026-10-22

[ADR 0072](adr/0072-source-preserving-availability-storage.md) and [the storage guide](availability-storage.md) implement source-preserving availability prerequisites: text protocol UIDs with native UUID separation, grouped categories/read-only CONTACT, availability PERIODs, source component versions and data-preserving upgrades. Native edits/calculation enforce the expanded state; pure conversion supplies no host authority or database import. Authenticated create-only import remains the next batch under ADR 0071.


## Authenticated availability export, 2026-10-22

[ADR 0074](adr/0074-authenticated-availability-export.md) and [the export guide](availability-export.md) add current-state standalone availability output. The maintainer selected explicit definitions from one calendar and all-or-nothing authorization/availability. Require independent export and raw-read rights with full immutable selection context, reauthorize after serialization, preserve the supported component data and generate full-horizon pinned VTIMEZONE definitions. Native skip/restoration state, missing component checkpoints, duplicate opening source UIDs across selected definitions and over-limit/out-of-profile state reject explicitly. Export is a read with no revision/time changes and no HTTP feed or scheduling side effects. This supersedes export-pending wording only for the declared availability slice; source reconciliation, other component import/export, feeds and external-client interoperability remain pending.


## Availability replacement contract, 2026-10-22

[ADR 0076](adr/0076-availability-replacement-implementation.md) implements the scoped [availability replacement operation](availability-update.md#implemented-operation): private active-row source baselines, revision-bound explicit selections, exact source UID matching, local-conflict rejection, equal/lower source sequence handling, stable matching opening UUIDs and true authorized no-ops. Replacement requires import, dedicated replacement and current raw-read authority plus applicable edit rights, with final full-batch and organizer/extension checks. Changed members retain exact incoming protocol timestamps/omissions and atomically update their baseline/revision with one scope generation bump. Old/native-created rows have no assumed baseline. Adoption/overwrite, mixed upsert, broader source synchronization, feeds and scheduling remain separate.

## Privacy-safe VFREEBUSY export, 2026-10-22

[ADR 0077](adr/0077-privacy-safe-calendar-freebusy-export.md) and [the VFREEBUSY export guide](freebusy-export.md) add authenticated per-calendar UTC snapshots, using complete booking/working-hours coverage and independent export/query/source-projection authority. Unknown coverage rejects rather than appearing free. Output contains classified periods, fresh snapshot identity/time and bounds, without private source details or IDs. Current authority is repeated after serialization; stored state is unchanged. Subject/common-free export, scheduling, HTTP feeds and external-client interoperability remain separate.


## Event import contract, 2026-10-22

[ADR 0078](adr/0078-create-only-event-import-and-storage.md) and [the event import contract](event-import.md) confirm storage extension before create-only VEVENT import: destination-active exact UID conflicts, retained independent source versions/omissions, separate import/create/lifecycle rights, native CONFIRMED for omitted STATUS with source omission retained, and a private active-row source baseline from the first import. Decoded components are preserved while envelope/zone presentation is regenerated. Actual native component changes advance versions; identical normalized saves keep protocol state; annotations require explicit changes; legacy local initialization invents no import history. This is the historical contract record. ADRs 0079 and 0080 now implement scoped storage and create-only import; concrete mechanics remain under draft review, and event export/replacement remains separate.


## Create-only event import, 2026-10-23

[ADR 0080](adr/0080-authenticated-create-only-event-import.md) and [the implemented import guide](event-import.md#implemented-create-only-operation) add authenticated full-file create-only VEVENT import. Require separate import/create authority and lifecycle permission for cancelled masters/single occurrences, using immutable full-batch actual-parent context and final transaction checks. Preserve supported source semantics/versions and a private active-data baseline; exact active UID conflicts are destination-local. Return only final-approved minimal receipts, with no implied detail access. The schema is unchanged from ADR 0079. Event export, replacement/adoption, feeds, scheduling and alarms remain separate.


## Current-state event export, 2026-10-23

[ADR 0082](adr/0082-authenticated-current-event-export.md) and [the export guide](event-export.md) implement explicit revision-bound complete series from one calendar. Require separate export permission and all supported read-disclosure groups, with complete selection context and repeated post-serialization checks. Generate current supported semantics and pinned zones, excluding historical baseline/native storage metadata. Reject unrepresentable cancellation restoration state and any decoded current-state mismatch; never silently normalize or redact. Export is read-only; source replacement, feeds, scheduling and alarms remain separate.


## Native task increment, 2026-10-23

[ADR 0084](adr/0084-first-native-task-implementation.md) and [native task documentation](native-tasks.md) implement the confirmed ADR 0083 non-recurring CRUD/assignment/progress choices. Typed undated/DATE/UTC/named-zone tasks use independent host operations/disclosure, optimistic revisions, opaque pagination and content-free deletion markers. Completion is 100 percent with server whole-second UTC time; cancellation preserves percentage and clears current completion time; reopening resets to 0. Tasks never book time. Recurrence/history, task-specific filters, VTODO interchange, scheduling and alarms remain pending. This scoped increment supersedes earlier blanket statements that durable tasks are entirely unimplemented.


## Recurring task increment, 2026-10-23

[ADR 0086](adr/0086-durable-task-recurrence-implementation.md) and [recurring tasks](recurring-tasks.md) extend the initial native task slice with canonical recurrence, bounded start-based previews, independent original-occurrence progress and retained transition history. Reject orphaning pattern edits and ambiguous conversion from previously progressed or unknown legacy tasks. Retain history while active and scrub it at deletion. Preview/history have independent host operations/current timing/progress disclosure and isolated opaque history pages without totals. VTODO interchange, task timing/content exceptions, all-series lifecycle actions, scheduling and alarms remain separate. This scoped increment supersedes older non-recurring-only implementation statements.


## Standalone VTODO master wire increment, 2026-10-23

[ADR 0088](adr/0088-vtodo-wire-master-implementation.md) and [the pure task adapter](icalendar-task-adapter.md) add bounded undated/DATE/UTC/named-zone VTODO masters with recurrence, basic annotated text/priority and independently optional source progress/checkpoints. Preserve source values rather than imposing native progress defaults; validate exact full-horizon zones and reject unsupported occurrence components, PERIODs, alarms, scheduling and unprofiled metadata. This is a pure parser/serializer, without native database import/export or assignment/history inference. Those services and richer task wire profiles remain pending.

## VTODO progress occurrence wire increment, 2026-10-23

[ADR 0090](adr/0090-vtodo-occurrence-component-implementation.md) implements the confirmed [ADR 0089](adr/0089-vtodo-occurrence-component-contract.md) same-file-master and progress-only profile. The [pure task adapter](icalendar-task-adapter.md) links exact retained original identities to projected milestones and inherited text/priority while preserving raw source omissions, independent optional progress/checkpoints and component order. Reject detached, duplicate, excluded/absent/profile-mismatched originals, timing/content differences and RANGE. Aggregate membership work is bounded per master and shared across the file. This supersedes older blanket occurrence-wire-pending notes only for this slice; richer task metadata, native exceptions, authenticated database import/export, alarms and scheduling remain separate. No native history is invented and no external-client interoperability is claimed.

## VTODO text/link wire increment, 2026-10-23

[ADR 0091](adr/0091-vtodo-text-and-link-metadata.md) and [the task adapter](icalendar-task-adapter.md#text-and-link-metadata) now add source-preserving CLASS, HTTP/HTTPS URL and grouped CATEGORIES/COMMENT/CONTACT with legal annotations. Linked progress occurrences inherit omissions and reject explicit metadata differences; retain source grouping, duplicates and presence. Limits use the existing file-wide task budget and bounded per-component counts. No URI retrieval, host authority, native CONTACT editor or database import/export follows. Organizer/attendee, relationships, attachments and alarms remain separate profiles. This supersedes older metadata-pending notes only for this slice; native metadata editors/search and client interoperability remain unimplemented.

## VTODO source participant wire increment, 2026-10-23

[ADR 0092](adr/0092-vtodo-source-participants.md) and [the task adapter](icalendar-task-adapter.md#inert-source-participants) now preserve organizer/attendee source addresses and bounded standard parameters, ordered address lists, exact spelling and source presence. Explicitly named effective attendee defaults/fallbacks remain distinct from raw values and task progress. Occurrence omissions inherit; explicit differing participant state rejects. Source claims never map themselves to native assignees/host identities, prove membership/authority, fetch directories or send messages. This supersedes earlier participant-wire-pending notes only for this inert profile. Native participant editing, authenticated task interchange, relationships/attachments/alarms and all VTODO scheduling remain separate.

## VTODO source reference wire increment, 2026-10-23

[ADR 0093](adr/0093-vtodo-source-references.md) and [the task adapter](icalendar-task-adapter.md#unresolved-relationships-and-inert-attachments) now preserve basic unresolved RELATED-TO UID references and URI-only ATTACH/FMTTYPE metadata. Keep missing/self/cyclic references as data, source order/duplicates/presence and matching occurrence inheritance. No native graph edges, identity resolution, file access, fetching or workflow follows. Binary/data payloads and extended relationship semantics reject. This supersedes older basic relationship/attachment-wire-pending notes only for this pure task slice; native editors/graph rules, extended metadata, alarms and authenticated task import/export remain separate.

## VTODO DISPLAY alarm wire increment, 2026-10-23

[ADR 0094](adr/0094-vtodo-display-alarm-source-profile.md) and [the task adapter](icalendar-task-adapter.md#unarmed-display-alarm-definitions) now preserve unarmed DISPLAY source alarms, relative task start/due or absolute UTC triggers, bounded paired repeats and optional source UID/ACKNOWLEDGED. Validate typed anchor presence and matching occurrence inheritance, with shared file/text budgets and exact portable duration bounds. No native recipient/consent/action/history or delivery is inferred; no firing instants are generated. Snooze relationships, event alarms, activation authorization, native storage/runtime and notification integration remain separate. This supersedes older blanket task-VALARM rejection only for this source slice; no runtime/client interoperability follows.

## VTODO sibling snooze source increment, 2026-10-23

[ADR 0095](adr/0095-vtodo-snooze-source-profile.md) and [the task adapter](icalendar-task-adapter.md#bounded-source-snooze-links) extend unarmed DISPLAY definitions with exact same-VTODO sibling SNOOZE links: own UID, absolute UTC trigger, acknowledged original and no repeats/chains/detached borrowing. Preserve source state/order and occurrence inheritance without native actions, consent, delivery or history. This supersedes older blanket snooze-wire rejection only for this structural source slice; event/native snooze, activation/privacy/runtime and notification integration remain pending.

## Source-preserving native task progress prerequisite, 2026-10-23

[ADR 0096](adr/0096-source-preserving-native-task-progress.md) and [the progress guide](task-source-progress.md) now preserve independently optional status/percentage/completion in native JSON/API values. Native commands explicitly produce agreed states; read/content edits retain source combinations. Recurring originals without a row use the complete master progress; sparse rows replace it without merging. No imported history is invented. Generated clients and Flutter handle absence explicitly. Full task source metadata/version/baseline storage and authenticated import/export remain separate; this supersedes older mandatory-progress/neutral-master read claims only for this prerequisite.

## Task import contract and source-storage proposal

[ADR 0097](adr/0097-create-only-task-import-contract.md) records create-only import, independent gates/source versions/private baseline and the confirmed unknown prior-progress checkpoint. [ADR 0098](adr/0098-task-source-storage-model.md) and [the storage guide](task-source-storage.md) record the implemented typed source-retention prerequisite. [The import contract](task-import.md) remains distinct from an implemented endpoint; task import/export, native alarm activation and scheduling remain pending.

## Source-preserving task storage increment, 2026-10-23

[The storage guide](task-source-storage.md) records the ADR 0098 current source metadata/component-version and private-baseline prerequisite. Source values remain read-only, inert and unarmed; assignment-only edits keep protocol versions unchanged and occurrence progress versions its own component. Native projections must agree with source state, and incompatible edits reject. This supersedes the immediately preceding storage-pending/proposal notes only for the scoped storage increment; task import/export, native metadata editors, alarm runtime and external-client evidence remain separate.

## Create-only task import increment, 2026-10-23

[ADR 0099](adr/0099-authenticated-create-only-task-import.md) and [the import guide](task-import.md#implemented-create-only-operation) add authenticated atomic task import, independent import/create/progress gates, complete immutable source proposals, private baselines and final-approved minimal receipts. Preserve independent source progress/versions and unknown prior history; source participants/alarms remain inert. Task export/replacement, metadata editors and alarm activation remain separate.

## Current task export increment, 2026-10-23

[ADR 0100](adr/0100-authenticated-current-task-export.md) and [the task export guide](task-export.md) add read-only current-state standalone VTODO output with explicit revision-bound complete-series selection. Export requires independent export, full ordinary task disclosure and rich-source-read authority, checked again after serialization. Preserve supported source metadata/progress/versions; exclude private baselines, native assignments/history and alarm activation. Native exceptions, source replacement/adoption, feeds/runtime and external-client evidence remain separate. This supersedes older task-export-pending wording only for this bounded profile.

## Single task occurrence timing, 2026-10-23

[ADR 0101](adr/0101-single-task-occurrence-timing.md) and [the timing guide](task-occurrence-timing.md) extend the scoped native/wire task profile with single complete timing replacements, effective-start previews and progress/history preservation. Explicit DTSTART replaces complete occurrence timing; absent DUE/DURATION clears the deadline. Capture current progress for a new own component without adding history, and reject incompatible retained alarm anchors. Task source baselines advance to v2; older imports require explicit reimport, without automatic repair or development reset. This supersedes earlier progress-only/timing-pending wording for this slice only. Future timing/content, source reconciliation, feeds/runtime and client evidence remain separate.

## Task future timing, 2026-10-23

[ADR 0102](adr/0102-task-future-timing.md) and [the future timing guide](task-future-timing.md) extend single timing with absolute civil shifts, replacement deadline forms and independent single edits. VTODO RANGE=THISANDFUTURE propagates timing only; independently optional source progress belongs only to the anchor. Preserve every original/progress/history record, reject orphaning edits and conflicting timing scopes, and keep source alarms unarmed. Nullable storage and canonical true-or-absent source flags preserve valid non-range v2 baselines. This supersedes earlier future-timing-pending/RANGE-rejection notes for this bounded profile; content/future cancellation, reconciliation, feeds/runtime and client evidence remain separate.

## Selected task occurrence content, 2026-10-23

[ADR 0103](adr/0103-single-task-content-overrides.md) and [the content guide](task-occurrence-content.md) add selected-field set/clear/inherit for summary, description, location and priority. Omitted fields follow the series; explicit source values stay pinned. RANGE content/progress apply only to the anchor while timing propagates. Opt-in preview groups independently protect effective values and override presence. Preserve progress/history and own versions; source baselines advance to v3 for the changed repetition policy, with explicit recreation/reimport of older imports and no development reset. This supersedes earlier blanket task-content rejection/pending and v2 compatibility notes for this later scoped increment. Future content, source reconciliation, feeds/runtime and client evidence remain separate.

## Unarmed event source alarms, 2026-10-24

[ADR 0110](adr/0110-unarmed-event-source-alarms.md) now extends the supported source profile with [unarmed VEVENT DISPLAY alarms and bounded sibling snoozes](event-source-alarms.md). Nullable immutable server-only alarm/duration DTOs use existing metadata JSON, without table changes or a migration. Existing event-source-v2 baselines remain compatible. Separate `readEventSource` authority protects export/replacement and final/no-op checks; ordinary projections hide this data. Native edits preserve definitions and reject incompatible explicit-END anchor changes atomically. Source UID/ACKNOWLEDGED/SNOOZE are unverified data, never recipients, authority or native actions. This supersedes earlier event-alarm rejection/pending wording only for this source-preservation slice. Native personal definitions/editors, adoption, planning, delivery, feeds and client interoperability remain separate requirements.


## Native personal alarm definitions, 2026-10-24

[ADR 0111](adr/0111-native-personal-alarm-definitions.md) adds [private native event/task timing definitions and example editors](native-personal-alarms.md). The host resolves the current recipient; requests cannot select another. Independent alarm permissions, actual parent/current/proposed context, final recipient checks and revisions protect one bounded private table. Shared edits retain incompatible definitions as needing attention; parent deletion scrubs all recipients atomically. Private writes leave item/protocol versions, source baselines and public scope generation unchanged. All definitions remain unarmed; imported-alarm adoption, actions, planning and delivery remain required separate work. Concrete mechanics remain draft review material.

- [Native personal alarm actions and private activity pages](native-alarm-actions.md)


## Reusable live notification increment, 2026-10-25

[ADR 0114](adr/0114-reusable-notification-delivery.md) approves the generic three-table storage/defaults and live-reminder profile. The [delivery guide](reusable-notification-delivery.md) describes durable idempotent acceptance, fenced retry/publication, fresh authorized source projection and the example Redis/Flutter streaming path. This supersedes earlier unconnected-delivery/scaffold-only wording for this scoped increment; the full local batch checks passed, with actual evidence recorded in the validation guide. Imported alarms remain unarmed; provider delivery, adoption and the remaining first-release requirements stay separate.


## Timing-only source alarm adoption, 2026-10-25

[ADR 0115](adr/0115-timing-only-source-alarm-adoption.md) implements [explicit master-timing copying](imported-alarm-adoption.md) into new unarmed personal definitions, using current authorized item text. It reuses existing storage without a migration and enforces source-read/adopt/create rights, actual parent revisions and trusted recipients. This supersedes earlier adoption-pending wording only for this bounded flow. Source text/UID/acknowledgement/snooze state stays inert; broader profiles, private exports and release gates remain separate. Full local batch validation passed; see the validation record for exact evidence.


The approved [native organizer cancellation increment](adr/0123-explicit-native-organizer-cancellation.md) now extends [the runtime guide](native-organizer-scheduling.md#explicit-cancellation-and-reopening) with explicit CANCEL/reopening, draft isolation and existing bounded delivery storage. See validation for actual test results; broader scheduling remains separate.


Accepted [recurring organizer masters and whole-series cancellation](adr/0124-recurring-organizer-masters.md) now extend [the runtime](native-organizer-scheduling.md#recurring-masters) using existing native patterns, source codecs and delivery storage. Occurrence-component publication remains a separate required increment; see validation for actual evidence.


Accepted [scheduling-only field projection](adr/0125-scheduling-occurrence-field-projection.md) has a pure candidate helper that makes missing required inherited values explicit while retaining source state and native inheritance. The durable supported-bundle integration follows under accepted ADR 0126; reset/instance cancellation remain separate.

Accepted [independent outgoing occurrence versions](adr/0126-independent-occurrence-publication-versions.md) now extend the scoped runtime with bounded complete REQUEST bundles, private checkpoints in existing storage, cancellation/reopening floors and complete-message host approval. Native versions/inheritance remain separate; no schema change is needed. See the organizer guide and validation for the supported/rejected profile and actual evidence.

Accepted [ADR 0127](adr/0127-retained-occurrence-reset-projections.md) implements retained single/future reset projections with bounded v3 checkpoints and explicit optional-text clearing. Native inheritance and ordinary export stay canonical; later publications re-project current values under retained original identities. Removed membership/kind changes and individual cancellation remain unsupported. See the organizer guide and validation for actual scope/evidence.

Accepted [ADR 0128](adr/0128-explicit-single-occurrence-cancellation.md) adds scoped historical single-occurrence cancellation with preserved drafts, exact native matching, terminal-prior-delivery gating and self-contained v4 cancellation state. The generated request/status and host context are implemented; no table/migration is added. Individual restoration, range cancellation, concurrent partial coordination and real mail remain separate. See runtime and validation for the checked scope.

Accepted [ADR 0129](adr/0129-explicit-occurrence-restoration.md) adds published-value individual restoration, exact native flag removal, separate authority, serialized delivery and v5 active/restored version history in existing storage. Complete REQUEST publication can resume only after no individual cancellations remain and all retained originals validate against the proposed native series. No table/migration, timing pinning, real mail or external-client claim is added; see runtime and validation for checked scope.

## Retained-cancellation reopening

Accepted ADR 0130 implements published-series reopening with retained individual cancellations. Its explicit API, publication-only masks, full-message restoration and bounded v6 state extend ADR 0129 without changing canonical import/export/feeds or adding tables. See runtime and validation for the implemented scope. See [ADR 0130](adr/0130-preserved-cancellations-reopening.md).

## Authenticated attendee replies

Accepted ADR 0131 adds trusted non-recurring attendee REPLY ingress, separate response/source authority, three private tables, bounded retention and a synthetic example. Current/prior/unknown responses remain distinct and stale replies never apply automatically. Recurrence, other inbound methods, MIME and real-client evidence remain separate. See [the reply guide](authenticated-attendee-replies.md) and [ADR 0131](adr/0131-first-authenticated-attendee-replies.md).

## Recurring master replies

Accepted [ADR 0132](adr/0132-recurring-master-attendee-replies.md) extends trusted organizer-side REPLY to recurring masters. The runtime resolves the actual master from validated self-contained publication evidence, including partial messages and v6 exclusion masks; it preserves private native drafts, complete host context and source distinctions. Responses describe the whole series, never inferred instance acceptance. Master-changing commits update source inactivity atomically; unchanged master versions retain ordering across occurrence publications. Existing tables/caps are reused with no migration. Generated views add `recurring`; trusted adapters receive the complete published message, selected master and carrier kind. Validation evidence is recorded separately. Instance/range replies, other inbound methods and mail remain required separate work.

## Single-instance replies

Accepted [ADR 0133](adr/0133-single-instance-attendee-replies.md) adds scoped trusted single-instance replies to any validated published original, with effective single/range/master versions and separate target response state. Existing reply tables gain source targetKey/originalStart/targetBasisKey and response targetKey, with a meeting/attendee/target uniqueness index. Legacy rows default to master; an explicit newer Save and notify upgrades legacy publication version profiles. New outgoing components cannot reuse earlier effective versions, range applicability changes advance affected versions, and native inheritance/source versions stay separate. Host contexts identify the exact original, selected component and effective occurrence; no source identity grants authority. Instance queries and private source review remain independently authorized. RANGE replies, broader inbound methods and mail remain separate. Validation evidence is recorded separately.

## Event descriptive fields

Accepted ADR 0134 adds the scoped native/ordinary VEVENT descriptive-field increment: exact decimal coordinates, optional priority and preserved resource groups, with separate editing/disclosure and effective scheduling versions. See [the implementation guide](native-event-descriptive-fields.md) and validation evidence. Resource labels grant no booking or authority; external rendering/mail evidence remains separate.

## Native item text/link metadata

Accepted ADR 0135 adds selected-field native event/task URL, classification, category and comment editors with independent disclosure, retained source groups/baselines and effective outgoing versions. CONTACT remains import-only; category search remains separate. See [the implementation guide](native-item-text-metadata.md) and scoped validation evidence.

## Event/task category search

Accepted [ADR 0136](adr/0136-authorized-item-category-search.md) implements exact per-calendar master-category filtering with independent disclosure and opaque criteria-bound continuation. The ADR 0135 editors remain separately authorized.

Accepted ADR 0136 implements scoped per-calendar event/task master-category filtering with authorized category disclosure, immutable host query context, criteria-bound opaque continuations and Flutter Apply/Clear. See [the matching/privacy/limit guide](item-category-search.md) and batch validation. This supersedes earlier search-pending statements only for this bounded profile; broader queries and external interoperability remain separate.

## Incoming invitation review

The maintainer confirmed a private review queue before adding a new authenticated invitation to a calendar. [ADR 0137](adr/0137-trusted-invitation-intake-and-review.md) implements the approved trusted non-recurring REQUEST intake/review/dismissal batch, including three private tables and bounded retention. Calendar adoption, updates, responses and mail follow separately; receipt alone never books time or sends a reply.

Accepted ADR 0137 implements bounded trusted non-recurring REQUEST intake and private review/dismissal, with separate source access, retained source ordering/receipts and three private tables. Receipt creates no calendar event, booking or reply. See [the implementation and limits](invitation-intake-and-review.md); calendar adoption, updates, recurrence/CANCEL and mail remain separate.

- [Explicit invitation calendar addition](invitation-calendar-adoption.md): stable local copy, atomic writes, authority and retention limits.

- [Explicit linked invitation updates](linked-invitation-updates.md): conflict checks, current accepted source, immutable creation and latest-result retry limits.

- [Cancellation intake/private review](invitation-cancellation-review.md): source kind, authority, known correlation, ordering and unchanged native state.

- [Explicit linked cancellation/reopening](linked-invitation-cancellation.md): clean baseline, status/version projection, accepted kind and stable action retries.


- [Decoded iMIP calendar-part API/profile](imip-calendar-parts.md): implemented pure semantic gate under accepted ADR 0142; whole-message MIME/transport and native authority remain separate.


- [MIME library evaluation](mime-library-evaluation.md) and [implemented synthetic outbound composition](outbound-imip-composition.md): accepted host-only composition remains separate from complete mail integration.


- [Bounded raw iMIP MIME extraction](raw-imip-extraction.md): accepted host-only framing/ambiguity/multipart/transfer profile, with native/provider authority and delivery separate.


[Host MIME ingress into existing invitation/reply handlers](host-imip-ingress.md) implements the accepted ADR 0145 example bridge, with native authority/receipts preserved and production provider verification still separate.


Accepted [ADR 0146](adr/0146-explicit-private-attendee-responses.md) adds [private attendee responses](private-attendee-responses.md): explicit non-recurring choices, host authority, durable synthetic delivery and independent calendar actions.

Accepted [ADR 0147](adr/0147-bounded-calendar-occurrence-queries.md) adds [bounded calendar-wide occurrence queries](calendar-occurrence-queries.md), separate from per-series previews and availability; complete batch evidence is recorded separately.


Accepted [ADR 0148](adr/0148-recurring-master-invitation-workflow.md) adds the scoped [recurring-master recipient workflow](recurring-master-invitations.md), with explicit review/calendar lifecycle and independent responses. Complete batch validation is recorded separately.

[Repository CI checks](continuous-integration.md) run documentation validation and the existing full runtime/two-host/recovery/Flutter checks on disposable GitHub runners. Hosted results belong to their tested commit; remaining release scope is unchanged.


Accepted [ADR 0149](adr/0149-trusted-single-instance-invitation-review.md) adds [single-instance invitation review](single-instance-invitation-review.md), separate typed targets, known-series membership and master-action guards. Instance application/replies remain separate; complete batch evidence is recorded independently.


Accepted [ADR 0150](adr/0150-pure-instance-invitation-projection.md) implements the [pure occurrence-application projection](instance-invitation-projection.md) prerequisite before durable target checkpoints. The confirmed clean-entire-series policy remains required for later explicit writes; the pure helper remains independent of the subsequently authorized durable service.

Accepted [ADR 0151](adr/0151-explicit-single-instance-invitation-application.md) groups explicit occurrence REQUEST/CANCEL application, one private acceptance table, independent versions/latest retries, deletion scrubbing and example/recovery evidence. The scoped [implementation](instance-invitation-application.md) includes the temporary master-composition guard and active copied-source retention; actual validation is recorded separately.

Accepted [ADR 0152](adr/0152-master-invitation-application-with-accepted-occurrences.md) supersedes that guard with explicit preserved-layer composition, revision fencing, independent authority and historical retries. Its conservative whole-cancellation version rule is an application safeguard; no broader interoperability follows.

[Master invitation/occurrence composition](master-invitation-occurrence-composition.md) describes the accepted ADR 0152 implementation, independent versions, orphan protection and historical retries.

Accepted [ADR 0153](adr/0153-explicit-single-instance-attendee-responses.md) implements selected known-instance participation replies with exact originals/source versions, fresh known-series checks, separate send/dispatch authority and existing durable response tables/limits. See [the scoped guide](single-instance-attendee-responses.md). Calendar actions remain independent; RANGE, arbitrary-original selection and real mail remain separate. Actual validation and external-client evidence are distinct.

Accepted [ADR 0154](adr/0154-trusted-range-invitation-review.md) implements scoped trusted THISANDFUTURE REQUEST/CANCEL intake and private review only, using existing invitation tables/limits with range-separated target keys, explicit source binding and independent receive authority. See [the range-review guide](range-invitation-review.md). Validation evidence is recorded separately. Calendar application, range responses, overlapping-range reconciliation and real transport remain separate required work; existing master/single behavior is not reinterpreted by range receipt.

Accepted [ADR 0155](adr/0155-pure-range-invitation-projection.md) implements a pure THISANDFUTURE REQUEST projection against accepted series values, preserving other components and independent versions with the existing timing/anchor-content profile. See [the scoped guide](range-invitation-projection.md). Actual validation is recorded separately. It adds no native write/API/schema; actual clean-baseline, range overlap/version coordination, future cancellation/restoration and participation require separate review. ADR 0154 range intake remains review-only.

Accepted [ADR 0156](adr/0156-explicit-range-invitation-application.md) implements explicit clean-series range REQUEST preview/application and preserved range components through master composition, using existing checkpoint storage with v3 JSON, independent range authority and protected view/API refinements. See [the scoped guide](range-invitation-application.md). Actual validation is recorded separately. Range CANCEL and participation actions still reject; future cancellation/restoration, range responses, same-anchor conversion and wider reconciliation remain separate.


[Accepted ADR 0157](adr/0157-pure-future-event-cancellation.md) implements the [pure event future-cancellation cutoff](event-future-cancellation-core.md), retaining timing exceptions and existing budgets. Durable range CANCEL/restoration and publication remain separate; actual validation is recorded independently.


## Native future cancellation/restoration

Accepted [ADR 0158](adr/0158-native-event-future-cancellation.md) implements a nullable start-only cancelledFrom in existing override JSON and typed cancelFuture/restoreFuture actions, with lifecycle authority, protocol bookkeeping, complete query/free-busy/reminder integration and Flutter. Restoration clears the whole cutoff using current retained timing/content and keeps individual cancellations. See [the implementation guide](native-event-future-cancellation.md). Masked export/feed/new REQUEST projections reject until faithful wire mapping exists; no new SQL storage/history is added. Actual validation is recorded separately. Incoming/outgoing range CANCEL and replies remain separate.


## Pure incoming range cancellation

Accepted [ADR 0159](adr/0159-pure-range-cancellation-projection.md) implements a separate pure cutoff candidate and independent cancellation source version, preserving retained master/occurrence data and versions. Incoming SEQUENCE must exceed all affected versions, including the underlying segment beneath an anchor single. See [the implementation guide](range-cancellation-projection.md) for the exact profile, floor, limits and omissions. Actual validation is recorded separately. No native write, accepted baseline, generated protocol, endpoint or wire export changes; durable range CANCEL/retry/composition/restoration remains separate.


## First durable range cancellation

[Accepted ADR 0160](adr/0160-first-range-cancellation-acceptance.md) implements explicit first incoming range-CANCEL acceptance with a separate private v4 layer, verified expected-native digest and cutoff-free ordinary baseline. Dedicated cancellation authority/API, protected views, atomic invalidation and exact write-free retries apply. New source applications temporarily reject after acceptance, including after local cutoff restoration; source composition/restoration remains separate. Existing component versions, SQL schema and retention caps are unchanged. See [the implementation profile](range-cancellation-acceptance.md) and actual validation for the supported boundary.


## Master composition with an accepted cutoff

[Accepted ADR 0161](adr/0161-master-updates-with-accepted-range-cancellation.md) implements bounded active-master REQUEST composition while preserving the accepted cutoff and rejecting orphaning/profile changes. Existing-table v5 JSON separates the frozen original cancellation basis from current composition bindings, with independent authority, protected master-view state and stable cancellation/master retries. The frozen basis retains superseded content until event deletion within existing caps. Whole-series lifecycle, new occurrence applications and source restoration remain guarded. See [the implementation profile](range-cancellation-master-composition.md) and actual validation.


## Master lifecycle preserving the range cutoff

[Accepted ADR 0162](adr/0162-master-lifecycle-with-accepted-range-cancellation.md) implements explicit whole-series CANCEL/reopening while preserving the accepted range cutoff, canonical exceptions and original source receipts. Existing JSON v6 binds current master kind/composition separately from frozen cancellation evidence. The conservative whole-CANCEL floor includes the historical range version; existing APIs/views/SQL and caps are reused. Source-cutoff restoration and new occurrence applications remain separate. See [the implementation profile](range-cancellation-master-lifecycle.md) and actual validation.

## Master lifecycle after source range restoration

[Accepted ADR 0166](adr/0166-master-lifecycle-after-source-range-restoration.md) supports explicit whole-series cancellation/reopening with a clear native cutoff and preserved individual cancellations. Existing JSON v9 binds current kind/status independently from frozen restoration proof, with strict conservative source floors, complete authority checks and stable historical retries. No SQL/API/cap expansion. See [the profile](restoration-master-lifecycle.md); new range transitions and remaining scheduling stay separate.

## Single-instance applications after restoration

[Accepted ADR 0167](adr/0167-single-instance-applications-after-source-range-restoration.md) adds explicit active-master single REQUEST/CANCEL with effective-component freshness and latest-only occurrence receipts. Existing JSON v10 binds current targets beside unchanged frozen restoration proof, preserving subsequent master lifecycle and independent permissions under unchanged caps. See [the profile](restoration-single-applications.md); new range transitions and remaining scheduling stay separate.

## Range updates after restoration

See [the approved implementation](restoration-range-applications.md). Grouped checks include restoration_range_application_test.dart, the --restored-ranges two-host recovery profile, generated-client/feed coverage and the connected --range-applications Flutter journey. Actual conclusions are recorded separately in [validation](scaffold-validation.md).

See the [Serverpod 4.1 upgrade record](serverpod-4.1-upgrade.md) for the current patch and earlier validation.

## Pure post-restoration range cancellation prerequisite

[Accepted ADR 0169](adr/0169-pure-range-cancellation-after-source-restoration.md) implements a separate pure re-cancellation helper and explicit historical-restoration sequence floor alongside the affected-component floor. It preserves timing/content/flags/versions with one shared bounded projection path and tests repeated pure cancellation/restore-only cycles. See [the scoped profile](range-recancellation-projection.md). No database, checkpoint, generated endpoint, retention or durable guard change follows; repeated authenticated cycles remain separate.

## Grouped durable range cycles

[Accepted ADR 0170](adr/0170-bounded-repeated-source-range-cycles.md) implements [bounded repeated source range cycles](bounded-source-range-cycles.md): explicit cancellation/restore-only controls, continued composition/lifecycle, flat v12 retained evidence, unchanged byte/slot/shared-work caps and protected active-cutoff views. Historical proof stays private until deletion; capacity exhaustion rejects without compaction. Actual validation is recorded separately. No SQL migration or real mail is added.


## Pure outgoing range-cancellation projection

[Accepted ADR 0171](adr/0171-published-range-cancellation-bundles.md) implements [pure published range-cancellation bundles](published-range-cancellation-bundles.md): a primary suffix target plus explicit later-component cancellations, exact originals, conservative whole-basis version bounds and shared bounded validation. It proves no accepted publication history or authority and adds no native mutation, SQL/generated endpoint, restoration or delivery. Existing outgoing runtime guards remain; actual validation is recorded separately.

## Durable outgoing range controls

[Accepted ADR 0172](adr/0172-durable-published-range-controls.md) groups explicit published suffix cancellation/restoration, repeated cycles, preserved individual cancellations and private drafts, independent authority, bounded outgoing v7 current-state checkpoints in existing columns, and generated-client/Flutter/synthetic-delivery validation. The maintainer confirmed faithfully restorable anchors initially; the maintainer explicitly approved the grouped model/API/checkpoint mechanics on 2026-11-04. The scoped runtime, generated clients and Flutter controls are implemented; there is no SQL change or real mail. Active-cutoff lifecycle restrictions and conservative native revision ownership are approved for this increment; local grouped runtime validation passed; exact-head hosted readiness is recorded separately.

The scoped implementation is described in [published range controls](published-range-controls.md); local grouped validation passed, with full exact-head hosted checks remaining a separate readiness gate.

## Proposed initial bundled REQUEST adoption

[Proposed ADR 0173](adr/0173-initial-bundled-invitation-adoption.md) closes the first-invitation producer/recipient gap with full REQUEST-bundle review and atomic one-event calendar adoption. It proposes a requestBundle kind, one immutable private link-profile boolean plus read-only receipt/host evidence, dedicated bundle authority, preserved source components/versions and guarded older paths. Existing limits and synthetic transport remain. Different subsequent messages/known-series updates, bundle replies/cancellations and vector reconciliation remain required separately; this is not implementation or full scheduling completion.


Accepted ADR 0184 extends outgoing information publication with supported single/future occurrence components, independent versions and retained reset projections. Flat v2 proof reuses existing columns; strict v1 reads/retries/dispatch and all complete-message/source/native permissions remain. It adds no SQL/generated API field and leaves native inheritance unchanged. Incoming component packets, individual/range information cancellation, unrepresentable new content-only exceptions and real mail remain guarded. See [the profile](native-event-information-publication.md) and [actual validation](validation-information-occurrence-publication.md).

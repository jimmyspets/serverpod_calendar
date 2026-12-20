# Architecture decision records

The retained ADRs distinguish confirmed scope from proposed implementation details. The later retained ADRs record explicit maintainer scope selections separately; formal ADR acceptance remains pending. The RFC tables are the latest feature-scope source, with newer explicit maintainer instructions taking precedence. Current maintainer requirements are distinct from proposed implementation policies and the inaccessible earlier chat. ADRs 0002 and 0003 were revised on 2026-10-19 to replace the initial UTC-only/non-recurring and owner-only proposals.

| ADR | Topic | Status |
| --- | --- | --- |
| [0001](0001-module-boundaries.md) | Serverpod module with independent core and format adapter | Proposed |
| [0002](0002-compatibility-and-time.md) | Named zones, recurrence and explicit calendar profile | Proposed |
| [0003](0003-owned-storage-and-concurrency.md) | Authorized transactional storage and revision conflicts | Proposed |
| [0004](0004-subscription-feeds.md) | Secret subscription URLs, combined feeds and ETags | Proposed |
| [0005](0005-external-subjects.md) | External subjects and host authorization | Proposed |
| [0006](0006-resource-availability.md) | Resource calendars and free/busy availability | Proposed |
| [0007](0007-scheduling-and-email.md) | iTIP scheduling and iMIP mail adapters | Proposed |
| [0008](0008-module-clients-tasks-and-search.md) | Native module/Flutter interfaces, tasks, subset feeds and availability search | Proposed |
| [0009](0009-alarms-and-notification-boundaries.md) | Alarm semantics, reusable notifications and Flutter push integration | Proposed |
| [0010](0010-rfc5545-property-decisions.md) | Interactive RFC 5545 property decisions and implementation details | Proposed implementation; selected scope confirmed |
| [0011](0011-defer-vtodo-scheduling.md) | Defer VTODO iTIP/iMIP; retain native tasks and standalone interchange | Confirmed scope; implementation proposed |
| [0012](0012-calendar-availability-policy.md) | Availability profile, fallback, separate results and authenticated rule access | Scope and summary intersection confirmed; implementation proposed |
| [0013](0013-gregorian-only.md) | Gregorian calendar system only | Confirmed scope; implementation pending |
| [0014](0014-rfc-extension-decisions.md) | Calendar metadata and extension profiles | Selected scope confirmed; implementation pending |
| [0015](0015-restricted-imip-profile.md) | Restricted iMIP profile; defer S/MIME | Confirmed scope; implementation pending |
| [0016](0016-subscription-http-profile.md) | Subscription HTTP profile review | Selected scope confirmed; implementation pending |
| [0017](0017-profile-review-clarifications.md) | Recurring tasks, known zones and deferred standalone free/busy import | Confirmed scope; implementation pending |
| [0018](0018-automated-example-and-multiple-instances.md) | Automated example host/app testing and multiple active Serverpod instances | Confirmed requirements; implementation proposed |
| [0019](0019-model-contracts.md) | Logical model catalog, storage/API separation and durable lifecycle records | Proposed |
| [0020](0020-notification-delivery-scope.md) | Reusable notification module and example streaming; external platform providers | Maintainer-confirmed scope; implementation proposed |
| [0021](0021-initial-workspace-scaffold.md) | Concrete package workspace, local example authentication and test harness | Proposed implementation; walkthrough choices confirmed |
| [0022](0022-utc-query-window-foundation.md) | Pure Dart UTC query-window operations and bounded implementation scope | Proposed implementation; foundation verified |
| [0023](0023-gregorian-date-only-values.md) | Gregorian date-only values and selected 0001–9999 year range | Year range confirmed; foundation verified |
| [0024](0024-civil-date-time-values.md) | Native civil precision, fractional export rejection and leap-second profile | Precision/leap choices confirmed; core value verified |
| [0025](0025-bounded-named-zone-resolution.md) | Pinned, bounded named-zone resolution, DST policies and coverage errors | DST/identifier/envelope choices confirmed; bounded resolver verified |
| [0026](0026-gregorian-calendar-day-arithmetic.md) | Gregorian day addition, signed distances and weekdays | Proposed implementation; date profile unchanged |
| [0027](0027-calendar-duration-values.md) | Unit-preserving signed durations and native microsecond precision | Precision/export choice confirmed; value implementation proposed |
| [0028](0028-duration-application.md) | Date-only application and calendar-first zoned durations | Calendar-first policy confirmed; API implementation proposed |
| [0029](0029-date-recurrence-rule-values.md) | Immutable date-only recurrence rule parameters and validation | Filter normalization confirmed; broader API proposed; generator in ADR 0030 |
| [0030](0030-bounded-date-recurrence-generation.md) | Bounded initial DATE-only occurrence generation and explicit limits | Mismatched-start rejection confirmed; initial subset tested; API proposed |
| [0031](0031-date-recurrence-week-numbers.md) | DATE-only yearly week-number generation and boundary semantics | Implementation proposed; native evidence separate from protocol support |
| [0032](0032-iso-week-convention.md) | ISO 8601 native week numbering and Monday first day | ISO native convention and honoring explicit RFC WKST confirmed |
| [0033](0033-date-recurrence-sets.md) | Bounded DATE-only recurrence sets and inclusion/exclusion precedence | Earlier inclusions confirmed; set/API implementation proposed |
| [0034](0034-native-iso-week-fields.md) | Native ISO week-year, week and weekday projection | Confirmed convention; API implementation proposed |
| [0035](0035-date-only-event-spans.md) | DATE-only event bounds, exclusive ends and preserved duration/default intent | Scoped API implementation proposed; broader span contracts pending |
| [0036](0036-date-event-series-overlap.md) | Bounded DATE-only event-series overlap with earlier-start lookback | Scoped API implementation proposed; timed/override/service integration pending |
| [0037](0037-date-only-single-occurrence-exceptions.md) | DATE-only identity, cancellation/replacement and bounded overlap batch | Batch authorized; native policies/API proposed; timed/range/service work pending |
| [0038](0038-date-only-this-and-future-timing.md) | DATE-only THISANDFUTURE shifts, spans and bounded overlap batch | Selected range scope; native timing API/policies proposed; service/wire work pending |
| [0039](0039-exact-utc-duration-and-event-spans.md) | Exact UTC duration application, spans/points and query lengths | Native API/precision correction proposed; timed recurrence/service/wire pending |
| [0040](0040-bounded-temporal-core-completion.md) | Bounded UTC/zoned recurrence, spans/edits, task milestones and zone evidence | Batch authorized; native APIs/policies proposed; wire/storage/lifecycle separate |
| [0041](0041-whole-second-1970-2100-profile.md) | Whole-second timing, exclusive 2100 horizon, generated future zones and update policy | Accepted maintainer profile; supersedes earlier precision/range limits |
| [0042](0042-optional-http-feed-module.md) | Separate optional Serverpod module for iCalendar HTTP feeds | Accepted boundary; names, contracts and scaffolding pending |
| [0043](0043-host-authorization-context.md) | Host-defined authorization and trusted collection/object context | Accepted responsibility/context requirement; signatures, query and consistency contracts proposed |
| [0044](0044-authorized-query-projections-and-pagination.md) | Separate detail/free-busy, typed field groups and no-total initial pagination | Accepted response choices; filtering, cursor and schema mechanics proposed |
| [0045](0045-authorization-consistency-guarantees.md) | Declared coordinated/external authorization guarantees and commit/revocation boundary | Accepted support/declaration; defaults, operation requirements and mechanics proposed |
| [0046](0046-first-native-calendar-crud-contract.md) | First native calendar CRUD: dependent-delete rejection, explicit zone and nonempty name | Accepted product rules; commands, label/schema and adapter details proposed |
| [0047](0047-calendar-names-identifiers-and-deletion-storage.md) | Separate native names, version-independent UUID identity and minimal deletion marker | Accepted logical boundaries; physical layout, validation and retention duration proposed |
| [0048](0048-calendar-name-validation-and-row-layout.md) | Native 256-code-point/trim name rules and separate identity/active-data rows | Accepted validation/layout boundaries; generated constraints and protocols proposed |
| [0049](0049-first-calendar-crud-implementation.md) | First native CRUD, duplicate labels, private demo scopes and bounded storage/authorization mechanics | Accepted batch scope; implementation mechanics under review |
| [0050](0050-calendar-presentation-and-protocol-text.md) | Separate native description/RGB and language-specific protocol text/CSS3 color | Accepted product/batch boundaries; implementation mechanics under review |
| [0051](0051-calendar-links-categories-images-refresh.md) | HTTP links, exact category search, image hints and bounded unit-preserving refresh metadata | Accepted product profile; schema/query mechanics under review |
| [0052](0052-calendar-protocol-identity-and-revision-time.md) | Calendar protocol identity and revision time | Accepted generated UID/automatic timestamp; implementation mechanics under review |
| [0053](0053-first-native-single-events.md) | First native non-recurring event CRUD and separate lifecycle authority | Accepted batch/summary/lifecycle boundaries; mechanics under review |
| [0054](0054-native-event-recurrence-and-previews.md) | Native event recurrence storage and bounded previews | Accepted batch/date preservation; mechanics under review |
| [0055](0055-native-occurrence-timing-edits.md) | Native single/future occurrence timing edits | Accepted timing/cancellation/preservation scope; mechanics under review |
| [0056](0056-first-calendar-free-busy.md) | First bounded per-calendar free/busy | Accepted increment/tentative policy; mechanics under review |
| [0057](0057-native-working-hours.md) | Native working hours and calendar composition | Accepted increment/timing choices; mechanics under review |
| [0058](0058-subject-availability-search.md) | Host-resolved subject availability and common-free search | Accepted scope/access choices; mechanics under review |
| [0059](0059-availability-occurrence-edits-and-metadata.md) | Opening-occurrence edits and scoped availability metadata | Accepted scope; mechanics under review |
| [0060](0060-availability-publication-metadata.md) | Availability organizer, text parameters and private extensions | Accepted batch choices; mechanics under review |
| [0061](0061-availability-protocol-lifecycle-and-envelope-duration.md) | Availability protocol lifecycle and envelope duration | Accepted version/opening choices; mechanics under review |
| [0062](0062-bounded-icalendar-syntax-foundations.md) | Bounded iCalendar syntax foundations | Accepted strict input; syntax/limit mechanics under review |
| [0063](0063-icalendar-temporal-value-codecs.md) | iCalendar temporal value codecs | Proposed adapter API/mechanics; existing temporal policy unchanged |
| [0064](0064-first-vevent-and-zone-validation-contract.md) | First VEVENT adapter and zone-validation contract | Confirmed scope/full-horizon matching/earlier seeds; scoped adapter under ADR 0065 |
| [0065](0065-first-vevent-wire-adapter.md) | First standalone VEVENT wire-to-core adapter | Accepted bounded observances; API/limits under review |
| [0066](0066-recurring-vevent-master-adapter.md) | Recurring VEVENT master adapter | Accepted batch; API/limits under review |
| [0067](0067-vevent-period-additions.md) | VEVENT PERIOD additions | Accepted batch; adapter mechanics under review |
| [0068](0068-vevent-occurrence-components.md) | VEVENT occurrence timing and cancellation components | Accepted scope/master requirement/inheritance; API/limits under review |
| [0069](0069-first-availability-wire-adapter.md) | First availability wire adapter | Accepted timing/composition/positive openings; API/limits under review |
| [0070](0070-availability-wire-metadata.md) | Availability wire publication metadata | Accepted batch/registry/source groups; API/limits under review |
| [0071](0071-create-only-availability-import.md) | Create-only availability import and storage prerequisites | Accepted scope/identity/source-version choices; schema/API mechanics proposed |
| [0072](0072-source-preserving-availability-storage.md) | Source-preserving availability storage | Implemented scoped ADR 0071 prerequisites; representation/migration mechanics under review |
| [0073](0073-authenticated-create-only-availability-import.md) | Authenticated create-only availability import | Accepted scope; concrete API/transaction mechanics under draft review |
| [0074](0074-authenticated-availability-export.md) | Authenticated current-state availability export | Accepted explicit selection/all-or-nothing; API/serialization mechanics under draft review |
| [0075](0075-availability-update-reconciliation-contract.md) | Explicit availability replacement and conflict detection | Accepted scope/baseline/conflict/version/identity/no-op/permission/timestamp choices; implementation mechanics proposed |
| [0076](0076-availability-replacement-implementation.md) | Baseline-aware availability replacement implementation | Accepted private active-row snapshot/raw-read choices; scoped implementation, concrete mechanics under draft review |
| [0077](0077-privacy-safe-calendar-freebusy-export.md) | Privacy-safe per-calendar VFREEBUSY export | Accepted per-calendar-first and separate export authority; concrete mechanics under draft review |
| [0078](0078-create-only-event-import-and-storage.md) | Create-only event import and storage prerequisites | Accepted scope/identity/version/permissions/default/baseline/normalization/native lifecycle/legacy choices; schema/API mechanics proposed |
| [0079](0079-source-preserving-event-storage.md) | Source-preserving event storage implementation | Scoped ADR 0078 prerequisite; concrete representation/migration mechanics under draft review |
| [0080](0080-authenticated-create-only-event-import.md) | Authenticated create-only event import | Confirmed ADR 0078 scope; scoped implementation with concrete API/transaction mechanics under draft review |
| [0081](0081-authenticated-event-export-contract.md) | Authenticated event export contract | Accepted explicit selection/full-series/all-or-nothing/separate export and full disclosure; API/adapter mechanics proposed |
| [0082](0082-authenticated-current-event-export.md) | Authenticated current-state event export | Scoped ADR 0081 implementation; accepted rejection of unrepresentable cancellation; mechanics under draft review |
| [0083](0083-first-native-task-contract.md) | First durable native task contract | Accepted non-recurring CRUD/assignments first and completion/reopen/cancellation rules; schema/API/query mechanics proposed |
| [0084](0084-first-native-task-implementation.md) | First native task implementation | Scoped ADR 0083 choices; concrete schema/API/query mechanics under draft review |
| [0085](0085-recurring-task-progress-and-history.md) | Recurring task progress and history | Accepted independent original-occurrence progress and preservation/rejection of orphaning rule edits; mechanics proposed |
| [0086](0086-durable-task-recurrence-implementation.md) | Durable task recurrence implementation | Scoped ADR 0085 recurrence/progress/history implementation; concrete mechanics under draft review |
| [0087](0087-vtodo-wire-master-contract.md) | Standalone VTODO wire master contract | Accepted independent source progress values; first pure master adapter mechanics proposed |
| [0088](0088-vtodo-wire-master-implementation.md) | Bounded VTODO wire master implementation | Scoped ADR 0087 pure adapter implementation; concrete mechanics under draft review |
| [0089](0089-vtodo-occurrence-component-contract.md) | VTODO occurrence component contract | Accepted in-file master and progress-only profile with inherited omissions; concrete mechanics proposed |
| [0090](0090-vtodo-occurrence-component-implementation.md) | VTODO occurrence component implementation | Scoped ADR 0089 linked source/projection implementation; mechanics under draft review |
| [0091](0091-vtodo-text-and-link-metadata.md) | VTODO text and link metadata | Scoped confirmed metadata batch implementation; concrete representation/limits under draft review |
| [0092](0092-vtodo-source-participants.md) | VTODO source participants | Scoped confirmed source/assignment separation implementation; concrete profile under draft review |
| [0093](0093-vtodo-source-references.md) | VTODO source relationships and attachments | Scoped confirmed inert source-reference implementation; concrete profile under draft review |
| [0094](0094-vtodo-display-alarm-source-profile.md) | VTODO DISPLAY alarm source profile | Scoped confirmed DISPLAY source-profile implementation; concrete mechanics under draft review |
| [0095](0095-vtodo-snooze-source-profile.md) | VTODO snooze source profile | Scoped confirmed bounded sibling snooze implementation; concrete mechanics under draft review |
| [0096](0096-source-preserving-native-task-progress.md) | Source-preserving native task progress | Scoped confirmed optional progress/master-default implementation; concrete mechanics under draft review |
| [0097](0097-create-only-task-import-contract.md) | Create-only task import contract | Accepted create-only/gates/source versions/private baseline; concrete storage/service mechanics proposed |
| [0098](0098-task-source-storage-model.md) | Task source storage model | Scoped confirmed source-retention/assignment-version storage implementation; concrete mechanics under draft review |
| [0099](0099-authenticated-create-only-task-import.md) | Authenticated create-only task import | Scoped confirmed contract implementation; concrete mechanics under draft review |
| [0100](0100-authenticated-current-task-export.md) | Authenticated current task export | Confirmed separate source-read gate; concrete mechanics under draft review |
| [0101](0101-single-task-occurrence-timing.md) | Single task occurrence timing | Confirmed single scope, complete replacements and completed-history preservation; captured progress and complete explicit timing confirmed |
| [0102](0102-task-future-timing.md) | Task this-and-future timing | Scoped implementation of confirmed range timing and anchor-only progress; concrete mechanics under draft review |
| [0103](0103-single-task-content-overrides.md) | Selected single-task content overrides | Scoped implementation of confirmed per-field/anchor-local content; mechanics under draft review |
| [0104](0104-task-source-replacements.md) | Explicit task source replacements | Confirmed reuse of baseline/conflict/no-op policy; concrete mechanics under draft review |
| [0105](0105-event-source-replacements.md) | Explicit event source replacements | Confirmed baseline/conflict/no-op policy and lifecycle gates; concrete mechanics under draft review |
| [0106](0106-single-event-content-overrides.md) | Selected single-event content overrides | Confirmed field/anchor-only content and preserved timing inheritance; mechanics under draft review |
| [0107](0107-read-only-event-source-metadata.md) | Read-only event source metadata | Confirmed source-first preservation, independent source-read and bounded occurrence matching; mechanics under draft review |
| [0108](0108-inert-event-source-participants.md) | Inert event source participants | Confirmed source preservation and host identity separation; bounded mechanics under draft review |
| [0109](0109-inert-event-source-references.md) | Inert event source references | Confirmed task-style unresolved relationships and URI-only attachments; bounded mechanics under draft review |
| [0110](0110-unarmed-event-source-alarms.md) | Unarmed event source DISPLAY alarms | Confirmed task-style DISPLAY/source state and bounded sibling snoozes; mechanics under draft review |
| [0111](0111-native-personal-alarm-definitions.md) | Native personal alarm definitions | Confirmed private recipient, DATE zone, lifecycle and bounded table choices; mechanics under draft review |
| [0112](0112-bounded-durable-alarm-planning.md) | Bounded durable alarm planning and handoff | Execution policies, storage boundaries and retention confirmed; scoped planner/handoff implementation under review |
| [0113](0113-native-alarm-actions.md) | Native personal alarm actions | Due/accepted snooze, future-only reset and additive storage approved; scoped action/activity implementation under review |
| [0114](0114-reusable-notification-delivery.md) | Reusable notification delivery and connected recovery | Live profile, three tables and defaults approved; scoped implementation/batch validation under review |
| [0115](0115-timing-only-source-alarm-adoption.md) | Timing-only source alarm adoption | Timing/current-text choice confirmed; API mechanics under draft review, no table changes |
| [0116](0116-optional-event-subscription-contract.md) | Optional event subscriptions and storage | Stable publication UIDs, no alarms and four tables/defaults approved; scoped full local validation passed; integration mechanics under review |
| [0117](0117-first-itip-message-profile.md) | First pure iTIP message profile | Four-method non-recurring pure boundary approved; scoped implementation passed selected broader checks; no storage, authority or mail implementation |
| [0118](0118-scheduling-status-and-payload-metadata.md) | Scheduling result and payload metadata | Selected properties; concrete bounded pure codecs under review; no native storage or executable result handling |
| [0119](0119-recurring-itip-message-boundary.md) | Recurring scheduling-message boundary | Detached components approved; scoped pure implementation passed selected broader checks; ordinary import unchanged |
| [0120](0120-remaining-pure-event-scheduling-methods.md) | Remaining pure event methods | Selected ADD/REFRESH/COUNTER/DECLINECOUNTER codecs under review; no scheduling transitions or mail |
| [0121](0121-pure-freebusy-scheduling-messages.md) | Pure free/busy scheduling | Selected PUBLISH/REQUEST/REPLY codecs; concrete mechanics under review; no availability authority or automatic response |
| [0122](0122-explicit-native-organizer-publication.md) | Explicit native organizer publication | Accepted bounded native non-recurring REQUEST publication, four tables, origin, retention and worker defaults; scoped implementation, broader scheduling remains |
| [0123](0123-explicit-native-organizer-cancellation.md) | Explicit native organizer cancellation | Accepted explicit whole-event CANCEL using the last published snapshot, preserved local drafts and existing bounded delivery storage; scoped implementation |
| [0124](0124-recurring-organizer-masters.md) | Recurring organizer masters and whole-series cancellation | Accepted master-pattern REQUEST/CANCEL using existing storage, preserved native drafts/exceptions and a separate later occurrence-component profile; scoped implementation |
| [0125](0125-scheduling-occurrence-field-projection.md) | Scheduling-only occurrence field projection | Accepted inherited-field mapping and scoped pure candidate helper; native inheritance preserved, durable version/reset/bundle/storage designs unapproved |
| [0126](0126-independent-occurrence-publication-versions.md) | Independent occurrence publication versions and bounded REQUEST bundles | Accepted complete REQUEST bundles, independent outgoing versions, bounded private checkpoints, lifecycle guards and full-message host approval; scoped implementation |
| [0127](0127-retained-occurrence-reset-projections.md) | Retained original identities for occurrence resets | Accepted v3 checkpoints, bounded retained slots and current single/future reset projections preserving native inheritance; scoped implementation |
| [0128](0128-explicit-single-occurrence-cancellation.md) | Explicit single-occurrence cancellation with preserved drafts | Accepted 2026-10-27; scoped historical single-CANCEL runtime, delivery gate and v4/DTO/host changes; restoration remains separate |
| [0129](0129-explicit-occurrence-restoration.md) | Explicit restoration of published occurrence values | Accepted 2026-10-27; scoped published-value restoration, v5 active/history ledger and guarded complete REQUEST; broader reopening remains separate |
| [0130](0130-preserved-cancellations-reopening.md) | Reopening published series with retained individual cancellations | Accepted 2026-10-27; scoped published-value reopening, publication-only masks and full-message restoration in existing columns |
| [0131](0131-first-authenticated-attendee-replies.md) | First authenticated attendee replies | Accepted 2026-10-27; trusted non-recurring REPLY, three private tables, separate review authority and bounded retention |
| [0132](0132-recurring-master-attendee-replies.md) | Recurring master attendee replies | Accepted by explicit maintainer approval; scoped recurring-master reply implementation, actual master resolution and retention through partial/v6 publications; no new storage |
| [0133](0133-single-instance-attendee-replies.md) | Single-instance attendee replies | Accepted 2026-10-28; scoped single-instance replies, target storage/index and collision-safe outgoing/legacy-upgrade mechanics |
| [0134](0134-native-event-descriptive-fields.md) | Native event descriptive fields and interchange | Accepted 2026-10-28; native descriptive metadata/editor/disclosure, faithful wire/source storage and effective outgoing versions |
| [0135](0135-native-item-text-metadata-editors.md) | Native event and task text/link metadata editors | Accepted 2026-10-28, including the native task metadata-only refinement; selected-field editing/disclosure and source/version preservation |
| [0136](0136-authorized-item-category-search.md) | Authorized event and task category search | Accepted 2026-10-28; bounded authorized master-category queries and criteria-bound cursors |
| [0137](0137-trusted-invitation-intake-and-review.md) | Trusted non-recurring invitation intake and private review | Accepted 2026-10-28; trusted non-recurring intake and three-table private review profile |
| [0138](0138-explicit-single-event-invitation-adoption.md) | Explicit single-event invitation calendar adoption | Accepted 2026-10-29; explicit stable-link calendar adoption and bounded retention/retry profile |
| [0139](0139-explicit-linked-invitation-updates.md) | Explicit conflict-protected linked invitation updates | Accepted 2026-10-29; explicit conflict-protected source application and bounded latest-result checkpoint |

| [0140](0140-trusted-cancellation-intake-and-review.md) | Trusted whole-meeting cancellation intake/private review | Accepted 2026-10-29; scoped intake/review implementation and batch validation complete |

| [0141](0141-explicit-linked-cancellation-application.md) | Explicit linked cancellation application/later REQUEST reopening | Accepted 2026-10-29; scoped application/reopening implementation and local batch validation complete |

| [0142](0142-pure-decoded-imip-calendar-parts.md) | Pure decoded iMIP calendar-part boundary | Accepted 2026-10-29; scoped pure implementation and local batch validation complete |

| [0143](0143-synthetic-host-outbound-imip-composition.md) | Synthetic host-owned outbound iMIP composition | Accepted 2026-10-30; scoped host implementation and local batch validation complete |

| [0144](0144-bounded-host-raw-imip-mime.md) | Bounded host-owned raw iMIP MIME extraction | Accepted 2026-10-30; scoped host extraction and local batch validation complete |
| [0145](0145-host-mime-native-ingress.md) | Host-owned MIME ingress into existing scheduling handlers | Accepted 2026-10-30; scoped bridge and local batch validation complete |
| [0146](0146-explicit-private-attendee-responses.md) | Explicit private attendee responses and durable synthetic delivery | Accepted 2026-10-30; scoped implementation and complete local batch validation complete |
| [0147](0147-bounded-calendar-occurrence-queries.md) | Bounded calendar-wide event occurrence queries | Accepted 2026-10-30; scoped implementation and complete batch validation finished |
| [0148](0148-recurring-master-invitation-workflow.md) | Recurring-master invitation review, application and responses | Accepted 2026-10-30; scoped implementation and complete batch validation finished 2026-10-31 |
| [0149](0149-trusted-single-instance-invitation-review.md) | Trusted single-instance invitation intake and private review | Accepted 2026-10-31; scoped review-only implementation, complete batch validation recorded separately |
| [0150](0150-pure-instance-invitation-projection.md) | Pure single-instance invitation application projection | Accepted 2026-10-31; pure source/canonical projection implemented; no durable mutation |
| [0151](0151-explicit-single-instance-invitation-application.md) | Explicit single-instance invitation application | Accepted 2026-10-31; explicit application/checkpoint implementation; clean entire series and temporary master-composition guard |
| [0152](0152-master-invitation-application-with-accepted-occurrences.md) | Master invitation application with accepted occurrences | Accepted 2026-10-31; scoped master/instance composition implemented; validation recorded separately |
| [0153](0153-explicit-single-instance-attendee-responses.md) | Explicit single-instance attendee responses | Accepted 2026-10-31; bounded target-aware response implementation; actual validation recorded separately |

| [0154](0154-trusted-range-invitation-review.md) | Trusted range invitation intake and private review | Accepted 2026-11-01; scoped trusted range intake/private review; validation recorded separately |

| [0155](0155-pure-range-invitation-projection.md) | Pure range REQUEST application projection | Accepted 2026-11-01; scoped pure range REQUEST projection; no durable range mutation |

| [0156](0156-explicit-range-invitation-application.md) | Explicit range REQUEST application and master composition | Accepted 2026-11-01; explicit range REQUEST application and canonical master composition; validation separate |

| [0157](0157-pure-future-event-cancellation.md) | Pure event future-cancellation cutoff | Accepted 2026-11-01; scoped pure event cutoff; no durable cancellation or restoration |

| [0158](0158-native-event-future-cancellation.md) | Native event future cancellation and cutoff restoration | Accepted 2026-11-02; scoped native cutoff/restoration and complete consumers; wire/range scheduling separate |

| [0159](0159-pure-range-cancellation-projection.md) | Pure incoming range CANCEL projection | Accepted 2026-11-02; scoped pure CANCEL cutoff/source-version result and conservative floor; no durable application |

| [0160](0160-first-range-cancellation-acceptance.md) | First durable incoming range cancellation | Accepted; v4 private cancellation layer and explicit first-acceptance command; composition/source restoration remain separate |
| [0161](0161-master-updates-with-accepted-range-cancellation.md) | Master updates with accepted range cancellation | Accepted; frozen cancellation basis, v5 composition binding, independent authority and protected view |
| [0162](0162-master-lifecycle-with-accepted-range-cancellation.md) | Master lifecycle with accepted range cancellation | Accepted; whole cancellation/reopening with retained cutoff, strict source floor and v6 kind binding |
| [0163](0163-pure-restore-only-range-source-projection.md) | Pure restore-only range source projection | Accepted; pure exact matching/source floor with unchanged canonical versions; durable restoration separate |
| [0164](0164-first-durable-source-range-restoration.md) | First durable source range restoration | Accepted; explicit clean-series restoration, bounded predecessor/evidence v7, independent authority and stable retries |
| [0165](0165-master-updates-after-source-range-restoration.md) | Master updates after accepted source range restoration | Accepted; active master REQUEST composition preserves restoration/originals with bounded frozen evidence and v8 current bindings |
| [0166](0166-master-lifecycle-after-source-range-restoration.md) | Master lifecycle after accepted source range restoration | Accepted; preserved clear cutoff/individual flags, conservative lifecycle floor and current-kind v9 binding |
| [0167](0167-single-instance-applications-after-source-range-restoration.md) | Single-instance source applications after range restoration | Accepted; latest-only receipts, current v10 ledger and unchanged historical proof |
| [0168](0168-range-request-applications-after-source-restoration.md) | Range REQUEST application after source restoration | Accepted; dual strict sequence floors, current v11 range/receipt bindings and unchanged historical proof |

| [0169](0169-pure-range-cancellation-after-source-restoration.md) | Pure range cancellation after source restoration | Accepted; separate pure helper, historical restoration floor and repeated pure round trips; durable cycles remain guarded |

| [0170](0170-bounded-repeated-source-range-cycles.md) | Bounded repeated source range cycles | Accepted; flat v12 retained cycle evidence, repeated controls/composition and protected active-cutoff view flags |

| [0171](0171-published-range-cancellation-bundles.md) | Pure published range-cancellation bundles | Accepted; pure bounded CANCEL bundle covering the suffix/later explicit components and shared validation budgets; no durable/runtime changes |

| [0172](0172-durable-published-range-controls.md) | Durable published range cancellation and restoration | Accepted; grouped bounded v7/current-state, authority/API/native ownership and delivery batch; scoped implementation/local grouped validation complete; hosted readiness separate |

| [0173](0173-initial-bundled-invitation-adoption.md) | Initial bundled REQUEST review and calendar adoption | Accepted by explicit maintainer agreement; initial complete message adoption, one private link-profile column and explicit continuation guards |

| [0174](0174-complete-bundled-invitation-updates.md) | Complete bundled invitation updates | Accepted by explicit maintainer agreement; complete linked REQUEST updates with existing checkpoint storage and independent component versions |

| [0175](0175-bundled-invitation-whole-lifecycle.md) | Bundled invitation whole-series cancellation and reopening | Accepted by explicit maintainer agreement, including lossless retained-REQUEST baseline refinement; existing checkpoint storage and independent component floors |

| [0176](0176-bundled-master-attendee-responses.md) | Explicit master responses to bundled invitations | Accepted by explicit maintainer agreement; scoped implementation and local validation recorded, full hosted readiness separate |

| [0177](0177-bundled-occurrence-attendee-responses.md) | Independent occurrence responses to bundled invitations | Accepted by explicit maintainer agreement; any-original policy, existing-table target columns/index and grouped durable API/Flutter/recovery mechanics |

| [0178](0178-pure-recurring-response-source-selection.md) | Pure effective-notice selection for recurring invitation responses | Accepted by explicit maintainer agreement; bounded pure effective-notice selection/cancellation/validation group; durable integration remains separate |

| [0179](0179-durable-shared-recurring-occurrence-responses.md) | Durable shared occurrence responses for ordinary recurring invitations | Accepted by explicit maintainer agreement; grouped durable shared occurrence responses, fresh-history proof storage and independent source-only restoration |

| [0180](0180-authenticated-bounded-freebusy-exchanges.md) | Authenticated bounded VFREEBUSY exchanges | Accepted by explicit maintainer agreement; seven private tables/cursor extension and source-deletion scrubbing approved; implementation validation separate |

| [0181](0181-subject-common-freebusy-export.md) | Complete subject and common-free VFREEBUSY exports | Accepted by explicit maintainer agreement; stateless subject/common download with independent export authority and complete final checks; no SQL/mail |

| [0182](0182-native-event-information-publication.md) | Explicit native event information publication | Accepted; scoped native information publication/lifecycle implemented with purpose isolation and local batch validation; full hosted readiness tracked separately |

| [0183](0183-incoming-event-publication-workflow.md) | Incoming event publication review and calendar workflow | Accepted by explicit maintainer agreement; grouped incoming master publication review/calendar workflow and four-table/cursor storage |
| [0184](0184-event-information-occurrence-publication.md) | Information-publication occurrence bundles | Accepted by explicit maintainer agreement; grouped outgoing supported-component/reset/whole-lifecycle batch using existing outbox and bounded v2 checkpoints |
| [0185](0185-incoming-information-publication-bundles.md) | Incoming complete information-publication bundles | Accepted by explicit maintainer agreement; grouped complete PUBLISH review/Add/update/whole lifecycle, two profile columns and protected vector APIs |

| [0186](0186-exceptional-range-restoration-projection.md) | Pure restoration projection for exceptional range anchors | Accepted; bounded pure implementation and unit validation complete, exact-commit hosted validation pending |

| [0187](0187-durable-exceptional-range-controls.md) | Durable exceptional-anchor range controls | Accepted by explicit maintainer agreement; scoped implementation merged, with full readiness checks outstanding |
| [0188](0188-published-whole-series-lifecycle-with-active-range.md) | Published whole-series lifecycle with an active range cancellation | Approved pure projection merged; durable mechanics remain draft |
| [0189](0189-whole-series-lifecycle-with-published-cutoff.md) | Whole-series lifecycle with a published cutoff | Accepted by explicit maintainer agreement; bounded v9 checkpoint and closed v7/v8 restoration bridge implemented, with hosted validation separate |
| [0190](0190-authenticated-event-refresh.md) | Authenticated organizer handling of VEVENT REFRESH | Accepted by explicit maintainer agreement. Private receipt, organizer review and explicit current REQUEST resend passed local and exact-head hosted validation. |
| [0191](0191-attendee-event-refresh.md) | Explicit attendee VEVENT REFRESH | Accepted by explicit maintainer agreement. Explicit attendee request and fenced delivery from a retained non-recurring invitation source. |
| [0192](0192-known-series-event-add.md) | Incoming VEVENT ADD for known recurring invitations | Accepted by explicit maintainer agreement. Private review and explicit application of one inherited addition to an adopted series. |
| [0193](0193-organizer-event-counter.md) | Organizer review and resolution of VEVENT COUNTER | Accepted by explicit maintainer agreement. Private non-recurring intake, explicit rescheduling and single-proposer decline delivery. |
| [0194](0194-attendee-event-counter.md) | Explicit attendee VEVENT COUNTER and private DECLINECOUNTER receipt | Accepted by explicit maintainer agreement. Attendee proposal delivery and exact trusted correlation of an organizer decline. |
| [0195](0195-organizer-event-add.md) | Explicit organizer VEVENT ADD of one inherited occurrence | Accepted by explicit maintainer agreement. A durable partial addition with an explicit full REQUEST absorption path. |
| [0196](0196-recurring-master-event-refresh.md) | Explicit recurring-master VEVENT REFRESH | Accepted by explicit maintainer agreement. Explicit attendee recovery and organizer resend for a complete ordinary recurring master. |
| [0197](0197-single-occurrence-event-refresh.md) | Explicit single-occurrence VEVENT REFRESH | Accepted by explicit maintainer agreement. A verified attendee requests one known original and the organizer explicitly resends its currently published detached REQUEST. |
| [0198](0198-single-occurrence-event-counter.md) | Single-occurrence VEVENT COUNTER and explicit decline | Accepted by explicit maintainer agreement. Attendee timing proposal, private organizer review and explicit decline for a known published detached original. |
| [0199](0199-detached-counter-timing-projection.md) | Project a detached timing REQUEST for an occurrence counterproposal | Accepted by explicit maintainer agreement. Pure timing-only projection with independent component version and complete publication proof. |
| [0200](0200-accept-occurrence-counterproposal.md) | Accept one occurrence timing counterproposal and notify | Accepted by explicit maintainer agreement. Explicit authorized native update and one detached REQUEST, with bounded checkpoint and later full REQUEST absorption. |
| [0201](0201-bounded-occurrence-reply-projection.md) | Project a bounded recurring occurrence REPLY batch | Accepted by explicit maintainer agreement. Prove a finite suffix and emit one minimal REPLY component for each exact original and its controlling version. |
| [0202](0202-atomic-finite-suffix-reply-intake.md) | Receive one verified finite-suffix REPLY atomically | Accepted by explicit maintainer agreement. Implement verification of every exact target and one atomic, replay-safe receipt. |
| [0203](0203-native-task-future-cancellation.md) | Native recurring task future cancellation and restoration | Accepted by explicit maintainer agreement. Implement one saved cutoff independent of progress across previews, reminders and interchange guards. |
| [0204](0204-send-finite-suffix-attendee-reply.md) | Send one explicit finite-suffix attendee REPLY | Accepted by explicit maintainer agreement. Use exact source proof, shared response state and atomic grouped delivery. |
| [0205](0205-native-task-future-content.md) | Native future content for recurring tasks | Accepted by explicit maintainer agreement. Keep independent field precedence, protected previews, reminder behavior and interchange guards. |
| [0206](0206-native-event-future-content.md) | Native future content for recurring events | Accepted by explicit maintainer agreement. Native original resolution, protected previews and representability guards are implemented. |
| [0207](0207-explicit-task-and-availability-source-reconciliation.md) | Explicit task and availability source reconciliation | Initial equivalent-source adoption accepted by explicit maintainer agreement. Overwrite, mixed import and upstream synchronization remain proposed. |

The maintainer authorized consolidating superseded uncommitted drafts and renumbering the remaining records consecutively before the first commit. Relevant guidance is retained in the availability and metadata records and the current RFC tables. Filenames, titles, index entries and references follow the current numbering.

Use the next consecutive number for a new ADR covering a material decision. Include context, proposal/decision, alternatives, consequences, and acceptance conditions. Preserve committed/accepted decision history; supersede accepted decisions with a linked ADR. Superseded uncommitted drafts may be removed under the maintainer-authorized cleanup. Mark an ADR accepted only after explicit maintainer agreement recorded in the PR or issue.

- [ADR 0208](0208-subject-and-common-freebusy-mail.md) proposes subject
  and common-free VFREEBUSY mail. The first review covers single-subject
  publication, with separate group and correlated request/reply batches.

- [ADR 0209](0209-transactional-timezone-data-upgrade.md) records the
  approved offline timezone-upgrade design and transactional
  activation. See the [merged validation](../timezone-coordinated-host-rehearsal-proposal.md#release-evidence).

- [ADR 0210](0210-detached-request-for-adopted-invitation-bundles.md)
  records accepted private review and explicit application scope for
  one known detached REQUEST to an adopted invitation bundle. The
  checkpoint storage amendment is proposed.

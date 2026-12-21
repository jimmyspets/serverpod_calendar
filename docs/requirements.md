# First working project requirements

ADR 0117's [pure four-method message profile](itip-message-profile.md) is a scoped prerequisite for FR-20, not completion of scheduling. ADR 0119 extends it with bounded recurring masters and detached instances while preserving component omissions. ADR 0120 adds the remaining four selected event methods as pure source validation; ADR 0121 adds separate pure VFREEBUSY PUBLISH/REQUEST/REPLY codecs. The maintainer confirmed explicit atomic Save and notify and native-created organizer meetings first under [ADR 0122](adr/0122-explicit-native-organizer-publication.md); ordinary edits do not send, and imported meetings need later adoption. The approved [first runtime batch](native-organizer-scheduling.md) implements non-recurring REQUEST publication, independent host authority, durable fenced delivery and synthetic example transport. This is partial FR-20 evidence; it sends no real mail. Authority, prior-state/membership comparisons, authenticated VFREEBUSY scheduling, missing property/delegation profiles, durable reconciliation and mail remain required.

The scoped VEVENT REFRESH workflow now has explicit attendee
origination, organizer review and resend, and ordinary trusted REQUEST
receipt. These FR-20 increments use synthetic transport. The per-method
plan tracks the remaining reconciliation and mail scope. The ordinary
recurring-master extension preserves the exact published recurrence.
[Recurring REFRESH implementation](recurring-master-refresh.md)
[Single-occurrence REFRESH implementation](single-occurrence-refresh.md)
[RFC 5546 plan](rfc/rfc-5546.md)

[ADR 0201](adr/0201-bounded-occurrence-reply-projection.md) adds a
[pure finite-suffix VEVENT REPLY projection](bounded-occurrence-reply-projection.md).
Each selected original carries its controlling invitation version.
[ADR 0202](adr/0202-atomic-finite-suffix-reply-intake.md) implements
verified atomic organizer intake for that packet.
[ADR 0204](adr/0204-send-finite-suffix-attendee-reply.md) adds explicit
authorized attendee preview, response and synthetic delivery.
See the [finite-suffix attendee guide](finite-suffix-attendee-replies.md).

Single-occurrence timing proposals and correlated declines for a retained
published detached REQUEST extend the synthetic FR-20 evidence.
[Single-occurrence counterproposals](single-occurrence-counterproposals.md)

Trusted recipient-side VEVENT ADD supports one inherited extra occurrence
on an adopted ordinary recurring invitation. Explicit Apply preserves the
accepted REQUEST and records the addition separately.
[ADR 0192 implementation](incoming-invitation-additions.md)

An organizer can explicitly add one inherited occurrence to a published
recurring meeting and notify its fixed recipients. A subsequent full
REQUEST preserves the addition through explicit absorption on both ends.
[ADR 0195 implementation](organizer-event-additions.md)

Private non-recurring organizer and attendee counterproposal workflows
support explicit timing proposals, organizer review and an authorized
REQUEST or single-proposer decline. The attendee records a decline only
with verified proposal correlation. The example uses synthetic transport.
[Organizer counterproposals](organizer-event-counterproposals.md)
[Attendee counterproposals](attendee-event-counterproposals.md)

Status: **maintainer-stated scope; implementation pending**. On 2026-10-19 the maintainer specified subscription feeds, external subject associations, recurring events, named time zones, resource calendars, free/busy availability, RFC 7953 availability rules, iTIP scheduling, iMIP email exchange, RFC 7986 descriptions, native tasks, Flutter-facing services and list-based availability search. Alarm execution, a reusable notification module and a connected Flutter streaming example are first-release requirements under [ADR 0020](adr/0020-notification-delivery-scope.md). iOS/Android push providers are optional host integrations, with no direct platform delivery implementation required here. RFC 9074 has a selected scoped time-based personal alarm profile; RFCs 9073/9253 now have selected scoped metadata profiles; detailed constraints still need design, while proximity and arbitrary audio/email actions remain deferred. Detailed designs and ADRs remain proposed.

The maintainer selected a separate optional Serverpod module for iCalendar HTTP subscription feeds under [ADR 0042](adr/0042-optional-http-feed-module.md). Feed delivery remains first-release scope; hosts using only native authenticated APIs may omit it.

Host authorization is replaceable under [ADR 0043](adr/0043-host-authorization-context.md): the modules enforce every operation; the host decides using trusted caller/scope, operation and actual collection/object/parent context, plus relevant current and validated proposed state. Custom object rules are supported by design; no module-owned role/identity scheme is required. See [the documented contract and future tests](host-authorization.md).

## User journey and scope

Target Serverpod 4.x and later; pin compatible Dart, Flutter, and Serverpod SDK versions during scaffolding and verify supported versions.

The primary product is a reusable Serverpod module; host Flutter clients provide most GUI through generated Dart client APIs. Core calendar/task/scheduling/availability behavior is independent of external subscription-client limitations. External feeds expose a declared subset rather than the full module model. A host application supplies authentication, users, groups, membership and authorization. A developer integrates the module, associates calendars with external users, groups, rooms, venues or equipment, creates timed, all-day, zoned, and recurring events, and manages read-only subscription URLs. A subscriber adds a URL to Apple Calendar on iOS, Google Calendar, or Microsoft Outlook. A URL may publish one calendar or combine several. Changes appear on a later client refresh; revoking one URL stops future server access through that URL without disabling other URLs.

The first release includes authenticated calendar/event/task CRUD, durable storage, bounded queries and availability search across lists of people/resources, supported iCalendar import/export, feed management, external subject integration, and free/busy queries showing available or booked intervals for users and resources. The first release also includes availability-rule management/calculation (RFC 7953), iTIP event/free-busy scheduling (RFC 5546) and inbound/outbound email using the restricted iMIP-compatible profile under [ADR 0015](adr/0015-restricted-imip-profile.md), with component hint support and S/MIME signatures/encryption deferred. Complete RFC 6047 conformance is not selected; host-verified scheduling authority is still required, otherwise ingress rejects/quarantines without mutation or automatic reply. Calendar/feed descriptions use a defined RFC 7986 metadata profile. Include alarm definitions, durable due-occurrence execution and a connected-client notification example using Serverpod server events/streaming. Provider-specific iOS/Android delivery remains outside repository implementation scope. Proposed ownership keeps calendar timing/state in this module, generic delivery/device/provider concerns in a reusable notification service, and platform presentation in Flutter. Review exact RFC 9074 action/privacy semantics and advanced features separately; see ADR 0009. Host adapters supply verified calendar addresses, email ingress/delivery and scheduling authorization. Native task management and a defined standalone VTODO interchange profile are first-release scope. All VTODO iTIP methods and inbound/outbound iMIP task scheduling mail are deferred under [ADR 0011](adr/0011-defer-vtodo-scheduling.md); reject/quarantine unsupported scheduling without mutation or automatic replies and reject outbound task scheduling before queueing. Native task assignments and task alarms/notifications remain in scope. CalDAV, general upstream synchronization, proximity/advanced notification actions and a standalone reusable UI package remain separate scope; host Flutter GUI integration is required. The module does not store user/group profiles, credentials, or membership lists.

Only the Gregorian calendar system is supported across native services and supported interchange. Accept CALSCALE:GREGORIAN or omitted CALSCALE (Gregorian default); reject other systems and non-Gregorian recurrence extensions explicitly before mutation, without automatic conversion. Host extensions cannot bypass this restriction. Time zones and supported language/display metadata remain separate; see [ADR 0013](adr/0013-gregorian-only.md).

The example host/Flutter app is also the automated integration-test application, using the actual module, generated client and migrations. The module must support more than one concurrently active Serverpod instance against shared logical storage. [ADR 0018](adr/0018-automated-example-and-multiple-instances.md) records required evidence and proposed coordination boundaries; implementation remains pending.

## Functional requirements

| ID | Requirement | Acceptance evidence |
| --- | --- | --- |
| FR-01 | Host integrates module and generated client with pinned compatible Serverpod 4.x-or-later SDKs | Clean-checkout authenticated example, fresh migration and automated host/app integration tests under ADR 0018 |
| FR-02 | Authorized callers create, list, rename, associate, and delete calendars | Native creation requires nonempty display name and explicit named availability zone; independent metadata/settings/association gates; reject deletion with active dependencies under ADR 0046; separate native/protocol names, server UUID without version mandate and minimal content-free deletion marker under ADR 0047; 256-code-point trimmed/nonempty/single-line names and identity/active-data rows under ADR 0048; duplicate names and basic native slice under ADR 0049; stale/concurrent change and real host/app tests |
| FR-03 | Authorized callers create/read/edit/delete events, series, and individual exceptions | Persistence; range validation; whole-series and single-occurrence edits/deletions |
| FR-04 | Bounded paginated queries return authorized overlapping events/occurrences with stable ordering and opaque continuation, without initial totals | Boundaries, multi-day/point events, recurrence/exceptions, interleaved denied objects, genuine exhaustion, protected cursors and revocation under ADR 0044 |
| FR-05 | UTC, date-only, and named-zone local times retain distinct meaning | Restart/round-trip tests; exclusive date ends; ordinary dates [1970-01-01, 2100-01-01), explicit exclusive endpoints and whole-second timing with nonzero-fraction rejection under ADR 0041; initial leap-second rejection; RFC explicit gap/fold and generated-gap policy, exact IANA names/aliases and generated bounded timezone coverage; local recurring time preserved |
| FR-06 | Import/export implements a documented iCalendar profile including named zones and recurrence | Semantic round trips; VTIMEZONE; supported RRULE/RDATE/EXDATE/RECURRENCE-ID fixtures |
| FR-07 | Conflicting imports and stale writes fail explicitly and atomically | Series master/exception identity, duplicate imports, rollback, concurrent edits |
| FR-08 | Backend enforces replaceable host-supplied authorization on every operation, with distinct calendar presentation/availability and task content/progress/assignment permissions | Trusted caller/scope and actual collection/object/change context under ADR 0043; custom object rules, absent/denied policy, user/group isolation, role/membership changes, forged parent references, authorized queries/group disclosure without totals, separate detail/free-busy results under ADR 0044, import/export and feed management; declared coordinated/external guarantees without silent downgrade under ADR 0045 |
| FR-09 | Calendars can be associated with multiple external users, groups, rooms, venues, equipment or approved host-defined subject kinds | Opaque namespaced references; add/remove associations; host resolves current membership and permissions; no identity tables |
| FR-10 | Authorized managers create/list/revoke several independent secret URLs for a calendar/feed | Multiple active URLs; revoke one while others work; reject unauthorized management; never expose token again in lists |
| FR-11 | One feed can select one or several calendars | Authorize every calendar; atomic membership edits; stable event identity and collision handling; no partial or cross-tenant leakage |
| FR-12 | URL possession grants read-only feed access without a password or interactive login | HTTPS GET/HEAD; valid ICS; invalid/revoked token denied; no write capability |
| FR-13 | Feeds implement ETag conditional requests | Stable validator for unchanged representation; matching If-None-Match gives bodyless 304; changed content gives 200/new ETag; revocation checked before 304 |
| FR-14 | The documented feed subset works in Apple Calendar on iOS, Google Calendar and Microsoft Outlook | Record client/version/setup/date and selected feed fixtures for subscribe/update/delete, temporal semantics, aggregation and URL lifecycle; no full module/task/scheduling UI requirement for these clients |
| FR-15 | Availability-relevant calendar associations support users and resources across several calendars | Room/venue/equipment and user fixtures; distinguish administrative links from subjects whose time is booked; host-resolved references |
| FR-16 | Authorized callers query free/busy for subjects/calendars within a bounded window | Complete per-target coverage; merged busy intervals/free gaps; multiple subjects; recurrence, exceptions, DST, all-day, transparency and cancellation tests; unknown is never free |
| FR-17 | Authorized callers obtain privacy-safe structured availability and iCalendar VFREEBUSY output | Separate free/busy permission; no private event details; UTC periods; no recurrence rules in VFREEBUSY; no implicit CalDAV/client scheduling claim |
| FR-18 | Authorized managers create/edit/delete and import/export RFC 7953 availability definitions | VAVAILABILITY/AVAILABLE profile; recurring working/opening hours, temporary overrides, revisions, host access and serialization |
| FR-19 | Free/busy applies availability rules as well as bookings | RFC priority/range composition; DST and exceptions; outside-hours unavailable; no booking erased by opening rules; explicit no-rule and cross-calendar policy |
| FR-20 | Process supported iTIP VEVENT scheduling methods with organizer/attendee state | Method/property/role matrix; invite, reply, update, cancel, add, refresh, counter/decline-counter; series and occurrence changes; stable scheduling UID |
| FR-21 | Support authorized iTIP VFREEBUSY publication, requests and replies | Component-specific constraints; privacy-safe bounded results incorporating RFC 7953; sender/recipient policy |
| FR-22 | Deliver scheduling messages through an outbound iMIP host adapter | Correct MIME/calendar method and recipients; transactional outbox, observable failure/retry and provider contract; no VTODO task scheduling mail |
| FR-23 | Receive and reconcile iMIP scheduling mail through trusted host ingress | MIME parsing, verified calendar-address mapping, permitted roles, replay/stale ordering, duplicate processing, spoof/unsupported rejection without mutation; VTODO task scheduling deferred |
| FR-24 | Authorized callers manage and publish calendar/feed descriptions using RFC 7986 | Approved name/description/identity/update and optional color profile; aggregate feed metadata; semantic round trips, ETag changes, no bearer-link leakage and measured client behavior |
| FR-25 | Authorized native clients manage durable recurring and non-recurring tasks and their lifecycle/assignments, with supported VTODO interchange | CRUD, lists/filters, external assignees, optional typed dates, priority/completion, stale revisions, restart, recurring-task occurrence/lifecycle tests under ADR 0017 and no-loss interchange; no automatic busy blocking from due dates |
| FR-26 | Search availability of an explicit list of people/rooms/resources over a time period | Separate calendar results plus optional host-resolved person/resource summaries combining contributing bookings; per-target and common-free intervals; minimum duration, working hours/recurrence/DST, complete/unknown coverage, privacy and target/result limits |
| FR-27 | Generated Dart clients expose full module services for host Flutter GUIs while feeds expose a declared subset | Automated Flutter calendar/task/scheduling/search journeys through the real example host and generated APIs; independent feed profile; intentional output exclusions do not discard or constrain canonical data |
| FR-28 | Authorized callers manage event/task alarm definitions and recipient-scoped state | Multiple/time-based trigger forms and private action baseline selected in the RFC tables, with detailed constraints under ADR 0009; no device/provider credentials in calendar tables; imported alarms not automatically armed |
| FR-29 | Execute due alarms durably and invalidate obsolete occurrences | Bounded recurrence/DST planning, recovery/retry, revision/generation checks, edits/cancellations/task completion/access loss, duplicate workers and missed/expiry policy |
| FR-30 | Integrate alarm delivery through a reusable notification module with host-supplied delivery adapters | Connected Flutter example using Serverpod server events/streaming; authorized recipient routing, disconnection/reconnection and multi-instance tests; no direct FCM/APNs/platform push implementation required under ADR 0020 |
| FR-31 | Authorized Flutter clients can observe and perform selected alarm actions | Scoped native acknowledgement/dismiss/reset/snooze under ADR 0113; live authorized recovery and connected example under ADR 0114, with completed local batch evidence tracked separately. Preserve exact occurrence/recipient checks, stale-action rejection and multi-device consistency; provider acceptance differs from display/action |

## Non-functional requirements

| ID | Requirement | Acceptance evidence |
| --- | --- | --- |
| NFR-01 | Bound payload bytes, components, text, query window, expansion work, calendars/feed, feed size and availability targets/coverage | Document defaults; boundary and over-limit tests; explicit failure instead of silent truncation |
| NFR-02 | No embedded-URI fetching or unbounded recurrence expansion | Malformed input, pathological rules, unknown zones and work-limit tests |
| NFR-03 | Reproducible SDK, parser, recurrence and time-zone behavior | Pin versions and time-zone data; CI formatting/analysis/tests/generated-file checks |
| NFR-04 | Protect calendar data and bearer URLs | Synthetic fixtures; redact tokens and request URLs in app/proxy/APM logs; no shared-cache disclosure |
| NFR-05 | Assess public-package readiness before publication | Metadata, licenses, example, changelog, version policy and publish dry run |
| NFR-06 | Safe host database integration | Namespaced tables; fresh migration and upgrade smoke test when prior schema exists |
| NFR-07 | Secret URLs resist guessing and can be revoked independently | Proposed minimum 256 random bits from CSPRNG; hashed token storage; no raw token persistence; denial after revocation including warm-cache paths |
| NFR-08 | Feed representation and validators reflect committed state | Consistent snapshot; deterministic serialization and metadata; content, membership, zone-data and serializer change tests |
| NFR-09 | Availability is complete, bounded and privacy-safe for the stated coverage | Consistent snapshot; limits/denials/unknown calendars never look free; no private event content; committed event and association changes reflected |
| NFR-10 | Authenticate scheduling authority and bound email/scheduling input and output | Spoof/delegation tests; reject or quarantine untrusted mail; recipient/size/rate limits; no response loops or feed-token write access; document integrity policy |
| NFR-11 | Durable scheduling transitions and mail intent survive retries/crashes | Atomic event/inbox/outbox writes; duplicate/out-of-order safety; cancellation replay protection; visible delivery state without an exactly-once claim |
| NFR-12 | Reminder scheduling/submission survives crashes and cannot revive superseded alarm work | Transactional due state/outbox, leases/idempotency, recovery scan, retry revalidation and expiry; no exactly-once or recall-after-provider-acceptance claim |
| NFR-13 | Notification integration protects recipient and private reminder data | Host-verified recipient/scope routing, authenticated streams, logout/access-revocation enforcement, minimal payloads and private-state isolation; disconnected clients recover through an authorized query/resubscription contract; platform/device credentials belong to external adapters |
| NFR-14 | Operate correctly with multiple concurrently active Serverpod instances in one deployment | At least two independent host processes sharing test storage; cross-instance reads/stale writes, warm-cache revocation, scheduling/worker races, durable claiming and instance-loss recovery; no sticky-routing or process-local-lock correctness dependency; declared authorization/revocation ordering and external-check races under ADR 0045 |
| NFR-15 | Maintain the example host/Flutter app as an automated integration-test application | CI runs real module/migrations, generated-client and feed HTTP tests, automated Flutter journeys, isolated synthetic fixtures and deterministic mail/notification adapters; single- and multiple-instance runs with recorded commands/results |

## Native ISO week convention

The maintainer requires ISO 8601 week numbering and Monday as the first day for native calendars. Week 1 is the week containing January 4, equivalently the first Thursday; weekday numbers run Monday 1 through Sunday 7. Display the ISO week-year, which can differ from the Gregorian year at New Year. Device locale must not change this convention. The current recurrence default is Monday; explicit WKST values, including non-Monday starts, must be honored for recurrence and its week-number calculations without changing native presentation. The core now exposes `IsoWeekDate.fromDate` under [ADR 0034](adr/0034-native-iso-week-fields.md); Flutter calendar layout remains pending. See [the behavior and examples](week-conventions.md) and [ADR 0032](adr/0032-iso-week-convention.md).

## Recurrence implementation boundary

A pure-core DATE-only rule parameter validator now exists under [ADR 0029](adr/0029-date-recurrence-rule-values.md). Its immutable lists and range/combination checks do not establish bounded occurrence queries, timed recurrence, COUNT/UNTIL evaluation, task lifecycle or interchange support. The maintainer confirmed sorted, duplicate-free native filters; the selected full first-release recurrence scope is unchanged. [ADR 0030](adr/0030-bounded-date-recurrence-generation.md) adds an initial bounded DATE-only generator; the maintainer selected rejecting a DTSTART that does not match its rule. Explicit work/result limits prevent partial-success truncation. [ADR 0031](adr/0031-date-recurrence-week-numbers.md) adds DATE-only yearly BYWEEKNO with scoped week-year evidence. [ADR 0033](adr/0033-date-recurrence-sets.md) adds bounded native DATE-only sets, preserving earlier inclusions and exclusion precedence without replenishing COUNT. [ADR 0036](adr/0036-date-event-series-overlap.md) adds bounded uniform-length DATE-only event overlap queries, including earlier starts, full unclipped spans and widened-range budget failures. [ADR 0037](adr/0037-date-only-single-occurrence-exceptions.md) adds native single-occurrence DATE identity, cancellation/replacement and moved/changed-length overlap queries with bounded target validation. [ADR 0038](adr/0038-date-only-this-and-future-timing.md) adds native DATE-only THISANDFUTURE shifts and span lengths ordered by original anchors, preserving single exceptions with shared bounded overlap queries. Timed/PERIOD sets and native UTC/zoned event timing edits now have separate evidence under [ADR 0040](adr/0040-bounded-temporal-core-completion.md). Range cancellation, task edit/lifecycle reconciliation, trusted production limits and service integration remain pending.

## Native calendar precision and supported dates

The maintainer selected **whole seconds** and ordinary dates in **[1970-01-01, 2100-01-01)** under [ADR 0041](adr/0041-whole-second-1970-2100-profile.md). This supersedes earlier microsecond and broad date ranges. No rounding/truncation is permitted. Supported non-ICS input formats may use all-zero fractional spellings; future ICS adapters must enforce RFC 5545 lexical grammar separately. Audit/processing timestamps are independent of calendar precision.

The explicit 2100-01-01 midnight boundary exists only for exclusive event/query ends, allowing all of 2099-12-31. It is not a start, RDATE/EXDATE or task date. Necessary UTC conversion spillover in 1969/2100 is calculation padding, not broader canonical storage. The initial generated profile keeps timezone 0.11.2 / IANA 2026e and calculates future transitions through the horizon. Unknown offsets fail; future rule changes require a data update and dependent-state recalculation. See [timezone data maintenance](timezone-data.md).

Unit-preserving durations retain calendar-first application and existing event/task positivity/cardinality rules. UTC/zoned/DATE recurrence, spans and timing edits retain their selected semantics. Alarm policy, durable upgrades, generated storage, service integration, parsing/serialization and client interoperability remain separate implementation/review work. Unpublished API changes may break earlier callers/tests; no production data migration is required.

## Confirmed RFC 5545 metadata choices

During the property review, the maintainer selected URI-only ATTACH links to host-managed files, searchable free-form event/task CATEGORIES with host validation, and CLASS labels with host-controlled disclosure/masking. The next batch confirmed editable plain-text COMMENT notes on events/tasks, editable event GEO coordinates with host/Flutter maps/address lookup, and descriptive event RESOURCES labels independent of host-managed resource links or bookings. A third batch confirmed TZNAME display-label preservation/export, TZURL URI metadata with no automatic retrieval, and import-preserved CONTACT text only, without native contact creation/editing. Batch 4 confirmed native/interchange basic RELATED-TO parent/child/sibling relationships, editable event/task URL links without retrieval, and capped automatic REPEAT alarms with configurable count/interval limits. Richer relationships and alarm identity/acknowledgement/snooze are selected in RFCs 9253/9074; numeric, lifecycle and expiry constraints remain implementation decisions. Batch 5 confirmed an explicit supported-property allowlist for IANA extensions, host-configured allowlist/validation for X-properties, and ALTREP URI metadata with ordinary text retained and host-owned retrieval/rendering. These policies do not approve unknown extension semantics. Batch 6 confirmed native/interchange CN participant/organizer display names, standard CUTYPE participant types with host-validated mappings, and host-authorized meeting participation delegation through DELEGATED-FROM/DELEGATED-TO. Names/types never establish identity or reserve resources; delegation never transfers ownership or grants calendar access. SENT-BY was subsequently confirmed in batch 8; iTIP task methods remain separate. Batch 7 confirmed DIR directory-reference URI preservation/export without lookup or identity import, validated native/interchange FMTTYPE media-type metadata on file links without content fetching/inspection, and native/interchange LANGUAGE tags in supported text/name contexts. Translation and multilingual presentation stay with host/Flutter; RFC property cardinality still applies. Batch 8 confirmed native/interchange MEMBER metadata with host validation, RANGE=THISANDFUTURE edits preserving occurrence identity and recalculating bookings/alarms, and native actions/scheduling interchange for host-verified SENT-BY authority. Imported claims never prove membership or authority, expand invitees or grant access. Arbitrary recurrence-pattern changes require separate series-edit rules. Batch 9 confirmed bounded hourly/minutely event recurrence and BYHOUR/BYMINUTE support under RFC combination rules, while deferring FREQ=SECONDLY and BYSECOND. Ordinary timestamps retain seconds; occurrence rules do not guarantee exact job/push timing. Numeric budgets and task recurrence semantics remain separate, and limits must never silently produce incomplete availability as free. Batch 10 confirmed bounded native/interchange BYYEARDAY, BYWEEKNO and BYMONTH support, respecting RFC combinations, leap years and week/year boundaries. Fiscal/school-week calendars are outside this choice; numeric limits and task recurrence semantics remain separate. Batch 11 confirmed bounded native/interchange BYSETPOS and all WKST week-start values, defaulting to Monday when omitted. Holiday/business-day calculation and Flutter week layout remain separate. All explicitly Undecided RFC 5545 matrix rows have now been reviewed; the maintainer subsequently promoted all Proposed RFC matrix rows to Yes — planned in the RFC tables; detailed policies still require implementation review. Embedded binary attachments are excluded. Labels never override host calendar permissions or automatically publish data; attachment content/storage/access stay with the host. Exact defaults, limits, field projections and unasked parameters remain open. See [ADR 0010](adr/0010-rfc5545-property-decisions.md) and the [property matrix](rfc/rfc-5545.md).

## Shared RFC 7953 profile

Apply the selected RFC 5545 metadata, host disclosure/validation, no-fetch URI, import-only CONTACT, allowlist, bounded recurrence and atomic/no-loss principles to legal RFC 7953 contexts under [ADR 0012](adr/0012-calendar-availability-policy.md). Availability starts/ends use UTC or zoned DATE-TIME; date-only/floating forms and event/task-only properties or nested alarms are not enabled. Keep PRIORITY/BUSYTYPE semantics specific to availability. The maintainer subsequently selected a per-calendar no-applicable-rule setting defaulting to unbooked time free, separate calendar results and authenticated-only raw rule APIs/import/export under [ADR 0012](adr/0012-calendar-availability-policy.md). An unavailable fallback is the proposed alternative setting; no setting overrides applicable rules/bookings or makes unknown coverage free. Raw definitions are excluded from bearer feeds. Optional person/resource summaries use host-selected contributing calendars and combine their blocking bookings without merging calendar results. Admin-only associations do not imply contribution, and summary access does not imply calendar-detail access. Summary free time requires every contributor to be free after independently applying its rules, fallback and bookings with complete coverage; no cross-calendar union or priority override. Common-free search intersects resulting subject availability; native rule management/interchange and calculated free/busy/search stay required.

## Approved RFC matrix baselines

The maintainer approved every previously Proposed RFC matrix row as Yes — planned under [RFC scope](rfc/README.md): 35 rows across RFCs 5545, 5546, 7986, 9074, 9110 and 9111. This selects the documented baselines while preserving deferred/host-library categories and component boundaries; subsequent review resolved all listed Undecided feature statuses. Implementation, detailed constraints and client verification remain pending.

## RFC 7986 metadata review

The maintainer confirmed editable calendar/feed URL metadata without fetching, searchable free-form calendar CATEGORIES with host validation and a configurable REFRESH-INTERVAL minimum polling hint in native APIs/interchange and feed metadata. Keep labels independent of event labels and permissions, and links separate from subscription credentials. Refresh hints do not guarantee client polling or replace conditional HTTP/access checks. See [ADR 0014](adr/0014-rfc-extension-decisions.md). The next batch confirmed private preservation of imported SOURCE for authenticated interchange (retained on unrelated edits, omitted from subscription output, without native editing or fetching), native/interchange calendar IMAGE links to host-managed files and standard image DISPLAY hints. No embedded binary, downloading, resizing or file storage is added; host/Flutter controls rendering/disclosure. The final RFC 7986 batch confirmed native/interchange event/task CONFERENCE links, host-validated organizer/attendee EMAIL metadata and conference FEATURE/LABEL tags/text with moderator-only access details withheld from attendees. Provider meeting creation/joining and identity/address authority stay host-owned; VTODO scheduling mail remains deferred. Event/task images are outside the selected profile; LINK labels are selected separately under RFC 9253. All explicitly Undecided RFC 7986 rows are resolved; detailed constraints and implementation remain pending.

## RFC 9073 structured metadata review

The maintainer selected structured PARTICIPANT, VLOCATION and VRESOURCE for native event/task APIs and interchange under [ADR 0014](adr/0014-rfc-extension-decisions.md). Host validation/disclosure and explicit identity/resource associations remain required; these records do not create directories, replace ATTENDEE, send invitations, grant access or reserve resources. Maps/geocoding stay host/Flutter concerns. The next batch confirmed standardized LOCATION-TYPE vocabulary, every standard PARTICIPANT-TYPE category and the four standard RESOURCE-TYPE categories, with host validation/disclosure and native/interchange support. Additional resource registry values need explicit profile approval. Type labels do not change identity links, scheduling roles, permissions, assignments or bookings. The next batch confirmed host-validated PARTICIPANT CALENDAR-ADDRESS metadata, URI-only native/interchange event/task STYLED-DESCRIPTION with ordinary plain-text DESCRIPTION retained, and URI-only STRUCTURED-DATA links in events/tasks and approved structured components. No inline rich/data payloads, fetching/rendering or directory import is added; links/addresses grant no identity or scheduling authority. The next batch confirmed native/interchange presentation ORDER and schema URI/declared media-type metadata, plus DERIVED preservation/export with read-only values for ordinary clients and trusted host source updates. No schema/content fetching, interpretation, automatic conversion or derivation engine is added. The final RFC 9073 batch confirmed bounded RFC-defined nesting and selected core fields only in legal component contexts. Host-enforced participant permission is required for location disclosure; no arbitrary recursion or wholesale event-property inheritance. CONTACT stays import-only and content URI-only where supported. All RFC 9073 Undecided rows are resolved; exact allowlists, schema, numeric limits and implementation remain pending.

## RFC 9253 relationship metadata review

The maintainer selected event/task CONCEPT formal category URIs with native editing/search, typed LINK support and scoped REFID grouping/search in native APIs/interchange under [ADR 0014](adr/0014-rfc-extension-decisions.md). Host validation and server-side object authorization apply; values grant no access or identity/membership authority. Do not fetch links/vocabularies, infer category hierarchies or add project/dependency workflows. The next batch selected native/interchange LINK UID and URI targets with explicit scope, independent target authorization and correct source/publication UID mapping; XML-REFERENCE is deferred and rejected explicitly. URI metadata is not fetched and must not leak private identifiers or subscription credentials. The following batch confirmed host-approved LINKREL allowlists, editable LINK labels/target language/declared media types and authorized cross-calendar links. Source/target authorization and disclosure remain independent; no access inheritance, private target/credential leakage or cascade deletion. Relations are metadata unless explicitly implemented. The next batch confirmed legal RELATED-TO UID/URI extensions with UID hierarchy targets retained, authorized REFID/CONCEPT group references and validated FIRST/NEXT ordering with bounded traversal. No workflow, recurrence-master inference, rescheduling or cascade deletion is added. LINK UID targets stay within one declared collection; cross-collection links use authorized URI targets. The final RFC 9253 batch confirmed all four temporal dependency relations, bounded signed GAP intervals and DEPENDS-ON as native/interchange metadata with authorization/validation. They do not automatically move dates, block task transitions, propagate status, reserve time, calculate working days/holidays or execute workflows. All RFC 9253 Undecided rows are resolved; XML references remain deferred and detailed graph/reference/limit policies and implementation remain pending.

## Subscription HTTP review

The maintainer selected an ETag-only initial HTTP feed contract, deferring Last-Modified/If-Modified-Since/If-Unmodified-Since and byte-range/partial responses. Subscription URLs serve fixed text/calendar output rather than negotiated JSON/XML. Preserve normal GET/HEAD/If-None-Match/304 and current publication authority checks; ICS LAST-MODIFIED metadata remains independent. See [ADR 0016](adr/0016-subscription-http-profile.md). The next batch selected If-Match handling in the feed adapter (strong comparison, RFC precedence and 412 on failure after authority checks), optional host-declared intended-audience Content-Language and deferred subscription redirects. Native revisions/per-property LANGUAGE remain distinct; no language negotiation, login redirect or replacement-credential exposure. The final batch selected explicit privacy-safe 400/405/429/503/500 errors, retaining opaque credential 404 and If-Match 412. Every error/denial uses Cache-Control: no-store with no negative-response caching. Successful responses use Cache-Control: private, no-cache, max-age=0, must-revalidate; omit proxy-revalidate and Expires initially. Failures never appear as empty successful feeds or 304; cache policy does not erase downloaded data or control polling. All listed RFC feature rows now have selected statuses; detailed constraints and implementation remain pending.

## Review clarifications

[ADR 0017](adr/0017-profile-review-clarifications.md) confirms recurring tasks in native APIs and standalone VTODO interchange, known named zones with validated matching VTIMEZONE definitions initially, and deferred standalone VFREEBUSY file import. Arbitrary custom zones remain deferred. Define recurring-task occurrence/completion behavior and exact zone/alias validation before implementation. These choices do not enable VTODO scheduling mail, task dates as implicit bookings, or task publication in event feeds.

## Definition of a working first project

- [ ] Review detailed ADR proposals and resolve the open profile/policy choices.
- [ ] Finalize selected RFC 9073/9253 profile constraints and advanced RFC 9074 review; approve the required alarm/profile and notification boundaries without blanket extension claims.
- [ ] Clean-checkout Flutter/Serverpod host demonstrates calendars/tasks, scheduling, per-person/room availability and common-slot search, external subjects, durable CRUD, recurrence and subset feed URL management.
- [ ] FR-01 through FR-31 and NFR-01 through NFR-15 have recorded evidence.
- [ ] Automated example host/Flutter app and generated-client journeys, protocol tests and multiple-active-instance concurrency/recovery checks pass. External subscription targets pass the declared feed subset; scheduling/mail targets are selected separately and need not expose every module feature.
- [ ] Demonstrate recurring opening hours/overrides, invitations, attendee responses, updates/cancellation and inbound/outbound email crash/retry behavior.
- [ ] Demonstrate alarm recalculation/cancellation/recovery, reusable notification handoff and connected Flutter streaming with approved actions, authorization loss, disconnect/reconnect and cross-instance evidence; define missed-notification recovery without promising background mobile delivery.
- [x] Document refresh delays and retained copies after revocation in the [subscriber guide](http-event-feeds.md#what-subscribers-should-expect).
- [ ] Publication remains a separate release decision.

## Initial scaffold evidence

[ADR 0021](adr/0021-initial-workspace-scaffold.md) and the [validation record](scaffold-validation.md) describe the initial package/authentication milestone. It supplies local generated-client/Flutter smoke evidence for part of FR-01/FR-27 and the multi-instance foundation; it does not complete those requirements, any calendar feature, CI acceptance or external compatibility. Domain, notification delivery and release checks remain pending.

## Native presentation/text increment

The maintainer selected separate native and protocol description/color, native opaque RGB hex versus RFC CSS3 color names, optional preserved multiline native descriptions capped at 16,384 code points, and NAME/DESCRIPTION language variants plus COLOR before other metadata. [ADR 0050](adr/0050-calendar-presentation-and-protocol-text.md) and [the metadata guide](calendar-metadata.md) record the limited FR-02/08/24 implementation and remaining wire/feed requirements. Field editing/storage alone does not fulfill FR-06/14 interoperability.

## Links, categories, images and refresh increment

The maintainer selected HTTP/HTTPS links without user information, exact case-sensitive category text matching with optional language tags, and positive unit-preserving refresh hints with a one-year editing cap. [ADR 0051](adr/0051-calendar-links-categories-images-refresh.md) defines the cap as 365-day equivalent and keeps schema/limit/query mechanics under review. [The guide](calendar-links-and-categories.md) records this limited native FR-02/08/24 increment, including group-authorized category filtering, no link/image fetching or polling and pending parser/export/feed work.

## Native calendar protocol identity/time increment

The maintainer confirmed separate generated native calendar protocol UIDs and automatic whole-second UTC modification time for calendar metadata/settings/association changes. [ADR 0052](adr/0052-calendar-protocol-identity-and-revision-time.md) and [the guide](calendar-protocol-identity.md) describe read-only independent disclosure, shared database time, stable UID/backfilled upgrades and unchanged minimal deletion markers. This limited FR-02/08/24 increment does not implement imported-source identity, full VCALENDAR change tracking or feed validators; event/task and publication changes require separate handling.

## First native event increment

The maintainer selected non-recurring CRUD first, optional/empty summary with an example-only placeholder, separate cancellation/content deletion and separate lifecycle permission. [ADR 0053](adr/0053-first-native-single-events.md) and [the guide](native-single-events.md) describe this scoped FR-03/04/08/27 implementation, typed core timing, actual parent/event host context, bounded authorized lists, transactional revisions and minimal deletion markers. Recurring event persistence/occurrence edits, full metadata, free/busy, scheduling, alarms and ICS/feed interoperability remain pending; event changes do not update the parent calendar's metadata time.

## Native event recurrence increment, 2026-10-21

The maintainer selected recurrence storage/bounded API and example previews first, preserving and validating explicit inclusion/exclusion dates during pattern replacement. [ADR 0054](adr/0054-native-event-recurrence-and-previews.md) and [the native guide](native-event-recurrence.md) describe the FR-03/04/08 increment: DATE/UTC/named-zone definitions, sorted filters/dates, actual parent/event/query policy context, separate preview authority/timing disclosure and complete-or-failure overlap queries. Individual/future occurrence editing, cross-event chronological queries and complete availability, ICS/feed and external-client interoperability remain pending. Existing temporal/ISO/WKST/profile guards remain unchanged. This updates earlier statements that all recurring event persistence remains pending; it does not complete recurrence edit lifecycle or the first release.

## Native occurrence timing increment, 2026-10-21

The maintainer selected timing edits for one/this-and-future, single cancellation/restoration, preservation with orphaning-pattern rejection, and deferred future cancellation. [ADR 0055](adr/0055-native-occurrence-timing-edits.md) and [the guide](native-occurrence-timing.md) describe this FR-03/04/08/27 increment. Dedicated actions preserve original identity and master content, use current event revision and actual parent/event/action policy context, and revalidate retained overrides during master changes. Summary/description/location/status/transparency remain on the series. This supersedes earlier blanket pending statements for native timing edits only; content overrides, future cancellation, availability, ICS/feed/scheduling and alarm execution remain pending.

## Native event future content

[Accepted ADR 0206](adr/0206-native-event-future-content.md) extends
native recurring-event editing under FR-03, FR-04 and FR-08 and
relative reminder projection under FR-29. The scoped implementation
adds independent per-field rules from an exact original, protected
occurrence previews, and explicit rejection of current-state wire
projections that cannot represent the rules faithfully. Existing
standalone and scheduling RANGE text remains anchor-local.
[Implementation and validation](native-event-future-content.md)

## First per-calendar free/busy increment, 2026-10-21

The maintainer selected per-calendar free/busy before RFC 7953 working-hours rules and subject/common-slot search, with tentative opaque bookings blocking time and classified separately. [ADR 0056](adr/0056-first-calendar-free-busy.md) and [the guide](calendar-free-busy.md) describe this partial native FR-16/17/27 implementation: independent calendar/source busy authority, complete/unknown coverage, effective recurring/overridden booking intervals, saved fallback, UTC classifications and no private source identities/counts. Limits/denied coverage cannot appear free. Broader RFC 7953 metadata/override/interchange support, cross-scope/group-expansion coordination, VFREEBUSY serialization, scheduling, alarms and external-client/feed interoperability remain pending.

## Native working-hours increment, 2026-10-21

The maintainer selected optional definition validity bounds and explicit UTC/named-zone timing per opening, independent of the calendar's all-day zone. The approved batch adds recurring hours/inclusion/exclusion dates, priority, closed-time type and per-calendar composition; rich metadata and opening-occurrence overrides follow separately. [ADR 0057](adr/0057-native-working-hours.md) and [the guide](native-working-hours.md) distinguish the native implementation from remaining full RFC 7953 interchange, subject/common-slot search and feed/client evidence. Source projection remains independent from raw rule disclosure; denied or incomplete coverage never establishes free time.

## Host-resolved subject availability increment, 2026-10-21

The maintainer confirmed an initial single trusted host scope and summary authority independent of direct calendar query access. [ADR 0058](adr/0058-subject-availability-search.md) and [the implementation guide](subject-availability-search.md) add native `CalendarAvailabilityTarget`, search query/mode/view, slots and subject results, reusing existing storage. Complete authoritative host resolution, per-source projection, final mapping/authority rechecks, shared work budgets and complete-only free intersections now support per-target/common-free modes. Empty/denied/unresolved/foreign/over-limit coverage never establishes free time. No source calendar IDs or private resolver/scope versions are disclosed. Cross-scope coordination, group-member expansion, large-calendar indexing, wire output and reservation remain separate work; broader logical models/interoperability scope remain proposed.

## Opening edits and scoped rule metadata, 2026-10-21

The maintainer selected the shared single/future timing and skip/restore policy, retained edits with orphan rejection, and legal text/categories/comments plus definition-only URL/CLASS first. [ADR 0059](adr/0059-availability-occurrence-edits-and-metadata.md) and [the native guide](availability-occurrences-and-metadata.md) add opening edit/query/preview DTOs, separate active-data override state, metadata/preview/action host gates and exact authorized category filtering. These changes immediately affect native calendar/subject/common-free calculation without disclosing metadata there. Organizer/language/ALTREP/extensions/CONTACT interchange, full protocol stamps, envelope duration shorthand, occurrence text/future cancellation and wire evidence remain pending. Existing temporal/profile guards and complete-or-unknown behavior remain unchanged.

## Native availability publication metadata increment, 2026-10-21

The maintainer selected dedicated host organizer approval, annotations on existing text and bounded host-validated private X-properties under [ADR 0060](adr/0060-availability-publication-metadata.md). [The native guide](availability-publication-metadata.md) records the scoped DTOs, per-comment parameter association, legal contexts, limits, no-fetch behavior and independent preliminary/final approval. Nullable nested JSON additions preserve old rows without a table migration. This supersedes earlier pending wording only for these native fields: CONTACT, arbitrary wire grouping, individually profiled IANA extensions, scheduling authority and import/export/feed interoperability remain pending.

## Native availability protocol lifecycle increment, 2026-10-21

The maintainer selected actual-change SEQUENCE, stable protocol state on identical saves and independent opening timestamps with an explicit legacy baseline under [ADR 0061](adr/0061-availability-protocol-lifecycle-and-envelope-duration.md). [The native guide](availability-protocol-lifecycle.md) records server-managed values, readonly host/API context, nullable storage, no-write legacy reads, overflow/revision guarantees and positive unit-preserving envelope duration. This supersedes earlier pending wording for those native increments only. Full wire exception-component/source metadata, parser/export, CONTACT, scheduling and feed/client interoperability remain pending.

## Bounded syntax foundation increment, 2026-10-21

The maintainer selected strict UTF-8/CRLF input under [ADR 0062](adr/0062-bounded-icalendar-syntax-foundations.md). [The syntax guide](icalendar-syntax.md) records immutable ordered syntax, retained unknown/repeated data, separate TEXT/RFC 6868 parameter codecs, bounded atomic failure and deterministic folded output. These pure Dart syntax models add no Serverpod tables/endpoints or domain mapping. Semantic profile validation, supported-source preservation, database import, authorized export, scheduling and HTTP feed/client interoperability remain pending; syntax acceptance alone grants none of them.

## Typed iCalendar temporal values, 2026-10-22

[ADR 0063](adr/0063-icalendar-temporal-value-codecs.md) adds scoped pure DATE, UTC/named-zone DATE-TIME and DURATION wire-to-core codecs; [the guide](icalendar-temporal-values.md) records strict forms, endpoint gating, exact integer/resource bounds and normalization. Existing temporal policy is unchanged. Complete component/property validation, VTIMEZONE matching, recurrence wire mapping, source-preserving database import, authorized export and HTTP feeds remain pending. Value acceptance alone establishes no domain authorization or client interoperability.

## First standalone event adapter, 2026-10-22

[ADR 0065](adr/0065-first-vevent-wire-adapter.md) and [the profile guide](icalendar-event-adapter.md) implement pure non-recurring VEVENT mapping for DATE/UTC/named-zone spans, basic text/state and source protocol metadata. Supplied VTIMEZONE definitions must match pinned IANA offsets over the full profile plus calculation-only UTC edges; the maintainer selected bounded explicit/yearly observances and validation-only earlier seeds. Accepted source syntax is retained; unsupported components/properties/parameters fail before any semantic result. This supersedes older blanket wire-pending wording only for the documented subset. No database import/identity reconciliation, authorized export, scheduling/alarm activation, HTTP feed or external-client compatibility is claimed.

## Recurring event master wire increment, 2026-10-22

The maintainer selected recurring VEVENT masters next, leaving PERIOD additions and separate occurrence-override components to later batches. [ADR 0066](adr/0066-recurring-vevent-master-adapter.md) and [the guide](icalendar-recurring-masters.md) implement typed RRULE/start-only RDATE/EXDATE mapping, strict grammar/profile/DTSTART checks, retained source and calendar-wide raw/work limits. Canonical core semantics preserve earlier inclusions, EXDATE precedence, COUNT, explicit WKST and DST behavior. Output puts FREQ first without altering retained source. This supersedes older recurrence-wire-pending wording only for the master subset; database import/export, identity reconciliation, scheduling/alarms and HTTP feeds remain pending.

## Scoped PERIOD wire increment, 2026-10-22

[ADR 0067](adr/0067-vevent-period-additions.md) adds pure [timed RDATE PERIOD adaptation](icalendar-recurring-masters.md#period-valued-rdate-additions), preserving exceptional end/duration forms, original identities and bounded rejection semantics. This supersedes older blanket PERIOD-wire-pending notes for that subset only. Native module PERIOD storage, occurrence components, authenticated database import/export, scheduling/alarms and HTTP feeds remain pending; no external-client compatibility follows.

## Scoped occurrence-component increment, 2026-10-22

[ADR 0068](adr/0068-vevent-occurrence-components.md) adds pure [single timing/cancellation and timing-only THISANDFUTURE component adaptation](icalendar-occurrence-components.md) to the existing core, preserving original identities, source metadata and bounded rejection. This is the maintainer-approved next feature batch. The maintainer also confirmed the matching in-file master requirement and omission-based content inheritance with supplied differences rejected; API/limit mechanics remain reviewable. It supersedes older blanket occurrence-wire-pending wording only for this subset; per-occurrence content/future cancellation, authenticated database import/export, scheduling/alarms and feeds remain pending. No external-client compatibility is claimed.

## Scoped availability wire increment, 2026-10-22

The maintainer selected the timing/composition-first slice and positive opening intervals under [ADR 0069](adr/0069-first-availability-wire-adapter.md). [The pure adapter](icalendar-availability-adapter.md) maps standalone VAVAILABILITY/AVAILABLE timing/recurrence/overrides, priority/BUSYTYPE, basic text and source protocol timestamps to bounded core composition inputs. This supersedes older blanket availability-wire-pending wording only for that subset. Rich metadata (including organizer/contact/extensions), authenticated database import/export, host authorization/reconciliation, scheduling/alarms and HTTP publication remain pending; no external-client compatibility follows.

## Availability wire metadata increment, 2026-10-22

[Availability wire publication metadata](icalendar-availability-metadata.md) under [ADR 0070](adr/0070-availability-wire-metadata.md) now validates and preserves organizer, legal URL/class, repeated category/comment/contact groups and bounded trusted private extensions. This supersedes earlier pending/rejection wording only for this pure adapter slice. CONTACT remains source-only; authenticated database import/export, current host approval and feeds remain pending. The next selected import increment is create-only, rejecting existing protocol UIDs; updates/reconciliation remain separate.

## Availability import storage decisions, 2026-10-22

[ADR 0071](adr/0071-create-only-availability-import.md) records confirmed create-only availability import choices: extend storage to preserve the supported wire profile first, detect active UID conflicts within the destination calendar, retain source protocol versions separately from database import time/API revisions, require separate import authority plus per-definition create authority, and keep native opening UUIDs distinct from text protocol UIDs. [The storage/import contract](availability-import.md) proposes models, migration, authorization, atomicity and validation gates. These extensions and the import endpoint remain unimplemented; physical/API mechanics still require review.

## Availability storage prerequisite increment, 2026-10-22

[ADR 0072](adr/0072-source-preserving-availability-storage.md) and [the storage guide](availability-storage.md) implement source-preserving availability prerequisites: text protocol UIDs with native UUID separation, grouped categories/read-only CONTACT, availability PERIODs, source component versions and data-preserving upgrades. Native edits/calculation enforce the expanded state; pure conversion supplies no host authority or database import. Authenticated create-only import remains the next batch under ADR 0071.


## Create-only availability import, 2026-10-22

[ADR 0073](adr/0073-authenticated-create-only-availability-import.md) and [the import guide](availability-import.md) now implement the bounded authenticated availability import profile after ADR 0072 storage. This supersedes earlier import-pending wording only for standalone supported VAVAILABILITY files: separate import/create authority, current organizer/private-extension checks, source versions, destination-active UID conflicts and full-file atomicity with authorized minimal receipts. FR-06/07/08/18 gain this scoped increment; authorized export, source reconciliation, other component import, HTTP feeds and external-client interoperability remain pending.


## Authenticated availability export, 2026-10-22

[ADR 0074](adr/0074-authenticated-availability-export.md) and [the export guide](availability-export.md) add current-state standalone availability output. The maintainer selected explicit definitions from one calendar and all-or-nothing authorization/availability. Require independent export and raw-read rights with full immutable selection context, reauthorize after serialization, preserve the supported component data and generate full-horizon pinned VTIMEZONE definitions. Native skip/restoration state, missing component checkpoints, duplicate opening source UIDs across selected definitions and over-limit/out-of-profile state reject explicitly. Export is a read with no revision/time changes and no HTTP feed or scheduling side effects. This supersedes export-pending wording only for the declared availability slice; source reconciliation, other component import/export, feeds and external-client interoperability remain pending.


## Availability replacement contract, 2026-10-22

[ADR 0076](adr/0076-availability-replacement-implementation.md) implements the scoped [availability replacement operation](availability-update.md#implemented-operation): private active-row source baselines, revision-bound explicit selections, exact source UID matching, local-conflict rejection, equal/lower source sequence handling, stable matching opening UUIDs and true authorized no-ops. Replacement requires import, dedicated replacement and current raw-read authority plus applicable edit rights, with final full-batch and organizer/extension checks. Changed members retain exact incoming protocol timestamps/omissions and atomically update their baseline/revision with one scope generation bump. Old/native-created rows have no assumed baseline. Adoption/overwrite, mixed upsert, broader source synchronization, feeds and scheduling remain separate.

## Privacy-safe VFREEBUSY export, 2026-10-22

[ADR 0077](adr/0077-privacy-safe-calendar-freebusy-export.md) and [the VFREEBUSY export guide](freebusy-export.md) add authenticated per-calendar UTC snapshots, using complete booking/working-hours coverage and independent export/query/source-projection authority. Unknown coverage rejects rather than appearing free. Output contains classified periods, fresh snapshot identity/time and bounds, without private source details or IDs. Current authority is repeated after serialization; stored state is unchanged. Subject/common-free export, scheduling, HTTP feeds and external-client interoperability remain separate.


## Event import contract, 2026-10-22

[ADR 0078](adr/0078-create-only-event-import-and-storage.md) and [the event import contract](event-import.md) confirm storage extension before create-only VEVENT import: destination-active exact UID conflicts, retained independent source versions/omissions, separate import/create/lifecycle rights, native CONFIRMED for omitted STATUS with source omission retained, and a private active-row source baseline from the first import. Decoded components are preserved while envelope/zone presentation is regenerated. Actual native component changes advance versions; identical normalized saves keep protocol state; annotations require explicit changes; legacy local initialization invents no import history. This records the original contract batch; ADR 0079 now implements its storage prerequisite as described below. The authenticated create-only import API now follows under ADR 0080; concrete mechanics remain under draft review.


## Event storage prerequisite, 2026-10-23

[ADR 0079](adr/0079-source-preserving-event-storage.md) and [the storage guide](event-storage.md) extend native events with stored PERIOD additions, retained text annotations, source property presence, independent component versions and a private baseline representation. Native edits, previews and occupied-time calculations use the retained values. Source conversion is pure and grants no authority; create-only VEVENT import now follows under ADR 0080; event export, source updates, feeds and scheduling remain pending. ADR 0080 now implements the selected create-only import; current-state event export is the next recommended area.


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

## Task import contract and storage proposal, 2026-10-23

[ADR 0097](adr/0097-create-only-task-import-contract.md) confirms the first create-only task import boundary, separate import/create/progress authority, exact destination-active UID conflicts, independent source versions and a private active-row baseline. Imported non-recurring tasks keep unknown prior progress even when current fields look neutral; no clean history or recurrence-conversion eligibility is inferred. [ADR 0098](adr/0098-task-source-storage-model.md) implements the scoped current-source-storage/native-retention prerequisite. Authenticated task import/export and alarm/runtime acceptance remain open; the contract alone does not satisfy them.

## Source-preserving task storage increment, 2026-10-23

[The storage guide](task-source-storage.md) records the ADR 0098 current source metadata/component-version and private-baseline prerequisite. Source values remain read-only, inert and unarmed; assignment-only edits keep protocol versions unchanged and occurrence progress versions its own component. Native projections must agree with source state, and incompatible edits reject. This supersedes the immediately preceding storage-pending/proposal notes only for the scoped storage increment; task import/export, native metadata editors, alarm runtime and external-client evidence remain separate.

## Create-only task import increment, 2026-10-23

[ADR 0099](adr/0099-authenticated-create-only-task-import.md) implements the scoped authenticated standalone VTODO import portion of FR-25/27, with exact destination UID conflicts, independent final authority, unknown prior progress and preserved optional source versions/metadata. No imported history/assignment/activation is inferred. Task export, remaining native exception/editor work and alarm/runtime requirements remain open. See [the import guide](task-import.md#implemented-create-only-operation).

## Current task export increment, 2026-10-23

[ADR 0100](adr/0100-authenticated-current-task-export.md) and [the task export guide](task-export.md) add read-only current-state standalone VTODO output with explicit revision-bound complete-series selection. Export requires independent export, full ordinary task disclosure and rich-source-read authority, checked again after serialization. Preserve supported source metadata/progress/versions; exclude private baselines, native assignments/history and alarm activation. Native exceptions, source replacement/adoption, feeds/runtime and external-client evidence remain separate. This supersedes older task-export-pending wording only for this bounded profile.

## Single task occurrence timing, 2026-10-23

[ADR 0101](adr/0101-single-task-occurrence-timing.md) and [the timing guide](task-occurrence-timing.md) extend the scoped native/wire task profile with single complete timing replacements, effective-start previews and progress/history preservation. Explicit DTSTART replaces complete occurrence timing; absent DUE/DURATION clears the deadline. Capture current progress for a new own component without adding history, and reject incompatible retained alarm anchors. Task source baselines advance to v2; older imports require explicit reimport, without automatic repair or development reset. This supersedes earlier progress-only/timing-pending wording for this slice only. Future timing/content, source reconciliation, feeds/runtime and client evidence remain separate.

## Task future timing, 2026-10-23

[ADR 0102](adr/0102-task-future-timing.md) and [the future timing guide](task-future-timing.md) extend single timing with absolute civil shifts, replacement deadline forms and independent single edits. VTODO RANGE=THISANDFUTURE propagates timing only; independently optional source progress belongs only to the anchor. Preserve every original/progress/history record, reject orphaning edits and conflicting timing scopes, and keep source alarms unarmed. Nullable storage and canonical true-or-absent source flags preserve valid non-range v2 baselines. This supersedes earlier future-timing-pending/RANGE-rejection notes for this bounded profile; content/future cancellation, reconciliation, feeds/runtime and client evidence remain separate.

Accepted [ADR 0203](adr/0203-native-task-future-cancellation.md)
links native recurring task cancellation and restoration to FR-25 and
reminder invalidation to FR-29. It preserves the original progress and
history and requires explicit authorization for the saved cutoff.

[Accepted ADR 0205](adr/0205-native-task-future-content.md) extends
native recurring-task editing with explicit per-field future rules.
The feature preserves the scoped standalone VTODO profile and
requires explicit disclosure of effective future content.
[Implementation guide](native-task-future-content.md)

## Selected task occurrence content, 2026-10-23

[ADR 0103](adr/0103-single-task-content-overrides.md) and [the content guide](task-occurrence-content.md) add selected-field set/clear/inherit for summary, description, location and priority. Omitted fields follow the series; explicit source values stay pinned. RANGE content/progress apply only to the anchor while timing propagates. Opt-in preview groups independently protect effective values and override presence. Preserve progress/history and own versions; source baselines advance to v3 for the changed repetition policy, with explicit recreation/reimport of older imports and no development reset. This supersedes earlier blanket task-content rejection/pending and v2 compatibility notes for this later scoped increment. Future content, source reconciliation, feeds/runtime and client evidence remain separate.

## Explicit task source replacement, 2026-10-24

[ADR 0104](adr/0104-task-source-replacements.md) and [the replacement guide](task-source-replacement.md) extend create-only task import with explicit revision-matched, all-or-nothing existing-series replacements. Current v3 baselines protect local content/progress, native assignments survive, lower master SEQUENCE rejects, equal is allowed and exact source timestamps/omissions remain intact. Identical replacements are true no-ops without adopting local edits. Require independent import/replacement, full ordinary-detail and rich-source-read authority plus applicable update/progress gates; historical snapshots stay private and source alarms stay unarmed.

Accepted [ADR 0207](adr/0207-explicit-task-and-availability-source-reconciliation.md)
adds [equivalent-source adoption](equivalent-source-adoption.md) for existing
task masters and availability definitions under FR-18, FR-25 and FR-27.
It preserves native state and establishes the private baseline for later
authorized replacement. Intentional overwrite, mixed import and upstream
synchronization remain separate decisions.

## Explicit event source replacement, 2026-10-24

[ADR 0105](adr/0105-event-source-replacements.md) and [the replacement guide](event-source-replacement.md) add explicit atomic existing-series replacement under independent import/replacement/full-detail and applicable edit/lifecycle authority. Current recorded baselines protect local edits; lower master SEQUENCE rejects, equal is allowed and source timestamps/omissions stay exact. Identical retries change nothing and never adopt a dirty baseline. Lifecycle checks include master status transitions and changes to the exact set of cancelled originals, including removal. Historical snapshots stay private. This supersedes earlier event-replacement-pending statements only for this bounded slice; adoption/overwrite, mixed synchronization, richer profiles, scheduling and feeds remain separate.

## Selected event occurrence content, 2026-10-24

[ADR 0106](adr/0106-single-event-content-overrides.md) and [the content guide](event-occurrence-content.md) extend events with selected summary/description/location exceptions, explicit clear/inherit, protected preview groups and anchor-local own wire text/annotations. Content-only exceptions preserve timing inheritance and reject lossy export; explicit timing components can round-trip local content. Master edits preserve pinned fields. Private event-source-v2 baselines supersede v1, which rejects fail-closed and requires explicit development recreation/reimport; no automatic reset/adoption is performed. This supersedes earlier timing-only/content-pending wording only for this scoped slice. Future content/cancellation, richer profiles, scheduling and feeds remain separate.

## Read-only event source metadata, 2026-10-24

[ADR 0107](adr/0107-read-only-event-source-metadata.md) and [the metadata guide](event-source-metadata.md) add source-preserved CLASS/URL and grouped CATEGORIES/COMMENT/CONTACT with legal annotations. Native editors retain these values; source-only values grant no authority and cause no retrieval. Independent `readEventSource` gates complete export and source replacement, including no-op/final paths. Omitted occurrence metadata inherits and explicit values must match the master; native metadata-only originals preserve timing inheritance and reject lossy export. Nullable server-only JSON fields preserve v2 baseline compatibility, with no new table columns or automatic reset. Broader/native metadata editors and other profiles remain separate. Broader batch verification is recorded in scaffold-validation.md.


### Event source participants — ADR 0108

[Inert event source participants](event-source-participants.md) now extend the bounded read-only source profile with ORGANIZER/ATTENDEE, preserved through storage, native edits and authorized import/export/replacement. They remain outside ordinary responses under independent source-read permission, with no host identity mapping, authority or invitations. Omitted own claims inherit; explicit claims must match the master. Native participant editors, richer profiles and scheduling remain separate.


### Inert event source references — ADR 0109

[The bounded source-reference profile](event-source-references.md) preserves unresolved RELATED-TO UIDs and URI-only ATTACH values through storage, native edits and authenticated import/export/replacement. Existing source-read authority protects disclosure; no native graph, target/file access, fetching, mail copying or scheduling follows. Extended relationships and native editors remain separate. Nullable source JSON adds no table columns/migration and preserves prior v2 snapshots; a narrow decoder correction handles omitted empty participant parameter maps without changing canonical bytes.

## Unarmed event source alarms, 2026-10-24

[ADR 0110](adr/0110-unarmed-event-source-alarms.md) now extends the supported source profile with [unarmed VEVENT DISPLAY alarms and bounded sibling snoozes](event-source-alarms.md). Nullable immutable server-only alarm/duration DTOs use existing metadata JSON, without table changes or a migration. Existing event-source-v2 baselines remain compatible. Separate `readEventSource` authority protects export/replacement and final/no-op checks; ordinary projections hide this data. Native edits preserve definitions and reject incompatible explicit-END anchor changes atomically. Source UID/ACKNOWLEDGED/SNOOZE are unverified data, never recipients, authority or native actions. This supersedes earlier event-alarm rejection/pending wording only for this source-preservation slice. Native personal definitions/editors, adoption, planning, delivery, feeds and client interoperability remain separate requirements.


## Native personal alarm definitions, 2026-10-24

[ADR 0111](adr/0111-native-personal-alarm-definitions.md) adds [private native event/task timing definitions and example editors](native-personal-alarms.md). The host resolves the current recipient; requests cannot select another. Independent alarm permissions, actual parent/current/proposed context, final recipient checks and revisions protect one bounded private table. Shared edits retain incompatible definitions as needing attention; parent deletion scrubs all recipients atomically. Private writes leave item/protocol versions, source baselines and public scope generation unchanged. All definitions remain unarmed; imported-alarm adoption, actions, planning and delivery remain required separate work. Concrete mechanics remain draft review material.


## Durable alarm planning increment, 2026-10-25

[ADR 0112](adr/0112-bounded-durable-alarm-planning.md) now adds [explicit arming, complete rolling plans and guarded durable handoff](durable-alarm-planning.md), with separate background policy, database leases/fences, source/lifecycle checks, stable retry IDs and terminal-history pruning that preserves action state. This supersedes earlier unarmed-only/planner-pending wording for native definitions only. Imported alarms remain unarmed. Native action APIs, reusable notification delivery and connected streaming remain separate requirements; the example delivery port explicitly remains unconnected. First-release alarm requirements are not complete.

## Scoped native personal actions, 2026-10-25

[ADR 0113](adr/0113-native-alarm-actions.md) now adds [private native acknowledgement/dismiss/reset/snooze and activity pages](native-alarm-actions.md). Additive action cutoff/cursor fields were explicitly approved. Snooze requires a due/accepted automatic origin and active current original; future-only reset cancels the selection and prevents overdue replay across replanning/pruning. Independent permissions, actual object/recipient context, revisions and final database-time checks protect commands. This supersedes earlier native-action-pending wording only for this scoped increment. Imported alarm state remains inert; reusable notification delivery/streaming, adoption and external-client evidence remain separate requirements.


## Reusable live notification increment, 2026-10-25

[ADR 0114](adr/0114-reusable-notification-delivery.md) approves the generic three-table storage/defaults and live-reminder profile. The [delivery guide](reusable-notification-delivery.md) describes durable idempotent acceptance, fenced retry/publication, fresh authorized source projection and the example Redis/Flutter streaming path. This supersedes earlier unconnected-delivery/scaffold-only wording for this scoped increment; the full local batch checks passed, with actual evidence recorded in the validation guide. Imported alarms remain unarmed; provider delivery, adoption and the remaining first-release requirements stay separate.


## Timing-only source alarm adoption, 2026-10-25

[ADR 0115](adr/0115-timing-only-source-alarm-adoption.md) implements [explicit master-timing copying](imported-alarm-adoption.md) into new unarmed personal definitions, using current authorized item text. It reuses existing storage without a migration and enforces source-read/adopt/create rights, actual parent revisions and trusted recipients. This supersedes earlier adoption-pending wording only for this bounded flow. Source text/UID/acknowledgement/snooze state stays inert; broader profiles, private exports and release gates remain separate. Full local batch validation passed; see the validation record for exact evidence.

## Optional event-feed increment, 2026-10-25

[ADR 0116](adr/0116-optional-event-subscription-contract.md) records the approved separate module, stable publication UIDs, exclusion of all alarms and four-table/default choices. The [feed guide](http-event-feeds.md) describes scoped management/publication/HTTP implementation and the required whole-host logging guard. This supersedes blanket feed-not-implemented wording only for that bounded profile. Native and authenticated source behavior remain independent; full local batch validation passed and external subscription-client, scheduling and other release gates remain open.


Accepted [ADR 0123](adr/0123-explicit-native-organizer-cancellation.md) adds a [scoped FR-20 lifecycle implementation](native-organizer-scheduling.md#explicit-cancellation-and-reopening): explicit whole-event cancellation for existing non-recurring native organizer meetings, retained local draft fields, distinct final native/outgoing policy context and the approved delivery tables. Explicit newer REQUEST publication can reopen. Focused tests passed; see validation for broader batch results. This does not complete FR-20 or authorize real mail.


Accepted [ADR 0124](adr/0124-recurring-organizer-masters.md) implements the next bounded FR-20 slice: recurring-master REQUEST and whole-series CANCEL, with stored native exceptions preserved but their REQUEST component publication remaining separate. Bound mode conversions remain blocked, local master pattern edits remain drafts, and no table/migration is added. See validation for focused and broader evidence; complete occurrence/instance scheduling, inbound reconciliation and email remain required.


[ADR 0125](adr/0125-scheduling-occurrence-field-projection.md) confirms how FR-20 occurrence REQUESTs carry required inherited fields without changing native inheritance. Its pure helper produces untrusted candidates; accepted ADR 0126 adds scoped durable integration. Canonical authenticated export remains separate; this does not complete all occurrence lifecycle/reset scheduling.

Accepted [ADR 0126](adr/0126-independent-occurrence-publication-versions.md) implements bounded complete REQUEST bundles, independent outgoing occurrence versions, private versioned checkpoints in existing columns, whole-series cancellation/reopening floors and complete-message host authorization. Native versions/inheritance stay separate. Published removal/retargeting and unsupported timing/cancellation reject without losing saved edits. Occurrence reset/CANCEL, inbound reconciliation and email remain required beyond this scoped FR-20 slice; see validation for actual evidence.

Accepted [ADR 0127](adr/0127-retained-occurrence-reset-projections.md) implements the bounded FR-20 follow-series reset slice: retained single/future identities, current effective-value projections, explicit optional-text clearing and v3 checkpoints in existing columns. Native inheritance/source versions remain live and ordinary export unchanged. Membership/kind changes and individual cancellation still reject; no remote exception deletion is claimed. Instance CANCEL, broader lifecycle/inbound/mail and external-client evidence keep FR-20 incomplete.

Accepted [ADR 0128](adr/0128-explicit-single-occurrence-cancellation.md) implements the bounded FR-20 historical single-CANCEL API with preserved drafts, exact native matching, separate authorization, terminal-prior-delivery gating and self-contained v4 cancellation/version state. Generated status distinguishes instance and series cancellation. New REQUEST/reopen remains blocked while individual cancellations persist. Individual restoration, range cancellation, concurrent partial coordination, inbound reconciliation and RFC 6047 mail remain required separately; this is not a release-complete lifecycle.

Accepted [ADR 0129](adr/0129-explicit-occurrence-restoration.md) implements the next bounded FR-20 restoration slice: last published occurrence values, preserved private drafts, native single-flag removal only, separate authority, terminal-prior-delivery gating and self-contained v5 latest/active versions. Complete REQUEST can follow only after all individual cancellations are restored and retained native memberships/profiles validate. Cancelled-master reopening, range cancellation, concurrent partial coordination, inbound/mail and release evidence remain separate. No new table/migration or development reset.

## Retained-cancellation reopening

Accepted ADR 0130 implements the selected preserve-cancellations reopening policy through an explicit published-value action and separate master-updating restoration. Current native drafts and source exclusions stay independent of publication masks. This scoped lifecycle increment does not complete scheduling reconciliation, mail or external-client release requirements. See [ADR 0130](adr/0130-preserved-cancellations-reopening.md).

## Authenticated attendee replies

Accepted ADR 0131 adds the scoped FR-20/23 non-recurring organizer-side REPLY implementation: trusted host ingress, protected separate participation and retained stale/conflict review, without native draft or outbound-state changes. Recurring masters now follow under ADR 0132. Instance/range replies, other inbound methods and mail remain required separate work. See [the reply guide](authenticated-attendee-replies.md) and [ADR 0131](adr/0131-first-authenticated-attendee-replies.md).

## Recurring master replies

Accepted [ADR 0132](adr/0132-recurring-master-attendee-replies.md) extends trusted organizer-side REPLY to recurring masters. The runtime resolves the actual master from validated self-contained publication evidence, including partial messages and v6 exclusion masks; it preserves private native drafts, complete host context and source distinctions. Responses describe the whole series, never inferred instance acceptance. Master-changing commits update source inactivity atomically; unchanged master versions retain ordering across occurrence publications. Existing tables/caps are reused with no migration. Generated views add `recurring`; trusted adapters receive the complete published message, selected master and carrier kind. Validation evidence is recorded separately. Instance/range replies, other inbound methods and mail remain required separate work.

## Single-instance replies

Accepted [ADR 0133](adr/0133-single-instance-attendee-replies.md) adds scoped trusted single-instance replies to any validated published original, with effective single/range/master versions and separate target response state. Existing reply tables gain source targetKey/originalStart/targetBasisKey and response targetKey, with a meeting/attendee/target uniqueness index. Legacy rows default to master; an explicit newer Save and notify upgrades legacy publication version profiles. New outgoing components cannot reuse earlier effective versions, range applicability changes advance affected versions, and native inheritance/source versions stay separate. Host contexts identify the exact original, selected component and effective occurrence; no source identity grants authority. Instance queries and private source review remain independently authorized. RANGE replies, broader inbound methods and mail remain separate. Validation evidence is recorded separately.

## Event descriptive fields

Accepted ADR 0134 adds the scoped native/ordinary VEVENT descriptive-field increment: exact decimal coordinates, optional priority and preserved resource groups, with separate editing/disclosure and effective scheduling versions. See [the implementation guide](native-event-descriptive-fields.md) and validation evidence. Resource labels grant no booking or authority; external rendering/mail evidence remains separate.

## Native item text/link metadata

Accepted ADR 0135 adds selected-field native event/task URL, classification, category and comment editors with independent disclosure, retained source groups/baselines and effective outgoing versions. CONTACT remains import-only; category search remains separate. See [the implementation guide](native-item-text-metadata.md) and scoped validation evidence.

## Event/task category search contract

Searchable free-form labels and exact text matching are selected requirements. Accepted [ADR 0136](adr/0136-authorized-item-category-search.md) implements: one-calendar master-category queries, authorized membership disclosure, bounded scanning, criteria-bound opaque cursors and Flutter Apply/Clear journeys. The scoped query and editor behavior have separate validation; broader search remains outside this increment.

Accepted ADR 0136 implements scoped per-calendar event/task master-category filtering with authorized category disclosure, immutable host query context, criteria-bound opaque continuations and Flutter Apply/Clear. See [the matching/privacy/limit guide](item-category-search.md) and batch validation. This supersedes earlier search-pending statements only for this bounded profile; broader queries and external interoperability remain separate.

## Incoming invitation review policy

The maintainer confirmed that a new authenticated non-recurring REQUEST remains in private review before explicit calendar addition. Receipt creates no event, booking or reply and records no acceptance. [ADR 0137](adr/0137-trusted-invitation-intake-and-review.md) implements trusted intake/review/dismissal first; calendar adoption and existing-meeting reconciliation remain separate required work. The concrete storage/API/retention batch was separately approved and has a scoped implementation; it does not complete invitation reconciliation.

Accepted ADR 0137 implements bounded trusted non-recurring REQUEST intake and private review/dismissal, with separate source access, retained source ordering/receipts and three private tables. Receipt creates no calendar event, booking or reply. See [the implementation and limits](invitation-intake-and-review.md); calendar adoption, updates, recurrence/CANCEL and mail remain separate.


## Explicit invitation calendar adoption

Accepted [ADR 0138](adr/0138-explicit-single-event-invitation-adoption.md) implements explicit Add to calendar with one private stable-link table, atomic imported-origin event/link/review writes, independent source/create/import/link authority and retained retry checks. The maintainer approved the complete model/API/retention batch on 2026-10-29. See [the scoped guide](invitation-calendar-adoption.md) and the separate batch validation record. Adding a local copy sends no participation reply and grants no organizer authority; existing-meeting reconciliation remains separate.


## Explicit linked invitation updates

Accepted [ADR 0139](adr/0139-explicit-linked-invitation-updates.md) implements explicit conflict-protected application of newer linked non-recurring REQUEST sources. One private checkpoint tracks current acceptance and the latest retry result, while the creation receipt stays unchanged. See [the scope, permissions and retry limits](linked-invitation-updates.md) and separate batch validation. Receipt remains review-only; local changes reject replacement and no participation reply is sent.


## Incoming whole-meeting cancellation review

Accepted [ADR 0140](adr/0140-trusted-cancellation-intake-and-review.md) adds scoped trusted non-recurring whole-meeting CANCEL intake/private review, current source-kind storage/DTOs, independent cancellation authority and known-correlation/accepted-version ordering. Receipt leaves native events, baselines/checkpoints, personal alarms and outbound intent unchanged. See [the supported profile and limits](invitation-cancellation-review.md) and separate batch validation; explicit application/reopening follows under accepted ADR 0141 below; attendee removal, recurring intake and mail remain separate.


## Linked cancellation application

Accepted [ADR 0141](adr/0141-explicit-linked-cancellation-application.md) adds explicit clean-baseline cancellation application and later explicit newer REQUEST reopening. The existing checkpoint/latest result now records accepted kind, with legacy REQUEST digests preserved and cancellation actions separated. See [the projection, permissions and retry limits](linked-invitation-cancellation.md) and separate batch validation. Receipt still changes nothing; local changes reject and no participation message is sent.


## Scoped decoded iMIP prerequisite

Accepted [ADR 0142](adr/0142-pure-decoded-imip-calendar-parts.md) implements a pure already-transfer-decoded iMIP calendar-part gate for existing event/free-busy scheduling payloads. It validates MIME method/component/charset, bounded mailto addresses, protection and resource limits without sender authority or side effects. See [the API/profile guide](imip-calendar-parts.md). Whole-email MIME/provider integration, native reconciliation, transport and external evidence remain separate required work; complete RFC 6047 conformance is not claimed.


## Scoped synthetic outbound MIME

Accepted [ADR 0143](adr/0143-synthetic-host-outbound-imip-composition.md) implements example-host-only enough_mail composition for existing authorized REQUEST/CANCEL synthetic deliveries. It preserves exact calendar bytes, uses bounded deterministic UTF-8/base64 MIME and adds a local fixture field. See [the guide](outbound-imip-composition.md). No network delivery, inbound parser, schema or complete RFC 6047 conformance follows; reusable modules remain MIME-provider independent.


## Scoped bounded raw MIME extraction

Accepted [ADR 0144](adr/0144-bounded-host-raw-imip-mime.md) implements host-only bounded raw MIME extraction over the existing library: single/flat alternative shapes, critical-header/parameter guards, selected transfer decoding, protection checks and fixed budgets. See [the profile/API guide](raw-imip-extraction.md). It returns untrusted calendar data only; verified provider ingress/native dispatch, broader MIME/transport and external evidence remain separate. No schema, endpoint, identity inference or real sending is added.


## Scoped MIME-to-native ingress bridge

Accepted [ADR 0145](adr/0145-host-mime-native-ingress.md) implements two example-host wrappers into existing invitation REQUEST/CANCEL and attendee REPLY handlers. Exact decoded bytes, native limits, explicit target/origin references, installed host authorization and native receipt identity are preserved. See [the API/profile guide](host-imip-ingress.md). Production provider/sender verification, broader native lifecycle and real transport remain separate. No table, generated endpoint or new dependency is added.


## Explicit private attendee response sending

Accepted [ADR 0146](adr/0146-explicit-private-attendee-responses.md) implements the bounded non-recurring response workflow: dedicated host-approved minimal REPLYs, three private state/delivery/attempt tables, exact retries, database-clock ordering, source pins/retention, fenced workers and synthetic MIME/Flutter controls. See [the scoped guide](private-attendee-responses.md) and validation record for actual checks. Response actions remain independent of calendar addition/application. Queue and transport acceptance do not prove organizer receipt. Provider authentication, real transport, recurring attendee sending and broader lifecycle remain separate required work.

## Bounded FR-04 occurrence-query increment

Accepted [ADR 0147](adr/0147-bounded-calendar-occurrence-queries.md) implements one-calendar overlapping event/occurrence pages with mandatory timing/state disclosure, optional text, cancellation-aware read projections, authorized exhaustion and bound opaque cursors. The [implementation guide](calendar-occurrence-queries.md) records the nullable private cursor field, limits and host/example integration; validation evidence is separate. This scoped FR-04 increment does not reduce the original release requirements or claim indexed scale, task/multi-calendar querying or availability.


Accepted [ADR 0148](adr/0148-recurring-master-invitation-workflow.md) adds the scoped FR-20/23 [recurring-master recipient path](recurring-master-invitations.md): private review, stable explicit addition/update, clean-baseline whole-series cancellation/reopening and independent minimal master responses. The approved mode field preserves retained source identity across pruning. This does not complete instance/range reconciliation, other methods, provider transport or release evidence; actual checks are recorded separately.

[Repository CI orchestration](continuous-integration.md) now runs the existing real module/migration/client/Flutter and multi-instance/process-loss suites for runtime changes, supporting NFR-14/NFR-15. Actual hosted conclusions belong to the tested commit and are recorded in GitHub checks and the implementation PR. This wiring does not complete remaining feature or interoperability requirements.


Accepted [ADR 0149](adr/0149-trusted-single-instance-invitation-review.md) adds scoped FR-20/23 [single-instance review](single-instance-invitation-review.md): known recurring evidence, exact original membership, private targets and server-side master-action guards. Receipt/dismissal changes no calendar or participation state. Instance application/responses, RANGE and other methods remain required separate work; complete batch validation is recorded independently.


The maintainer confirmed a clean entire linked series for future explicit instance application: any local series/occurrence change blocks it. Accepted [ADR 0150](adr/0150-pure-instance-invitation-projection.md) validates the pure REQUEST/CANCEL projection first, without database mutation, authorization or freshness claims. Durable application, instance replies and RANGE remain required subsequent work.

ADR 0150 pure projection implementation and its bounded source/canonical distinctions are documented in [the guide](instance-invitation-projection.md). FR-20/23 durable instance application and replies remain incomplete; this helper neither authorizes nor writes.

Accepted [ADR 0151](adr/0151-explicit-single-instance-invitation-application.md) profiles the next FR-20/23 durable instance-application increment. Clean entire-series protection is confirmed; one-table acceptance/retention, version/retry/API rules and the temporary master-composition guard are approved and implemented in the scoped batch. ADR 0152 adds master composition; instance reply and RANGE requirements remain incomplete.

The scoped [ADR 0151 implementation](instance-invitation-application.md) now supports explicit clean-series occurrence update/cancellation application and later explicit reopening. ADR 0152 adds master composition; instance responses and RANGE remain incomplete FR-20/23 work. Its accepted table/quotas/retention are implemented; actual broad validation is recorded independently.

Accepted [ADR 0152](adr/0152-master-invitation-application-with-accepted-occurrences.md) implements explicit master REQUEST/CANCEL/reopening with preserved accepted occurrence layers, orphan rejection, independent versions, revision-fenced version-two JSON and historical retries. See [the composition guide](master-invitation-occurrence-composition.md). Whole-series CANCEL must exceed all accepted component sequences as a conservative application rule. No SQL or retention expansion is added; instance responses, RANGE, wider reconciliation and real transport remain incomplete FR-20/23 work.

Accepted [ADR 0153](adr/0153-explicit-single-instance-attendee-responses.md) implements selected known-instance participation replies with exact originals/source versions, fresh known-series checks, separate send/dispatch authority and existing durable response tables/limits. See [the scoped guide](single-instance-attendee-responses.md). Calendar actions remain independent; RANGE, arbitrary-original selection and real mail remain separate. Actual validation and external-client evidence are distinct.

Accepted [ADR 0154](adr/0154-trusted-range-invitation-review.md) implements scoped trusted THISANDFUTURE REQUEST/CANCEL intake and private review only, using existing invitation tables/limits with range-separated target keys, explicit source binding and independent receive authority. See [the range-review guide](range-invitation-review.md). Validation evidence is recorded separately. Calendar application, range responses, overlapping-range reconciliation and real transport remain separate required work; existing master/single behavior is not reinterpreted by range receipt.

Accepted [ADR 0155](adr/0155-pure-range-invitation-projection.md) implements a pure THISANDFUTURE REQUEST projection against accepted series values, preserving other components and independent versions with the existing timing/anchor-content profile. See [the scoped guide](range-invitation-projection.md). Actual validation is recorded separately. It adds no native write/API/schema; actual clean-baseline, range overlap/version coordination, future cancellation/restoration and participation require separate review. ADR 0154 range intake remains review-only.

Accepted [ADR 0156](adr/0156-explicit-range-invitation-application.md) implements explicit clean-series range REQUEST preview/application and preserved range components through master composition, using existing checkpoint storage with v3 JSON, independent range authority and protected view/API refinements. See [the scoped guide](range-invitation-application.md). Actual validation is recorded separately. Range CANCEL and participation actions still reject; future cancellation/restoration, range responses, same-anchor conversion and wider reconciliation remain separate.


## Pure future-cancellation prerequisite

Accepted [ADR 0157](adr/0157-pure-future-event-cancellation.md) implements optional original-identity cutoffs on core DateEventRangeSet and TimedEventSeries, suppressing all originals at/after the cutoff including moved/edited timing exceptions while retaining their data. See [the core guide](event-future-cancellation-core.md) for membership, same-anchor coexistence, budget/equality and horizon behavior. Actual validation is recorded separately. This adds no native cancellation action, stored source state, restoration, free/busy/alarm/feed integration or scheduling reconciliation; existing range CANCEL guards remain.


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


## Pure restore-only source projection

[Accepted ADR 0163](adr/0163-pure-restore-only-range-source-projection.md) implements pure same-cutoff timing/content matching, a conservative independent source-version floor and an immutable candidate clearing only the cutoff. Retained exceptions and canonical versions stay unchanged. See [the exact profile](range-restoration-projection.md) and actual validation. No durable restoration, checkpoint/API change or relaxation of service guards follows.

## First durable source restoration

[Accepted ADR 0164](adr/0164-first-durable-source-range-restoration.md) implements explicit clean-series same-cutoff acceptance with independent read/apply/source/lifecycle authority. Existing-table v7 retains one validated predecessor and independent restoration evidence, stable latest-only retries and protected history flags; generated clients/Flutter expose explicit actions. No SQL or cap expansion. New source applications remain guarded after restoration until composition is reviewed. See [the scoped profile](source-range-restoration.md) and actual validation.

## Master composition after restoration

[Accepted ADR 0165](adr/0165-master-updates-after-source-range-restoration.md) implements active master REQUEST composition after restoration, preserving individual cancellations and rejecting orphaned/profile-changed restoration originals. Existing JSON v8 separates one frozen historical acceptance/baseline/master descriptor from verified current composition, with independent authority and stable restoration/master retries under unchanged caps. Frozen superseded content stays private until event deletion. No SQL, endpoint or view-field expansion. ADR 0166 separately extends whole lifecycle; new range transitions remain guarded. See [the scoped profile](restoration-master-composition.md) and actual validation.

## Master lifecycle after restoration

[Accepted ADR 0166](adr/0166-master-lifecycle-after-source-range-restoration.md) follows PR #161. It implements explicit whole-series CANCEL/reopening while preserving the clear cutoff and individual cancellations, a conservative CANCEL floor including historical restoration and all canonical components, and current-kind/status v9 binding using the existing frozen evidence. No SQL, endpoint/view-field or cap expansion. These lifecycle/version mechanics were explicitly approved; new range transitions remain separate. See [the scoped implementation](restoration-master-lifecycle.md).

## Single-instance applications after restoration

[Accepted ADR 0167](adr/0167-single-instance-applications-after-source-range-restoration.md) follows PR #163. The maintainer confirmed latest-only occurrence receipt supersession, with restoration evidence retained privately. The implementation adds active-master single REQUEST/CANCEL and subsequent master lifecycle using existing-table v10 current-target bindings and the unchanged frozen restoration proof, existing effective-component freshness, independent authority and unchanged caps. No SQL/API expansion. The mechanics were explicitly approved; new range applications remain guarded. See [the scoped implementation](restoration-single-applications.md). New range transitions and real mail remain separate.

## Range updates after restoration

[Accepted ADR 0168](adr/0168-range-request-applications-after-source-restoration.md) follows PR #165. The maintainer confirmed strict SEQUENCE advancement over both the effective anchor component and historical restoration. The implementation adds active-master range REQUEST application, v11 current target/receipt bindings beside unchanged frozen proof, continued single/master lifecycle and independent authority under existing caps. No SQL/API expansion. The mechanics were explicitly approved. See [the implemented profile](restoration-range-applications.md). New range cancellation/restoration cycles, replies and real mail stay separate.

## Pure post-restoration range cancellation prerequisite

[Accepted ADR 0169](adr/0169-pure-range-cancellation-after-source-restoration.md) implements a separate pure re-cancellation helper and explicit historical-restoration sequence floor alongside the affected-component floor. It preserves timing/content/flags/versions with one shared bounded projection path and tests repeated pure cancellation/restore-only cycles. See [the scoped profile](range-recancellation-projection.md). No database, checkpoint, generated endpoint, retention or durable guard change follows; repeated authenticated cycles remain separate.

## Grouped durable range cycles

[Accepted ADR 0170](adr/0170-bounded-repeated-source-range-cycles.md) implements [bounded repeated source range cycles](bounded-source-range-cycles.md): explicit cancellation/restore-only controls, continued composition/lifecycle, flat v12 retained evidence, unchanged byte/slot/shared-work caps and protected active-cutoff views. Historical proof stays private until deletion; capacity exhaustion rejects without compaction. Actual validation is recorded separately. No SQL migration or real mail is added.


## Pure outgoing range-cancellation projection

[Accepted ADR 0171](adr/0171-published-range-cancellation-bundles.md) implements [pure published range-cancellation bundles](published-range-cancellation-bundles.md): a primary suffix target plus explicit later-component cancellations, exact originals, conservative whole-basis version bounds and shared bounded validation. It proves no accepted publication history or authority and adds no native mutation, SQL/generated endpoint, restoration or delivery. Existing outgoing runtime guards remain; actual validation is recorded separately.

## Durable outgoing range controls

[Accepted ADR 0172](adr/0172-durable-published-range-controls.md) groups explicit published suffix cancellation/restoration, repeated cycles, preserved individual cancellations and private drafts, independent authority, bounded outgoing v7 current-state checkpoints in existing columns, and generated-client/Flutter/synthetic-delivery validation. The maintainer confirmed faithfully restorable anchors initially; the maintainer explicitly approved the grouped model/API/checkpoint mechanics on 2026-11-04. The scoped runtime, generated clients and Flutter controls are implemented; there is no SQL change or real mail. Active-cutoff lifecycle restrictions and conservative native revision ownership are approved for this increment; local grouped runtime validation passed; exact-head hosted readiness is recorded separately.

The scoped implementation is described in [published range controls](published-range-controls.md); local grouped validation passed, with full exact-head hosted checks remaining a separate readiness gate.

## Initial bundled REQUEST adoption

[Accepted ADR 0173](adr/0173-initial-bundled-invitation-adoption.md) adds initial complete REQUEST-bundle review and atomic one-event calendar adoption, with an immutable private link-profile flag, read-only receipt/host evidence and independent bundle permissions. Every supported component and source version is retained; exact retries preserve local edits and cannot recreate deleted events. ADR 0174 supersedes the initial known-series REQUEST/vector guards for complete supported updates; conversions, bundle replies/cancellations and partial reconciliation remain guarded. Existing limits and synthetic transport remain; see [the scoped implementation and actual validation](initial-bundled-invitations.md). This is not full scheduling completion.

## Complete bundled REQUEST updates

[Accepted ADR 0174](adr/0174-complete-bundled-invitation-updates.md) implements [complete linked REQUEST-bundle updates](bundled-invitation-updates.md): component-aware intake/review, explicit clean-series Apply, independent authority, protected version views and existing acceptance-checkpoint reuse. Complete sets and non-regressing component tuples are required; child-only changes do not invent master advancement. Latest exact retries preserve drafts and creation identity; missing pending evidence fails unavailable. No SQL/cap expansion or real transport is added. Partial merges/removal, roster changes, component-wise cancellation/replies and VALARM remain separate; whole-series lifecycle follows under ADR 0175. Actual batch validation is recorded separately.

## Bundled whole-series lifecycle

[Accepted ADR 0175](adr/0175-bundled-invitation-whole-lifecycle.md), including the explicitly approved lossless-baseline refinement, implements [whole-series bundled cancellation/reopening](bundled-invitation-lifecycle.md): trusted private review, explicit clean-series actions and repeated cycles, independent component-wide floors/authority and latest-only retries. The last complete REQUEST baseline remains exact; the existing cancellation checkpoint separately binds actual cancellation versions. Protected views distinguish these sources. No SQL or limit expansion is added. Scoped validation is recorded separately; instance/range cancellation, partial reconciliation, bundle participation and faithful cancelled-child publication remain required separate work. Existing export/feed guards reject unrepresentable data instead of manufacturing child cancellations. No real transport or external-client compatibility is claimed.

## Bundle master attendee responses

[Accepted ADR 0176](adr/0176-bundled-master-attendee-responses.md) groups explicit master-only Accept/Tentative/Decline, protected state/activity, existing durable response tables, independent authority and synthetic MIME/Flutter/recovery checks for complete REQUEST bundles. The approved contract uses dedicated APIs and digest-family binding with no new stored/model field, SQL or cap expansion. A master REPLY does not acknowledge independently versioned exceptions; source changes still withdraw unsent work. Calendar actions remain independent. Legacy response APIs retain bundle guards; occurrence/range replies and real transport remain separate required work.


See [the scoped master-response guide](bundled-master-attendee-responses.md) and actual grouped validation; this does not establish complete scheduling interoperability.


## Bundle occurrence attendee responses

[Accepted ADR 0177](adr/0177-bundled-occurrence-attendee-responses.md) implements the approved any-validated-original/effective-component-version policy in one grouped durable API/Flutter/recovery batch. The mechanics add a private target key and typed response original to each of the two existing response state/delivery tables, replace the state uniqueness index, and retain old target/hash identity and aggregate caps. The complete grouped mechanics have explicit maintainer agreement; actual implementation validation is recorded separately. Master and occurrence responses remain independent; RANGE/real mail stay separate.

See [the scoped occurrence-response guide](bundled-occurrence-attendee-responses.md) for the selected-original API, current versus recorded versions, independent authority/state, generated migration and unchanged shared quotas.


## Ordinary recurring invitation response selection prerequisite

The maintainer confirmed selecting the effective separately received instance/range notice and its version when responding to an original from an ordinary recurring invitation. [Accepted ADR 0178](adr/0178-pure-recurring-response-source-selection.md) profiles a bounded pure selector with complete packet/membership validation, single/range/master precedence and explicit cancellation blocking. ADR 0178 itself changed no stored response state, generated API, worker eligibility or Flutter flow. Accepted ADR 0179 now provides the opt-in durable multi-source integration described below; RANGE participation remains separate required work. Actual checks are recorded separately.

See [pure selection behavior and limits](recurring-response-source-selection.md). This does not enable a new response endpoint.


## Durable ordinary recurring occurrence responses

Accepted [ADR 0179](adr/0179-durable-shared-recurring-occurrence-responses.md) implements the scoped durable ordinary-recurring occurrence response profile: fresh-history enrollment, bounded source-only cancellation/restoration proof, one shared state per original across master/instance paths, independent host authority and synthetic delivery. See [the implementation guide](durable-recurring-occurrence-responses.md). Validation is recorded separately; real mail, RANGE participation, legacy-history adoption and broader reconciliation remain required separate work.


## Authenticated free/busy exchanges

Accepted [ADR 0180](adr/0180-authenticated-bounded-freebusy-exchanges.md) adds the scoped authenticated VFREEBUSY PUBLISH/REQUEST/REPLY runtime: private intake/review, explicit per-calendar publish/request/share/refuse, immutable intent, actor-free source authorization and fenced synthetic MIME delivery. Seven private tables and one nullable cursor state preserve bounded proof, receipts and ordered retention. Deleting a calendar or contributing event/rule atomically withdraws pending reports and scrubs queued and retained report payloads; accepted external delivery cannot be recalled. Incoming reports remain informational and never establish native free coverage. See [the implementation guide](authenticated-freebusy-exchanges.md) and the separate validation record. ADR 0208 adds [single-subject publication](authenticated-freebusy-exchanges.md#single-subject-publication) with synthetic delivery. Registered group reports and real mail remain open.


## Subject/common-free snapshot downloads

Accepted [ADR 0181](adr/0181-subject-common-freebusy-export.md) implements stateless authenticated subject/common-free VFREEBUSY download: ordered per-target components or one complete aggregate, independent subject export authority, exact final source/resolution checks, shared budgets and anonymous snapshot identities. Unknown or denied contributors reject the whole file. One immutable request DTO and a generated endpoint extend the Flutter example without SQL, durable mail, workers or feed changes. See [the implemented profile](subject-freebusy-export.md) and the separate validation record. Subject/common-free mail and remaining release requirements stay separate.


## Native event information publication

Accepted [ADR 0182](adr/0182-native-event-information-publication.md) authorizes grouped native VEVENT PUBLISH/update and whole cancellation/reopening. The [scoped implementation](native-event-information-publication.md) keeps fixed routing recipients separate from attendees, preserves private drafts and exact retries, and reuses the four outbox tables with one purpose column. Independent permissions, strict cross-purpose guards, generated migration, synthetic MIME and client/worker/Flutter validation form one batch. Actual validation is recorded separately; ADRs 0183–0184 separately extend incoming master adoption and supported outgoing occurrences; complete incoming bundles follow the separately approved ADR 0185 group; partial reconciliation and real mail remain required work.


## Approved incoming event publication workflow

[Accepted ADR 0183](adr/0183-incoming-event-publication-workflow.md) groups one-master PUBLISH/private review, explicit Add/update, whole cancellation/reopening and synthetic MIME/Flutter/two-host validation. The maintainer confirmed review first, explicit Add/Apply and clean-baseline conflict protection; receipt sends no reply or automatic calendar mutation. The maintainer approved the four private tables, nullable cursor state, complete workflow/limits and the separate cancellation source-basis refinement on 2026-11-13. The [scoped runtime](incoming-event-publications.md) and grouped local validation are complete; [actual results](validation-incoming-event-publications.md) remain distinct from full exact-head hosted readiness. Existing invitation and outgoing-publication purpose guards remain.


## Information-publication occurrence group

[Accepted ADR 0184](adr/0184-event-information-occurrence-publication.md) groups supported outgoing PUBLISH occurrence components, independent versions, retained reset projections and whole cancellation/reopening using existing outbox storage and unchanged limits. It preserves native inheritance and complete-message authority. The scoped implementation uses flat version-2 JSON in existing columns, preserves version-1 reads and native inheritance, and requires complete-message authorization. Incoming component publications, new content-only exceptions without representable timing, individual/range information cancellation and real mail remain guarded. See the outgoing profile and separate validation evidence.


[Accepted ADR 0185](adr/0185-incoming-information-publication-bundles.md) approves incoming complete PUBLISH review/Add, component-aware updates and whole lifecycle, including two permanent profile columns, protected vector APIs and independent authority. The maintainer confirmed complete component sets and regression rejection. The [grouped implementation](incoming-information-publication-bundles.md) has [local and exact-head hosted validation](validation-incoming-information-publication-bundles.md). Scalar and bundle routes stay distinct; partial messages and real transport remain guarded.

[Accepted ADR 0186](adr/0186-exceptional-range-restoration-projection.md) covers the [bounded pure projection](exceptional-range-restoration-projection.md) for a moved or excluded range anchor. It requires complete message and finite-occurrence checks and fails closed when equivalence cannot be proved. The pure result does not authorize or enable durable publication; the existing guard remains. Validation is [recorded separately](validation-exceptional-range-restoration.md).

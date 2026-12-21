# Module interfaces and interoperability profiles

[First native non-recurring event CRUD](native-single-events.md) now implements scoped event storage/commands/projections under [ADR 0053](adr/0053-first-native-single-events.md). Native recurrence, occurrence timing, free/busy and scoped working-hours composition are implemented in the increments linked below; wire/client interoperability remains pending.

[Native protocol UID and modification time](calendar-protocol-identity.md) add read-only identity/time disclosure under [ADR 0052](adr/0052-calendar-protocol-identity-and-revision-time.md), without parsing/export or feed validators.

Native metadata includes [links, categories, images and refresh hints](calendar-links-and-categories.md) under [ADR 0051](adr/0051-calendar-links-categories-images-refresh.md), including authorized exact category filtering; wire/feed interoperability remains pending.


The basic CRUD slice now also has [native presentation and scoped protocol text metadata](calendar-metadata.md) under [ADR 0050](adr/0050-calendar-presentation-and-protocol-text.md). This adds no wire/feed-client interoperability.


**Current implementation:** the first native calendar CRUD/association slice is described in [the implementation guide](calendar-crud-implementation.md) and [ADR 0049](adr/0049-first-calendar-crud-implementation.md). Broader model/interface proposals below remain future design unless explicitly covered there; this adds no iCalendar/feed-client compatibility.


Status: **basic native calendar CRUD/presentation and decoded protocol text have scoped local evidence; wire interoperability remains unimplemented/unverified**. Initial host authentication and module diagnostic wiring have separate [scaffold evidence](scaffold-validation.md). The main product is a Serverpod module with generated Dart APIs used by host Flutter GUIs. External calendar feeds need only a documented subset. Their client limitations do not restrict canonical calendar/task/scheduling/availability capabilities.

The baseline features formerly marked Proposed in the RFC matrices are now Yes — planned by maintainer instruction; see [RFC scope](rfc/README.md). This includes scoped UID/acknowledgement/snooze and DISPLAY alarm behavior, event/free-busy method baselines, calendar UID/update/color and the documented HTTP validation/caching policy. Detailed combinations and evidence remain pending; deferred rows retain their scope; the subsequent walkthrough resolved all listed Undecided rows.

The subscription HTTP profile in [ADR 0016](adr/0016-subscription-http-profile.md) initially uses ETag validators only, defers HTTP date validators and byte ranges, and serves fixed ICS media output. Test varied Accept/date/range inputs without changing ordinary GET/HEAD/304 or revocation behavior; calendar LAST-MODIFIED fields remain supported separately. Feed-adapter If-Match uses strong comparison/412 with RFC precedence after authorization; Content-Language is optional host-declared audience metadata, and subscription redirects are deferred. Explicit privacy-safe errors retain opaque credential 404 and If-Match 412; all errors/denials use no-store and prohibit negative caching. Successful responses use Cache-Control: private, no-cache, max-age=0, must-revalidate, omitting proxy-revalidate/Expires. Verify this through host infrastructure; failures never masquerade as empty success or 304.

Native calendar week labels and first-day presentation use ISO 8601/Monday under [ADR 0032](adr/0032-iso-week-convention.md). Explicit RFC WKST recurrence semantics are separate; the maintainer confirmed honoring every explicit value, including its rule-specific week numbers. See [the behavior and examples](week-conventions.md). This does not claim an implemented calendar GUI.

Current native date/precision profile: **[1970-01-01, 2100-01-01)** and **whole seconds**, with explicit exclusive endpoints and necessary UTC spillover only. [ADR 0041](adr/0041-whole-second-1970-2100-profile.md) supersedes the historical microsecond, broad-date and 2037 evidence below. Generated timezone data calculates the supported future horizon; see [limits and updates](timezone-data.md). This is native calculation evidence, not ICS or external-client verification.

Host authorization boundary is selected under [ADR 0043](adr/0043-host-authorization-context.md): host-defined policy receives trusted collection/object context; modules enforce it. The basic calendar slice implements scoped policy/disclosure/query/mutation integration under ADRs 0049/0050; other domain families remain pending. Diagnostic smoke tests alone do not establish the domain contract. See [the authorization guide](host-authorization.md).

Native query response choices are selected in [ADR 0044](adr/0044-authorized-query-projections-and-pagination.md): separate detail/free-busy, predefined field groups and no-total initial pages. Basic calendar policy/projection/cursor behavior is implemented under ADR 0049; event/task/free-busy queries remain pending; this does not change wire/feed-client support.

[ADR 0045](adr/0045-authorization-consistency-guarantees.md) selects support for declared coordinated/external authorization guarantees without automatic downgrade. No concrete domain transaction/revocation protocol, remote provider integration or consistency evidence exists yet. Initial authenticated/JWT tests do not establish those guarantees.

Native calendar creation/deletion rules are selected under [ADR 0046](adr/0046-first-native-calendar-crud-contract.md), with [CRUD](calendar-crud-contract.md) and [adapter interface](authorization-adapter-contract.md) proposals. A required native name is not an iCalendar NAME grammar constraint. Calendar CRUD, dependency coordination and related generated APIs remain unimplemented.

[ADR 0047](adr/0047-calendar-names-identifiers-and-deletion-storage.md) keeps native labels/UUIDs/minimal deletion markers separate from protocol NAME/UID and feed metadata. Basic native CRUD now applies these rules under ADR 0049; this does not add wire/client support.

[ADR 0048](adr/0048-calendar-name-validation-and-row-layout.md) selects native label rules and separate identity/data rows; no native name length/trim restriction is imposed on protocol NAME by this choice. The first native calendar schema and focused Unicode/lifecycle tests now exist under ADR 0049; protocol metadata remains a following batch.

## Interface coverage

| Surface | Required capability | Evidence |
| --- | --- | --- |
| Native Serverpod/generated Dart client | Calendar/event/task management, scheduling, rule management and availability search across lists of people/resources | Server/domain/database tests and host Flutter journeys |
| General iCalendar interchange | Approved VEVENT, VTODO, VTIMEZONE, VAVAILABILITY and free/busy profiles | Independent fixtures, semantic round trips and explicit unsupported-input diagnostics |
| Read-only subscription feeds | Declared event/calendar-description subset suitable for Apple Calendar on iOS, Google Calendar and Outlook | Feed-subset client matrix; no full task/scheduling/search GUI requirement |
| iTIP/restricted iMIP | Approved event/free-busy scheduling and trusted email; component hints supported, S/MIME deferred under ADR 0015 | Protocol/state/MIME tests, host authority evidence and explicit limited client profile; no complete RFC 6047 conformance |

VTODO scheduling over iTIP and inbound/outbound iMIP mail is deferred under [ADR 0011](adr/0011-defer-vtodo-scheduling.md). Native task assignment, standalone VTODO import/export and task alarms/notifications remain required. Test unsupported scheduling rejection without mutation, partial processing or automatic replies separately from ordinary task import/export.

Initial standards include RFC 5545, RFC 7953, RFC 5546, RFC 6047, the descriptive RFC 7986 profile, RFC 9110 and RFC 9111. RFC 9074 now has scoped first-release alarm/runtime work; RFCs 9073/9253 have selected scoped metadata profiles under ADR 0014; detailed constraints remain pending, while proximity and arbitrary audio/email actions are deferred. See [standards](standards.md), [ADR 0014](adr/0014-rfc-extension-decisions.md) and [ADR 0008](adr/0008-module-clients-tasks-and-search.md).

The [RFC property matrices](rfc/README.md) itemize named properties and relevant protocol features without claiming current implementation. Use their plan/status legend alongside the interface profiles here; unresolved values and contexts still need decisions.

The core also has a native unit-preserving `CalendarDuration` value with whole-second precision under [ADR 0041](adr/0041-whole-second-1970-2100-profile.md), superseding the original precision in [ADR 0027](adr/0027-calendar-duration-values.md). Constructor tests establish structural validation; date-only and selected calendar-first zoned application now have scoped core evidence under [ADR 0028](adr/0028-duration-application.md). Scoped native DATE-only event restrictions now have separate evidence under [ADR 0035](adr/0035-date-only-event-spans.md), including preserved input form, default/exclusive-end behavior and explicit maximum-date rejection. Scoped uniform-length DATE-only series overlap queries have separate evidence under [ADR 0036](adr/0036-date-event-series-overlap.md), including lookback, preserved forms and budget/overflow failures. Native single-occurrence DATE exceptions now have separate evidence under [ADR 0037](adr/0037-date-only-single-occurrence-exceptions.md): retained original identity, cancellation/replacement, moved/lengthened overlap and bounded invalid-target rejection. Native DATE-only THISANDFUTURE timing has separate evidence under [ADR 0038](adr/0038-date-only-this-and-future-timing.md), preserving single overrides and original order with shared bounded queries. Native UTC duration/span foundations and exact window lengths have separate evidence under [ADR 0039](adr/0039-exact-utc-duration-and-event-spans.md), including exact elapsed units, point queries and explicit long-Duration rejection; current acceptance is bounded by ADR 0041. [ADR 0040](adr/0040-bounded-temporal-core-completion.md) adds native UTC/zoned recurrence, spans/sets/PERIOD additions, single/range timing edits, task milestones and finite zone-offset matching. Alarm/lifecycle constraints, range cancellation and iCalendar rejection/round trips still need separate evidence.

The core DATE-only recurrence parameter validator has scoped structural tests under [ADR 0029](adr/0029-date-recurrence-rule-values.md). These do not prove occurrence generation, WKST/week-number evaluation, timed recurrence, import/export or external-client behavior; sorted, duplicate-free native filter representation is confirmed. Initial bounded DATE-only generation now has separate evidence under [ADR 0030](adr/0030-bounded-date-recurrence-generation.md), with explicit limit failures. [ADR 0031](adr/0031-date-recurrence-week-numbers.md) now adds native yearly BYWEEKNO and week-year evidence; [ADR 0033](adr/0033-date-recurrence-sets.md) adds scoped native DATE-only inclusion/exclusion tests, including earlier additions and separate limit failures. Selected bounded native timed recurrence now has separate evidence under [ADR 0040](adr/0040-bounded-temporal-core-completion.md); protocol/client evidence remains pending. Native ISO week fields have separate date-only evidence under [ADR 0034](adr/0034-native-iso-week-fields.md), independent of rule-specific WKST; this adds no wire or external-client claim.

## Automated example and deployment evidence

The real example host/Flutter app is the automated test application under [ADR 0018](adr/0018-automated-example-and-multiple-instances.md), NFR-14 and NFR-15. CI must run actual migrations/module code, generated-client APIs, feed HTTP routes and Flutter integration journeys with isolated synthetic host data and deterministic mail/notification adapters.

| Test surface | Required evidence |
| --- | --- |
| Example host and Flutter app | Automated calendar/task, recurrence, scheduling, search and reminder-action journeys through real generated APIs |
| Concurrent instances | At least two independent active Serverpod processes sharing a database; route requests to either and test cross-instance committed state and stale writes |
| Feeds and authority | Stable cross-instance bytes/ETags, updates and warm-cache conditional denial after committed token/publication revocation |
| Background processing | Competing planners/consumers, duplicate ingress, durable occurrence/intent uniqueness, stale-owner rejection and crash/lease recovery |
| Instance loss/restart | Remaining instance continues safely and recovers durable work within specified bounds; tests assert state rather than relying on unbounded sleeps |

Keep core unit tests, real-host/database integration, Flutter UI integration, protocol fixtures and external client/provider evidence distinct. CI provider doubles do not prove OS background delivery, actual client polling or end-to-end exactly-once behavior. The connected notification example and measured feed subset remain release evidence under [ADR 0020](adr/0020-notification-delivery-scope.md); platform push delivery is an optional external integration.

## Native and interchange profile

Approve exact property/parameter/recurrence matrices before claiming conformance. Internal/native support is distinct from what a subscription feed publishes.

| Feature | Module/interchange target | Required evidence |
| --- | --- | --- |
| Calendar system | Gregorian only; CALSCALE:GREGORIAN or omitted default, with no alternative calendar arithmetic/conversion | Accept explicit/default Gregorian; atomic rejection of other systems/non-Gregorian recurrence and host-extension bypass attempts; leap-year/date fixtures under ADR 0013 |
| ORDER/SCHEMA/DERIVED | Native/interchange presentation order and schema/media metadata; preserved/exported derived markers with server-enforced client read-only behavior | Valid contexts/defaults/ties, no fetching or content interpretation, edit/round-trip retention, host source updates and rejected marker-clearing bypasses |
| CALENDAR-ADDRESS/STYLED-DESCRIPTION/STRUCTURED-DATA | Host-validated participant addresses; URI-only rich descriptions with plain text retained and associated-data links in approved contexts | Address spoofing/mapping checks, no inline payloads/fetch/render/directory import, atomic rejection, semantic round trips/edit retention and host disclosure |
| Structured participants/locations/resources | Native/interchange event/task PARTICIPANT/VLOCATION/VRESOURCE and standardized LOCATION-TYPE, standard PARTICIPANT-TYPE and four standard RESOURCE-TYPE categories under ADR 0014; bounded RFC-defined nesting and legal shared-core field reuse selected | Nested round trips/edit retention, per-component validity and limits, host mapping validation, participant location permission and no directory/invitation/access/booking side effects; external feed rendering needs separate evidence |
| CONFERENCE/EMAIL/FEATURE/LABEL | Native/interchange event/task conference links and tags/labels; host-validated organizer/attendee contact email | Round trips/native edits, moderator credential isolation, spoofed email/routing rejection, no provider operation and continued VTODO scheduling deferral |
| Calendar SOURCE/IMAGE/DISPLAY | Private import-preserved SOURCE for authenticated interchange; native/interchange calendar image links and standard display hints under ADR 0014 | SOURCE retention and feed omission; URI-only image/hint round trips, no binary/fetch/resize/storage, host file-access/disclosure and unrelated-edit retention |
| Calendars and descriptions | RFC 7986 names/descriptions/identity/update/color, editable URL, host-validated calendar labels and configurable REFRESH-INTERVAL hint | Authorized edits/round trips, no-fetch/credential isolation, label validation, positive duration/wire syntax and stable metadata/ETags; polling remains client-controlled |
| VEVENT and persistent identity/metadata | Durable events/series, distinct source/scheduling/publication identity | Revisions, updates/deletes, no duplicates or identity loss |
| ATTACH/CATEGORIES/CLASS | URI-only host file references, searchable free-form labels with host validation, classification with host disclosure/masking | No binary/file copying; host validation; no PUBLIC permission escalation; surface masking and private free/busy isolation under ADR 0010 |
| COMMENT/GEO/RESOURCES | Editable event/task plain-text notes, event coordinates and descriptive event resource labels in native APIs/interchange | Coordinate/text validation and round trips; no chat/geocoding service or resource auto-linking/booking; publication remains a separate choice |
| TZNAME/TZURL/CONTACT | Zone display labels and no-fetch zone-source URI metadata; CONTACT preserved only from imports | Valid zone rules remain authoritative; no native CONTACT mutation; retain imported text through unrelated edits and apply host disclosure |
| CONCEPT/LINK/REFID | Native/interchange event/task formal category references, typed links and scoped grouping keys/search under ADR 0014; LINK UID/URI targets planned and XML-REFERENCE deferred; host-approved LINKREL, editable label/target-language/media metadata and authorized cross-calendar links planned; detailed target/deletion policy pending | Authorized search/grouping, private key/target isolation, host validation, no fetch/hierarchy/access/workflow side effects and edit/round-trip retention |
| Temporal relationships/GAP/DEPENDS-ON | Native/interchange declared dependencies and bounded signed lead/lag metadata under ADR 0014 | Direction/sign/context fixtures, authorized bounded inspection and round trips; no automatic date/lifecycle/status/booking/alarm/workflow changes or holiday calculations |
| RELATED-TO/URL/REPEAT | Basic native/interchange event/task relationships and information links; bounded automatic alarm repeats | Base hierarchy plus selected RFC 9253 target/group/ordering forms under ADR 0014; no permission inheritance/dependency execution or URL fetch; alarm DURATION pairing, configurable limits and stale/retry handling under ADR 0010 |
| Participant metadata and delegation | CN display names, standard CUTYPE values and host-authorized meeting delegation in native APIs/interchange | Round trips, spoofed labels, host mapping checks, unauthorized delegation rejection and unchanged access/bookings |
| DIR/FMTTYPE/LANGUAGE | Directory URI preservation/export, validated attachment media types and native/interchange text/name language tags | No fetch, lookup or content inspection; round trips/edit retention, valid tags/types, legal property cardinality and host disclosure |
| MEMBER/RANGE/SENT-BY | Host-validated membership metadata, this-and-future edits and host-authorized acting senders | No authority from imported claims; range/override identity, DST, booking/alarm recalculation, stale revisions and scheduling method validation |
| Text/content lines | Escaping, Unicode, CRLF and octet-aware folding | Valid/malformed/over-limit fixtures |
| UTC, date-only and named-zone times | Preserve temporal meanings; ordinary date profile [1970-01-01, 2100-01-01) under ADR 0041; exclusive event date ends; whole-second timing with nonzero-fraction rejection under ADR 0041; leap-second rejection retained; known named zones and validated matching VTIMEZONE definitions under ADR 0017, arbitrary custom rules deferred | Bounded generated native resolver covers 1970–2099 with exclusive-end padding and explicit unknown-offset failures under ADR 0041; RFC gap/fold policy selected; native timed recurrence/multi-day projection and bounded offset comparison tested under ADR 0040; VTIMEZONE parsing/acceptance and client evidence still pending |
| RRULE/RDATE/EXDATE/RECURRENCE-ID | Declared grammar and moved/cancelled exceptions; confirmed hourly/minutely, BYHOUR/BYMINUTE, BYYEARDAY/BYWEEKNO/BYMONTH, BYSETPOS and all WKST values (omitted default Monday); SECONDLY/BYSECOND deferred | Month ends/leap dates, original identity, DST/list combinations, bounded expansion without false-free partial results; explicit deferred-form rejection |
| DTEND/DURATION and missing event end | Explicit duration/default rules and mutual exclusion | Point events, date defaults and DST-spanning durations |
| VTODO tasks | Authorized native lifecycle/assignment and approved standalone interchange including optional dates and recurrence under ADR 0017; iTIP/iMIP tasks deferred | Needs-action/in-progress/completed/cancelled, due/completion validation, restart and round trips; per-occurrence completion, exceptions and series edits specified/tested |
| Free/busy and search | Per-target intervals and optional common-free search for explicit person/resource lists | Coverage/privacy, minimum duration, limits, no false-free results and generated-client calls |
| VFREEBUSY | Privacy-safe bounded UTC projection and supported iTIP methods | Explicit periods after recurrence resolution; valid component/role constraints |
| Calendar availability policy | Per-calendar no-rule setting (default free), separate calendar results and authenticated-only raw rules plus optional host-selected person/resource booking summaries under ADR 0012; summary free time intersects each contributor's independently evaluated rules, fallback and bookings | Fallback boundaries, bookings, unknown coverage, policy revision/cache updates and no raw rule exposure through bearer feeds |
| VAVAILABILITY/AVAILABLE | RFC 7953 rules and shared RFC 5545 metadata/privacy/recurrence profile under ADR 0012; legal per-component contexts and UTC/zoned date-times | Metadata/extension round trips, invalid contexts and DATE/floating rejection, composition with bookings, no-rule policy, DST and work limits |
| Scheduling metadata | METHOD/ORGANIZER/ATTENDEE and approved participation fields | Roles, version/order/deduplication, trusted addresses and MIME method consistency |
| VALARM and native alarms | Scoped time-based definition/execution and private action state | Calendar edits/recurrence/DST, due worker recovery, stale generation, approved triggers and imported-alarm activation |
| Notification integration | Durable reminder intents through reusable notification module; example server events/streaming to Flutter | Authorized connected-client delivery/actions, disconnect/reconnect recovery and cross-instance routing; no OS background push claim or direct platform provider implementation |
| IANA/X-properties and ALTREP | Explicit profile allowlist for registered properties; host-configured X-property validation; alternate text URI metadata only | Unknown/unconfigured names rejected atomically; approved-field retention; no fetching/rendering or permission override; ordinary text retained |
| Unapproved forms | Reject unsupported input explicitly before mutation | No silent flattening or loss; component-specific diagnostics |

General imports validate the complete batch atomically. Master and legitimate overrides sharing a UID are not duplicate-series errors. Ordinary import conflicts are distinct from authorized scheduling updates. VJOURNAL remains deferred; alarm execution and the reusable notification/connected-stream example are required with the selected personal alarm baseline under ADR 0009 and the RFC tables. Task dates are not automatically busy events. A reusable standalone Flutter widget package is separate from the required host Flutter integration.

## Subscription feed subset

The proposed baseline publishes selected VEVENT fields, supported UTC/all-day/zoned recurring semantics and exceptions, necessary time-zone definitions, and approved RFC 7986 calendar descriptions. Approve exact feed properties separately from general interchange. Tasks, internal scheduling/workflow state, availability rules and free/busy search need not be exposed to subscription clients. Richer approved module fields remain in storage/native APIs even when intentionally excluded from feeds. Exclusions must be documented, with no silent change to the meaning of a published event.

Publish long random HTTPS URLs returning `text/calendar; charset=utf-8`, with read-only GET/HEAD and no password/cookie/login requirement. Multiple URLs can reference a feed selecting several calendars. Each feed has its own metadata and stable publication identities, including collision handling for independent source UIDs/zones. Authorized managers create/revoke credentials independently.

Implement ETag/If-None-Match under [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110.html#name-if-none-match): unchanged representation gives bodyless 304, changed representation gives 200/current validator. Test weak comparison, lists/wildcard, HEAD, encoding variants and snapshot consistency. Access/revocation checks precede cache handling; private revalidation prevents shared-cache disclosure under RFC 9111. Repeated requests alone do not change metadata/ETag.

Refresh timing belongs to clients. Revocation stops future origin access, not downloaded copies. URL/SOURCE metadata must not disclose other credentials; REFRESH-INTERVAL is a hint. URI metadata does not authorize remote fetching.

| Feed client | Setup evidence | Required coverage |
| --- | --- | --- |
| Apple Calendar on iOS | [Apple subscription guide](https://support.apple.com/en-gb/102301) | Declared feed fixtures, subscribe and later event changes/deletes |
| Google Calendar | [Google From URL guide](https://support.google.com/calendar/answer/37100?hl=en) | Same feed subset; observed refresh and metadata behavior |
| Microsoft Outlook | [Microsoft web subscription guide](https://support.microsoft.com/en-us/outlook/import-or-subscribe-to-a-calendar-in-outlook-com-or-outlook-on-the-web) | Same feed subset in recorded account/client variant |

Test aggregation and URL lifecycle along with published temporal/metadata fixtures. Record version/account/date/setup/fixture/results, refresh delays and deviations. Full module task/search/rule/scheduling interfaces are not acceptance requirements for these clients. Any legacy fallback or deliberate feed transformation needs explicit measured justification. No universal client rendering claim is made.

## Scheduling, availability and extension evidence

[ADR 0207](adr/0207-explicit-task-and-availability-source-reconciliation.md)
adds [explicit equivalent-source adoption](equivalent-source-adoption.md)
for supported standalone task masters and availability definitions.
Adoption establishes a private baseline under independent authorization
while preserving the active item's protocol state. Intentional overwrite,
mixed import and upstream synchronization remain proposed.

The scoped VEVENT REFRESH profile exercises attendee origination,
authorized organizer resend and REQUEST intake through synthetic host
transport. Compatibility testing with external scheduling clients remains
pending. [Recurring master profile and evidence](recurring-master-refresh.md)
[Single-occurrence profile and evidence](single-occurrence-refresh.md)

The synthetic recipient ADD workflow covers one inherited extra
occurrence on an adopted recurring invitation. Fresh and upgraded
storage, trusted intake, explicit Apply and later REQUEST absorption
have scoped validation evidence.
[Incoming ADD profile and evidence](incoming-invitation-additions.md)

The corresponding organizer workflow exercises synthetic ADD delivery
of a single inherited RDATE, explicit recipient application and later
full REQUEST absorption in both calendars.
[Organizer ADD profile and evidence](organizer-event-additions.md)

The synthetic non-recurring COUNTER round trip exercises explicit
attendee proposal, organizer review and decline, and verified receipt
by the original attendee. The example correlates the decline through
trusted persisted delivery metadata. External scheduling-client
and real-provider evidence remain pending.
[Attendee counterproposal profile and evidence](attendee-event-counterproposals.md)
[Single-occurrence counterproposal profile and evidence](single-occurrence-counterproposals.md)

Validate iTIP/iMIP methods independently from feeds with protocol fixtures, host Flutter scheduling journeys and trusted test mail adapters. Choose external scheduling client/account targets separately; the feed target list does not automatically require every listed client to implement all scheduling methods or task assignment. Record invitation/reply/update/cancellation and recurring-instance directions/results for selected targets, plus server tests for all supported methods. Include spoof/stale/duplicate messages, MIME variants/mismatches, provider retries and crash recovery.

Free/busy calculation includes RFC 7953 rules and privacy. Native person/room/resource search must return complete/unknown coverage and never label unresolved data free. Standalone VFREEBUSY file import remains deferred under [ADR 0017](adr/0017-profile-review-clarifications.md). The implemented profiles include authenticated [per-calendar output](freebusy-export.md), [subject/common-free snapshot output](subject-freebusy-export.md), [bounded per-calendar iTIP exchanges](authenticated-freebusy-exchanges.md) and [single-subject PUBLISH](authenticated-freebusy-exchanges.md#single-subject-publication). CalDAV scheduling and discovery remain deferred. RFC 7953 does not define VAVAILABILITY iTIP message semantics.

Use the selected per-feature RFC 9073/9074/9253 tables when finalizing schemas and parser constraints; do not reopen chosen features as unselected scope. Separate resource publication from host identity/authorization, alarm storage from execution, and links from permission inheritance. Client display support is evidence for a projection, not a veto on approved module capabilities. Unsupported imports still fail explicitly; deliberate subset publishing never authorizes loss of canonical data.

## Alarm integration evidence

Calendar alarm state/semantics, generic notification/device/provider delivery and Flutter platform presentation have separate owners under [ADR 0009](adr/0009-alarms-and-notification-boundaries.md). [ADR 0020](adr/0020-notification-delivery-scope.md) supersedes the required iOS/Android push path with a reusable notification module and an example using Serverpod server events/streaming. Test trigger recalculation, cancellation/access loss, restart/duplicate/retry, expiry and authorized actions, including disconnect/reconnect and cross-instance delivery. Native personal alarm state is not published in subset feeds by default. Streams demonstrate delivery to connected clients; they do not establish OS background delivery. Proximity/geofencing and other advanced actions remain deferred; platform push/local notifications are external adapter concerns requiring their own delivery evidence. Record versions and best-effort delivery limitations without claiming every alarm was displayed.

## Native event recurrence increment, 2026-10-21

The maintainer selected recurrence storage/bounded API and example previews first, preserving and validating explicit inclusion/exclusion dates during pattern replacement. [ADR 0054](adr/0054-native-event-recurrence-and-previews.md) and [the native guide](native-event-recurrence.md) describe the FR-03/04/08 increment: DATE/UTC/named-zone definitions, sorted filters/dates, actual parent/event/query policy context, separate preview authority/timing disclosure and complete-or-failure overlap queries. Individual/future occurrence editing, cross-event chronological queries and complete availability, ICS/feed and external-client interoperability remain pending. Existing temporal/ISO/WKST/profile guards remain unchanged. This updates earlier statements that all recurring event persistence remains pending; it does not complete recurrence edit lifecycle or the first release.

## Native occurrence timing increment, 2026-10-21

The maintainer selected timing edits for one/this-and-future, single cancellation/restoration, preservation with orphaning-pattern rejection, and deferred future cancellation. [ADR 0055](adr/0055-native-occurrence-timing-edits.md) and [the guide](native-occurrence-timing.md) describe this FR-03/04/08/27 increment. Dedicated actions preserve original identity and master content, use current event revision and actual parent/event/action policy context, and revalidate retained overrides during master changes. Summary/description/location/status/transparency remain on the series. This supersedes earlier blanket pending statements for native timing edits only; content overrides, future cancellation, availability, ICS/feed/scheduling and alarm execution remain pending.

## First per-calendar free/busy increment, 2026-10-21

The maintainer selected per-calendar free/busy before RFC 7953 working-hours rules and subject/common-slot search, with tentative opaque bookings blocking time and classified separately. [ADR 0056](adr/0056-first-calendar-free-busy.md) and [the guide](calendar-free-busy.md) describe this partial native FR-16/17/27 implementation: independent calendar/source busy authority, complete/unknown coverage, effective recurring/overridden booking intervals, saved fallback, UTC classifications and no private source identities/counts. Limits/denied coverage cannot appear free. Broader RFC 7953 metadata/override/interchange support, cross-scope/group-expansion coordination, VFREEBUSY serialization, scheduling, alarms and external-client/feed interoperability remain pending.

[Native working-hours CRUD/composition](native-working-hours.md) implements `CalendarAvailabilityContent`, `CalendarAvailabilityOpening`, create/update requests, views/receipts and separate identity/active-data records under [ADR 0057](adr/0057-native-working-hours.md). Raw management and private projection have separate host gates. Rich metadata, opening-occurrence overrides and wire import/export remain planned.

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

[ADR 0073](adr/0073-authenticated-create-only-availability-import.md) and [the import guide](availability-import.md#implemented-create-only-operation) implement the bounded standalone availability import slice. `importAvailability` and per-definition `createAvailability` are independent, with full immutable batch context and actual parent/revision checks. Dedicated organizer and trusted extension validation run at both write phases. Exact active UID conflicts are destination-calendar scoped; the complete file commits atomically with source versions retained and final host-approved minimal receipts. This supersedes earlier pending-import wording only for this profile. Authorized export, source updates/reconciliation, other component import, feeds and external-client interoperability remain pending.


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

## Task import/storage boundary, 2026-10-23

[The task import contract](task-import.md) records the confirmed create-only/source-preservation/permission/checkpoint choices. [The source-storage prerequisite](task-source-storage.md) is now implemented under ADR 0098. No authenticated task import/export, original-file archival, native alarm activation or external-client compatibility is established by these documents.

## Source-preserving task storage increment, 2026-10-23

[The storage guide](task-source-storage.md) records the ADR 0098 current source metadata/component-version and private-baseline prerequisite. Source values remain read-only, inert and unarmed; assignment-only edits keep protocol versions unchanged and occurrence progress versions its own component. Native projections must agree with source state, and incompatible edits reject. This supersedes the immediately preceding storage-pending/proposal notes only for the scoped storage increment; task import/export, native metadata editors, alarm runtime and external-client evidence remain separate.

## Create-only task import increment, 2026-10-23

Authenticated [task import](task-import.md#implemented-create-only-operation) now follows under ADR 0099. It retains the supported strict VTODO profile and complete source storage under independent host permissions. This supersedes prior import-pending notes only for create-only native ingestion; task export, synchronization, native source editors, alarm execution and external-client evidence remain separate.

## Current task export increment, 2026-10-23

[ADR 0100](adr/0100-authenticated-current-task-export.md) and [the task export guide](task-export.md) add read-only current-state standalone VTODO output with explicit revision-bound complete-series selection. Export requires independent export, full ordinary task disclosure and rich-source-read authority, checked again after serialization. Preserve supported source metadata/progress/versions; exclude private baselines, native assignments/history and alarm activation. Native exceptions, source replacement/adoption, feeds/runtime and external-client evidence remain separate. This supersedes older task-export-pending wording only for this bounded profile.

## Single task occurrence timing, 2026-10-23

[ADR 0101](adr/0101-single-task-occurrence-timing.md) and [the timing guide](task-occurrence-timing.md) extend the scoped native/wire task profile with single complete timing replacements, effective-start previews and progress/history preservation. Explicit DTSTART replaces complete occurrence timing; absent DUE/DURATION clears the deadline. Capture current progress for a new own component without adding history, and reject incompatible retained alarm anchors. Task source baselines advance to v2; older imports require explicit reimport, without automatic repair or development reset. This supersedes earlier progress-only/timing-pending wording for this slice only. Future timing/content, source reconciliation, feeds/runtime and client evidence remain separate.

## Task future timing, 2026-10-23

[ADR 0102](adr/0102-task-future-timing.md) and [the future timing guide](task-future-timing.md) extend single timing with absolute civil shifts, replacement deadline forms and independent single edits. VTODO RANGE=THISANDFUTURE propagates timing only; independently optional source progress belongs only to the anchor. Preserve every original/progress/history record, reject orphaning edits and conflicting timing scopes, and keep source alarms unarmed. Nullable storage and canonical true-or-absent source flags preserve valid non-range v2 baselines. This supersedes earlier future-timing-pending/RANGE-rejection notes for this bounded profile; content/future cancellation, reconciliation, feeds/runtime and client evidence remain separate.

## Selected task occurrence content, 2026-10-23

[ADR 0103](adr/0103-single-task-content-overrides.md) and [the content guide](task-occurrence-content.md) add selected-field set/clear/inherit for summary, description, location and priority. Omitted fields follow the series; explicit source values stay pinned. RANGE content/progress apply only to the anchor while timing propagates. Opt-in preview groups independently protect effective values and override presence. Preserve progress/history and own versions; source baselines advance to v3 for the changed repetition policy, with explicit recreation/reimport of older imports and no development reset. This supersedes earlier blanket task-content rejection/pending and v2 compatibility notes for this later scoped increment. Future content, source reconciliation, feeds/runtime and client evidence remain separate.

## Explicit task source replacement, 2026-10-24

[ADR 0104](adr/0104-task-source-replacements.md) and [the replacement guide](task-source-replacement.md) extend create-only task import with explicit revision-matched, all-or-nothing existing-series replacements. Current v3 baselines protect local content/progress, native assignments survive, lower master SEQUENCE rejects, equal is allowed and exact source timestamps/omissions remain intact. Identical replacements are true no-ops without adopting local edits. Require independent import/replacement, full ordinary-detail and rich-source-read authority plus applicable update/progress gates; historical snapshots stay private and source alarms stay unarmed. Adoption/overwrite, mixed upsert, scheduling, feeds and runtime remain separate. This supersedes earlier task-replacement-pending statements only for this bounded slice.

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


## Connected live reminder profile, 2026-10-25

[ADR 0114](adr/0114-reusable-notification-delivery.md) and [the delivery guide](reusable-notification-delivery.md) add the scoped generic durable delivery and example Redis/Flutter path. Hints carry no copied text; recovery requires current source/recipient authority. This supersedes prior unconnected-delivery wording only for this increment. Imported alarms remain unarmed; no mobile push or Apple/Google/Outlook display compatibility is claimed. Batch results remain in [the validation record](scaffold-validation.md).


## Timing-only source alarm adoption, 2026-10-25

[ADR 0115](adr/0115-timing-only-source-alarm-adoption.md) implements [explicit master-timing copying](imported-alarm-adoption.md) into new unarmed personal definitions, using current authorized item text. It reuses existing storage without a migration and enforces source-read/adopt/create rights, actual parent revisions and trusted recipients. This supersedes earlier adoption-pending wording only for this bounded flow. Source text/UID/acknowledgement/snooze state stays inert; broader profiles, private exports and release gates remain separate. Full local batch validation passed; see the validation record for exact evidence.

## Optional event-feed increment, 2026-10-25

[ADR 0116](adr/0116-optional-event-subscription-contract.md) records the approved separate module, stable publication UIDs, exclusion of all alarms and four-table/default choices. The [feed guide](http-event-feeds.md) describes scoped management/publication/HTTP implementation and the required whole-host logging guard. This supersedes blanket feed-not-implemented wording only for that bounded profile. Native and authenticated source behavior remain independent; full local batch validation passed and external subscription-client, scheduling and other release gates remain open.

The [ADR 0121 pure VFREEBUSY scheduling reader](itip-freebusy-profile.md) preserves untrusted source groups/method claims independently of authenticated snapshot output. It adds no automatic response, complete-coverage guarantee, email transport or external-client compatibility evidence.


## Bounded native organizer runtime

The approved [ADR 0122 implementation](native-organizer-scheduling.md) adds explicit atomic Save and notify for non-recurring native DATE/UTC/named-zone events with fixed verified organizer/recipients. Generated clients, durable publication/retry storage, database fencing and a synthetic Flutter example are implemented. Ordinary edits stay local; imported/unknown origins cannot publish. Local validation covers only this declared slice. This supersedes blanket scheduling-runtime-pending wording for outbound REQUEST only; recurring runtime, cancellation/recipient changes, inbound reconciliation, RFC 6047 mail and external scheduling-client evidence remain required. Synthetic acceptance does not prove delivery, display or participant response.


Accepted [ADR 0123](adr/0123-explicit-native-organizer-cancellation.md) extends the bounded native organizer runtime with explicit whole-event CANCEL and reopening through a newer REQUEST. Saved local draft fields remain intact and are absent from the cancellation bytes. This supersedes earlier cancellation-runtime-pending statements for non-recurring native bindings only. Inbound/recurring lifecycle, recipient changes, deletion, MIME and external scheduling-client evidence remain separate; synthetic acceptance is not email interoperability.


Accepted [ADR 0124](adr/0124-recurring-organizer-masters.md) now adds recurring-master REQUEST/whole-series CANCEL over the existing RRULE/RDATE/EXDATE/PERIOD profile. Native pattern/text/timing drafts and single/future/content/cancellation exceptions remain preserved. A new REQUEST with stored occurrence components rejects explicitly; whole-series cancellation and authorized retained retries preserve those states. This supersedes recurring-master-runtime-pending wording only for this synthetic-transport increment. Occurrence/instance/range and inbound/email interoperability remain separate; local browser tests do not establish external scheduling-client behavior.

Accepted [ADR 0125](adr/0125-scheduling-occurrence-field-projection.md) adds a pure field-projection helper for REQUEST candidates. It preserves native inheritance and source versions, establishes no participant authority and enables no durable occurrence delivery. The declared master-only service boundary and remaining external-client/mail evidence remain unchanged.

Accepted [ADR 0126](adr/0126-independent-occurrence-publication-versions.md) extends synthetic native scheduling with representable occurrence REQUEST bundles, independent outgoing versions and complete-message authorization. Whole-series cancellation/reopening preserves the version ledger; removal/retargeting, unsupported timing and individual cancellation reject without discarding saved edits. No new external-client or real-mail compatibility is established; see validation for local service/process/browser evidence.

Accepted [ADR 0127](adr/0127-retained-occurrence-reset-projections.md) adds scoped native single/future reset publication through retained-original current-value projections and bounded v3 checkpoints. Native inheritance/source versions stay unchanged; explicit empty optional TEXT clears old own values in the outgoing scheduling profile. No remote record deletion, instance CANCEL or new external-client/mail compatibility is claimed. See validation for local service, process and Flutter evidence.

Accepted [ADR 0128](adr/0128-explicit-single-occurrence-cancellation.md) adds scoped durable historical instance CANCEL with minimal detached data, fixed recipients, independent versions and preserved unpublished drafts. Native mutation requires exact current membership/profile; prior nonterminal delivery blocks new partial commands. Restoration, range cancellation, concurrent partial coordination and external-client/mail evidence remain separate; new REQUEST/reopen is blocked while individual cancellations remain.

Accepted [ADR 0129](adr/0129-explicit-occurrence-restoration.md) adds bounded durable individual restoration through detached REQUEST, preserving published source meaning and private native drafts. V5 state retains independent active/cancelled/restored versions; complete publication is permitted only after the remaining-cancellation and native-membership guards pass. This does not establish remote exception deletion, cancelled-master reopening, parallel partial coordination or external-client/mail compatibility.

## Retained-cancellation reopening

Accepted ADR 0130 adds scoped module behavior for reopening with publication-only EXDATE masks and complete REQUEST restoration. Synthetic tests validate the declared profile; no new external scheduling-client interoperability is claimed. Canonical import/export and subscription-feed profiles stay independent. See [ADR 0130](adr/0130-preserved-cancellations-reopening.md).

## Authenticated attendee replies

Accepted ADR 0131 adds bounded authenticated non-recurring organizer-side REPLY intake and synthetic generated-client/Flutter review. Exact source identity/version validation and host approval do not establish real mailbox or client interoperability. Recurring masters now follow under ADR 0132. Instance/range replies, MIME and external-client evidence remain pending. See [the reply guide](authenticated-attendee-replies.md) and [ADR 0131](adr/0131-first-authenticated-attendee-replies.md).

## Recurring master replies

Accepted [ADR 0132](adr/0132-recurring-master-attendee-replies.md) extends trusted organizer-side REPLY to recurring masters. The runtime resolves the actual master from validated self-contained publication evidence, including partial messages and v6 exclusion masks; it preserves private native drafts, complete host context and source distinctions. Responses describe the whole series, never inferred instance acceptance. Master-changing commits update source inactivity atomically; unchanged master versions retain ordering across occurrence publications. Existing tables/caps are reused with no migration. Generated views add `recurring`; trusted adapters receive the complete published message, selected master and carrier kind. Validation evidence is recorded separately. Instance/range replies, other inbound methods and mail remain required separate work.

## Single-instance replies

Accepted [ADR 0133](adr/0133-single-instance-attendee-replies.md) adds scoped trusted single-instance replies to any validated published original, with effective single/range/master versions and separate target response state. Existing reply tables gain source targetKey/originalStart/targetBasisKey and response targetKey, with a meeting/attendee/target uniqueness index. Legacy rows default to master; an explicit newer Save and notify upgrades legacy publication version profiles. New outgoing components cannot reuse earlier effective versions, range applicability changes advance affected versions, and native inheritance/source versions stay separate. Host contexts identify the exact original, selected component and effective occurrence; no source identity grants authority. Instance queries and private source review remain independently authorized. RANGE replies, broader inbound methods and mail remain separate. Validation evidence is recorded separately.

## Event descriptive fields

Accepted ADR 0134 adds the scoped native/ordinary VEVENT descriptive-field increment: exact decimal coordinates, optional priority and preserved resource groups, with separate editing/disclosure and effective scheduling versions. See [the implementation guide](native-event-descriptive-fields.md) and validation evidence. Resource labels grant no booking or authority; external rendering/mail evidence remains separate.

## Native item text/link metadata

Accepted ADR 0135 adds selected-field native event/task URL, classification, category and comment editors with independent disclosure, retained source groups/baselines and effective outgoing versions. CONTACT remains import-only; category search remains separate. See [the implementation guide](native-item-text-metadata.md) and scoped validation evidence.

Accepted ADR 0136 adds native per-calendar event/task master-category queries and Flutter Apply/Clear. Exact text and optional language matching require ordinary read plus category disclosure; criteria-bound opaque continuations have no totals. This is not external client search, occurrence expansion, full-text search or availability evidence. See [query limits](item-category-search.md).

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

## Calendar occurrence window queries

Accepted [ADR 0147](adr/0147-bounded-calendar-occurrence-queries.md) implements native one-calendar occurrence pages across the supported DATE/UTC/named-zone and recurrence/exception profiles, including explicit cancellation-aware read projections. See [the bounded API guide](calendar-occurrence-queries.md) and actual validation evidence. ISO presentation and recurrence WKST remain distinct. This does not establish subscription-client compatibility, task/multi-calendar querying or free time.


Accepted [ADR 0148](adr/0148-recurring-master-invitation-workflow.md) extends the [recipient workflow](recurring-master-invitations.md) to one supported recurring master, explicit whole-series application/cancellation/reopening and independent synthetic master REPLYs. Source mode survives retained markers and is verified from accepted links after queue expiry. Separate validation records actual checks; detached/bundled instance and range reconciliation, delegation, provider transport and external-client evidence remain required.


Accepted [ADR 0149](adr/0149-trusted-single-instance-invitation-review.md) adds bounded [single-instance recipient review](single-instance-invitation-review.md), requiring known-series evidence and preserving original identity. Instance calendar application/replies remain unavailable. Pure parsing, review success and synthetic transport do not establish external-client interoperability; batch evidence is recorded separately.


Accepted [ADR 0150](adr/0150-pure-instance-invitation-projection.md) is a pure mapping prerequisite, not implemented native instance application. Minimal CANCEL omissions and retained canonical timing/inheritance remain distinct; unsupported differences must reject. Existing file-export mapping guards and all external-client evidence gates remain unchanged.

Accepted ADR 0150 provides a [pure occurrence proposal](instance-invitation-projection.md), including CANCEL-only unanchored duration preservation. This does not extend native instance-application or external-client compatibility claims; durable writes, instance replies and RANGE remain separate.

Accepted [ADR 0151](adr/0151-explicit-single-instance-invitation-application.md) implements scoped explicit single-instance calendar application with clean entire-series checks and independent acceptance evidence. Its approved master-composition guard, table, quotas and retained source state are implemented. No new client interoperability or real transport evidence follows.

The [ADR 0151 native application slice](instance-invitation-application.md) is implemented with generated APIs and explicit Flutter actions. No external mail-client interoperability, master/instance composition or instance-reply claim follows.

Accepted [ADR 0152](adr/0152-master-invitation-application-with-accepted-occurrences.md) implements explicit master/instance composition with preserved occurrence identities, independent versions and reject-orphan protection. Its whole-CANCEL sequence floor is a conservative application rule, not a universal RFC requirement. No external-client interoperability, instance response, RANGE or real-mail claim follows; actual validation remains separate.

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

Accepted [ADR 0180](adr/0180-authenticated-bounded-freebusy-exchanges.md) adds the scoped authenticated VFREEBUSY PUBLISH/REQUEST/REPLY runtime: private intake/review, explicit per-calendar publish/request/share/refuse, immutable intent, actor-free source authorization and fenced synthetic MIME delivery. Seven private tables and one nullable cursor state preserve bounded proof, receipts and ordered retention. Deleting a calendar or contributing event/rule atomically withdraws pending reports and scrubs queued and retained report payloads; accepted external delivery cannot be recalled. Incoming reports remain informational and never establish native free coverage. See [the implementation guide](authenticated-freebusy-exchanges.md) and the separate validation record. Subject/common-free reports, real mail and remaining scheduling/release requirements stay separate.


## Subject/common-free snapshot downloads

Accepted [ADR 0181](adr/0181-subject-common-freebusy-export.md) implements stateless authenticated subject/common-free VFREEBUSY download: ordered per-target components or one complete aggregate, independent subject export authority, exact final source/resolution checks, shared budgets and anonymous snapshot identities. Unknown or denied contributors reject the whole file. One immutable request DTO and a generated endpoint extend the Flutter example without SQL, durable mail, workers or feed changes. See [the implemented profile](subject-freebusy-export.md) and the separate validation record. Subject/common-free mail and remaining release requirements stay separate.


## Native event information publication

Accepted [ADR 0182](adr/0182-native-event-information-publication.md) authorizes grouped native VEVENT PUBLISH/update and whole cancellation/reopening. The [scoped implementation](native-event-information-publication.md) keeps fixed routing recipients separate from attendees, preserves private drafts and exact retries, and reuses the four outbox tables with one purpose column. Independent permissions, strict cross-purpose guards, generated migration, synthetic MIME and client/worker/Flutter validation form one batch. Actual validation is recorded separately; ADRs 0183–0184 separately extend incoming master adoption and supported outgoing occurrences; complete incoming bundles follow the separately approved ADR 0185 group; partial reconciliation and real mail remain required work.


## Approved incoming event publication workflow

[Accepted ADR 0183](adr/0183-incoming-event-publication-workflow.md) groups one-master PUBLISH/private review, explicit Add/update, whole cancellation/reopening and synthetic MIME/Flutter/two-host validation. The maintainer confirmed review first, explicit Add/Apply and clean-baseline conflict protection; receipt sends no reply or automatic calendar mutation. The maintainer approved the four private tables, nullable cursor state, complete workflow/limits and separate cancellation source basis on 2026-11-13. The [scoped runtime](incoming-event-publications.md) and grouped local validation are complete; [actual results](validation-incoming-event-publications.md) remain distinct from full exact-head hosted readiness. Existing invitation and outgoing-publication purpose guards remain.


Accepted ADR 0184 extends outgoing information publication with supported single/future occurrence components, independent versions and retained reset projections. Flat v2 proof reuses existing columns; strict v1 reads/retries/dispatch and all complete-message/source/native permissions remain. It adds no SQL/generated API field and leaves native inheritance unchanged. Incoming component packets, individual/range information cancellation, unrepresentable new content-only exceptions and real mail remain guarded. See [the profile](native-event-information-publication.md) and [actual validation](validation-information-occurrence-publication.md).


[Accepted ADR 0185](adr/0185-incoming-information-publication-bundles.md) approves complete incoming PUBLISH review/Add, component-aware update and whole lifecycle with permanent profile separation and independent authority. The [grouped implementation](incoming-information-publication-bundles.md) has [local and exact-head hosted validation](validation-incoming-information-publication-bundles.md). Complete sets and non-regressing component vectors are confirmed policy; partial reconciliation and real transport remain separate.

[ADR 0186](adr/0186-exceptional-range-restoration-projection.md) adds a [pure bounded candidate](exceptional-range-restoration-projection.md), not new client interoperability or durable restoration support. Actual local evidence is [recorded separately](validation-exceptional-range-restoration.md); external calendar-client behavior remains unverified.

## Finite-suffix VEVENT replies

[ADR 0201](adr/0201-bounded-occurrence-reply-projection.md) provides the
pure projection for one REPLY containing individually versioned
occurrences. [ADR 0202](adr/0202-atomic-finite-suffix-reply-intake.md)
implements verified organizer intake for the bounded packet using
synthetic transport. [ADR 0204](adr/0204-send-finite-suffix-attendee-reply.md)
adds the explicit attendee send with the same bounded packet. External
client behavior for the grouped packet remains unverified.

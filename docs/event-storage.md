# Source-preserving event storage

The storage prerequisite under ADR 0078 is implemented. An engineering review of the concrete mechanics is recorded below. [ADR 0079](adr/0079-source-preserving-event-storage.md) records the original batch. Authenticated create-only VEVENT import follows under ADR 0080 and current-state event export under ADR 0082.

## Engineering review of ADR 0079

Reviewed the merged storage implementation and its retained behavior on
2026-12-02. The representation and populated-upgrade checks support the
following findings. Maintainer acceptance of the concrete ADR remains
separate. [Original implementation PR](https://github.com/jimmyspets/serverpod_calendar/pull/34)

| Area | Finding |
| --- | --- |
| Identity and physical layout | The active data model retains one row per native event and stores the actual parent UUID, exact TEXT source UID and SHA-256 digest. The non-unique parent/digest index finds candidates. Exact string comparison under the scope transaction decides a conflict. |
| Migration | The module and example migrations convert the existing UID to TEXT in place, remove the UUID default, and backfill the parent and digest before enforcing non-null columns. Generated definitions agree with the resulting columns and candidate index. The populated probe verifies row count, original payloads and revisions, correct backfill and null protocol/baseline history for legacy rows. |
| Baseline and limits | The active-row snapshot remains private and bounded to 2 MiB of UTF-8. Current code checks the profile, exact UID, component state and stored source sequence. ADR 0106 superseded the original v1 snapshot with v2. Unsupported v1 snapshots fail without being initialized as current history. |
| Edit and disclosure rules | The event storage integration cases verify retention and explicit clearing, independent occurrence and master versions, stable no-op versions, rollback on stale/denied/overflow writes, and legacy initialization without inventing stored history. The authorization groups govern which version and annotation values a caller can see. |

Historical validation includes the populated migration and focused storage
tests. In the later exact-head run on `98a879c`, the storage integration
cases and the populated migration probe passed again. That run supplies
evidence for these stages. [Historical validation record](scaffold-validation.md#event-source-storage-2026-10-23)

Native UUIDs, actual parent calendars and optimistic API revisions remain independent of protocol UIDs and versions. Active rows now store exact TEXT protocol UIDs (up to the existing 4,096-code-point profile), their actual calendar UUID and a SHA-256 candidate digest. The non-unique calendar/digest index narrows candidates; exact case-sensitive strings decide conflicts under the shared scope lock. Native creation generates its UID. A source UID never grants ownership or chooses a native identity.

## Retained values and edits

`CalendarEventContent` adds optional `periods` and `textParameters`. PERIOD additions retain their positive timed interval and explicit end/duration form, using the master's exact UTC/named-zone profile. DATE periods and point periods reject. The combined raw inclusion/exclusion/PERIOD budget remains 256, charged before deduplication. Conflicting exceptional spans reject even when excluded. Stored periods participate in original occurrence membership, timing overrides, previews and free/busy; detail-list visibility does not determine occupancy.

Summary, description and location annotations preserve optional LANGUAGE and absolute ASCII ALTREP under the existing wire limits. Annotations require a corresponding text property; absent text differs from explicitly empty text. URI schemes follow the pure wire annotation profile, rather than the calendar HTTP-link editor profile. No link is fetched.

Ordinary update requests retain omitted PERIODs and annotations. `replacePeriods` and `replaceTextParameters` explicitly allow replacement or clearing; supplying different values without the respective flag rejects. Changing timing/profile or recurrence must preserve compatible additions and existing original override identities, otherwise the write rejects atomically. Clearing text with an attached annotation requires explicitly clearing or replacing that annotation as well. The example editor explains retention, shows annotation values, and offers explicit clear controls. Detailed PERIOD/annotation replacement remains available through typed APIs.

## Independent protocol state

A private `CalendarEventProtocolState` holds the master checkpoint and exact single/THISANDFUTURE original-identity checkpoints. Public `CalendarEventProtocolVersion` values contain optional SEQUENCE, required DTSTAMP and optional CREATED/LAST-MODIFIED. Source omissions remain absent. Omitted STATUS has effective native CONFIRMED by application policy; omitted TRANSP has effective OPAQUE. Presence is separate from these effective values.

Every actual normalized component change is significant. Native master edits advance the master version; an occurrence advances when its own timing, cancellation or explicitly repeated content changes. Inherited text alone does not advance its checkpoint. New native components start at SEQUENCE 0 with known creation time. Existing components advance omitted SEQUENCE from effective zero; overflow beyond 2,147,483,647 rejects the transaction. Changed protocol times use nondecreasing whole-second database time, preserving optional CREATED. Identical normalized state preserves protocol versions and timestamps; accepted native writes still advance API revision/audit/scope generation according to the existing contract. API revision controls concurrency within a second.

Legacy masters without state initialize a local checkpoint at SEQUENCE 0 from known database audit times. Legacy occurrence checkpoints use the known containing modification time and omit unknown CREATED. A read computes this local representation without writing a fabricated source history. Subsequent accepted writes persist current state. This is a local initialization, not evidence of the original protocol version.

## Disclosure and source baseline

Annotations follow their corresponding text group; periods follow timing; STATUS/TRANSP presence follows state. Master version scalars require protocol-identity disclosure. Occurrence version identities require **both timing and protocol-identity** disclosure. Hidden text and private property-presence masks are not embedded in public checkpoint values. Host policy receives trusted current and final validated proposed state; protocol state is never accepted as a client-owned authority assertion.

`eventStorageProposal` converts a supported pure wire series into validated immutable native content, override state and independent source checkpoints. It retains text UIDs, DATE/UTC/named meanings, end/duration/default forms, recurrence/PERIOD additions, annotations, cancellation geometry, source presence and component versions. It performs no persistence, authorization, networking, scheduling or alarm activation. The envelope and VTIMEZONE presentation are regenerated from pinned data by future output adapters; original file bytes and decorative zone metadata are not archived.

The proposal prepares one private normalized source baseline, versioned with the pinned IANA data profile and capped at 2 MiB UTF-8. It contains current decoded source semantics, excluding native IDs/audit/envelope presentation. Native creation and legacy initialization leave it absent. Native edits retain the last imported baseline for future exact local-conflict detection. It is absent from ordinary views, mutation receipts, cursors and host policy snapshots. Deletion removes the entire active row, including the baseline, leaving only the approved minimal identity marker. No event replacement/adoption API is introduced here.

## Schema and validation

Pinned generation creates module and example migrations. Their narrowly edited `migration.sql` converts UUID UIDs to text, fills actual calendar/digest columns and adds nullable protocol/baseline state without recreating event rows. Existing content, native identities, overrides, audit times and revisions survive; no source baseline or occurrence creation history is invented. Fresh schema comes from generated `definition.sql`. Development migration application requires no database reset.

The [validation record](scaffold-validation.md) lists focused and completed-batch checks. The [implemented create-only import](event-import.md#implemented-create-only-operation) now uses this storage under ADR 0080; export/replacement remains separate. Whole-second ordinary dates remain [1970-01-01, 2100-01-01); [timezone limitations and updates](timezone-data.md) are unchanged. This batch adds no event import/export endpoint, HTTP feed, scheduling, alarms, external-client compatibility or broad RFC conformance claim.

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

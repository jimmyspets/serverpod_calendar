# ADR 0208: Subject and common-free VFREEBUSY mail

Status: **First single-subject PUBLISH increment accepted**. Date: 2026-12-02.

The maintainer approved the first single-subject PUBLISH design in
[PR #409](https://github.com/jimmyspets/serverpod_calendar/pull/409),
including its routing, source retention and timezone activation
boundaries. Registered groups, REQUEST and REPLY, and multi-artifact
subject proofs remain proposed.

## Context

[ADR 0180](0180-authenticated-bounded-freebusy-exchanges.md) binds a private
free/busy mailbox to one actual calendar. [ADR 0181](0181-subject-common-freebusy-export.md)
can calculate complete availability for a selected host subject or emit an
anonymous common-free download. The download has no scheduling roles or
authority to send. Sharing either calculation by mail requires a distinct
proof that the mailbox represents the report and may disclose it to the
selected destination.

For VFREEBUSY, PUBLISH identifies an ORGANIZER and omits ATTENDEE.
REQUEST contains no busy periods. REPLY names the requesting ORGANIZER and
the responding ATTENDEE. Those roles are distinct from transport-origin
proof. Use the existing restricted iMIP profile under
[ADR 0015](0015-restricted-imip-profile.md).
[RFC 5546, section 3.3](https://www.rfc-editor.org/rfc/rfc5546.html#section-3.3) ·
[RFC 6047, sections 2.1–2.4](https://www.rfc-editor.org/rfc/rfc6047.html#section-2.1)

## Proposed native scope

Support two additional host-managed binding kinds alongside the existing
per-calendar binding:

| Kind | Calculation and identity |
| --- | --- |
| Subject | One stable, host-verified person, room or resource represented by its own exact mailbox. Resolve the entire same-scope contributor set. |
| Common-free group | One registered host group with a mailbox and a fixed, revisioned set of subjects under one scope. Time is free only when every member is free. The address identifies the group. |

Bind a concrete operation to the private owner, scope, binding kind,
stable binding ID and revision, exact calendar address, complete subject
membership and actual approved recipient route. A host must authorize the
actor for this mailbox and independently authorize each subject and each
contributor for the exact external disclosure. Add a mail-specific
decision even when the actor can read, project or export all the source
availability. For a group, require host approval of both the published
membership and the recipient's access to the aggregate. Never construct a
group address from caller-selected users or from matching source addresses.
The host provides recipient route and membership policy. An address that
resolves ambiguously within the verified scope and transport context
rejects before a mailbox or report is selected.

Native outputs use one complete VFREEBUSY component for the bound subject
or group. Emit an explicit UTC window and retain busy, tentative and
unavailable periods through the ADR 0181 partition logic. Keep the 31-day
window and all ADR 0181 shared work, contributor, interval and byte
ceilings. Unknown, changed, denied or over-limit coverage blocks output
for the whole command. An empty successful report requires proven
complete all-free coverage. Publish no member list, calendars, native
identifiers, source labels, event details or counts. Host disclosure
approval must account for inference across multiple approved windows or
overlapping groups.

## Wire operations

The recommended first implementation is **explicit subject PUBLISH to one
verified recipient** through the existing optional exchange runtime, using
synthetic transport. Generate a new wire UID and a whole-second database
stamp, use the subject mailbox as ORGANIZER, and omit ATTENDEE. The transport
envelope routes this exact component to the approved recipient. No
recipient or sender is chosen through a file download.

The first protected command identifies one typed native subject, a UTC
window, a destination for host verification and an idempotency key. The
host resolves the private owner, stable subject binding, verified sender
and approved destination route. Resolve contributors in the same scope
transaction as the command. The subject reference and destination carry
no route authority. Use dedicated subject mailbox and disclosure
decisions and reuse the complete coverage calculation and durable
delivery controls. Actor-free dispatch checks the saved subject binding
against current host evidence.

For a separate group PUBLISH batch, use the same operation with the
registered group mailbox and revision-pinned membership. Both kinds
reuse private informational PUBLISH intake by a verified local mailbox.
An incoming report provides no native availability coverage.

For a later REQUEST/REPLY batch, resolve and verify the actual address
binding before admitting a request for a subject or group. Request
origination uses one verified destination and no busy periods. Receipt
and dismissal leave calculation and delivery idle. An explicit Share
uses the retained request UID, exact window, requester ORGANIZER and
verified local mailbox ATTENDEE. A data-free Refuse preserves those same
roles and window and uses the existing refusal profile. It does not need
permission to read busy periods. Another response follows the existing
strictly later database-second rule. Preserve the request's exact binding
through reply correlation. A mailbox rebind or change of group revision
requires explicit new review. Requests cannot change group membership or
name another subject on that address. All remote responses remain private
informational data.

## Queue, source proof and retention

Reuse the scoped command identity, receipt, lease, retry and bounded
retention behavior in ADR 0180. A new report command freezes the type of
binding, exact calculated criteria/window, role addresses, approved route,
complete message bytes and digest, pinned timezone/calculation profile,
resolution versions, and complete authorized source vector. Keep source
authorization context for each subject and its contributors. A calendar
shared between two subjects still requires both contextual decisions.

The current command has a scalar calendar binding. For the first subject
PUBLISH, propose an explicit tag and version in the existing private
command arguments and a nullable host binding reference on the command.
Index the reference with scope and owner for bounded retirement. Retain
the current command uniqueness and delivery tables. Add a nullable
indexed contributor calendar foreign key to the source reference row.
Each reference row names exactly one calendar, event or availability rule.
Include a calendar reference even when it contains no events or rules.
Keep the command/source key uniqueness and verify its exact correspondence
to the retained vector before dispatch. Multiple subject contexts may
share a physical reference, while the private vector retains each
context separately.

Existing command and reference rows keep their current profiles. A null
calendar ID never identifies a subject command. A missing tag, binding or
required reference on a subject command fails closed. Request head
storage is outside the initial PUBLISH batch. Confirm the generated
schema and indexed deletion path on fresh and populated upgrades.

Each calendar reference pins the contributor identity and settings
revision, including when its event and rule result sets are empty.
Calendar deletion looks up those references in the same scope transaction
as existing calendar-command deletion, then scrubs the report payload and
source vector under the current policy.

Commit immutable bytes, source references and queued delivery in one
transaction. Background dispatch has no fabricated actor. Verify the
current mailbox, membership, complete source vector and source
authorization, route, payload, expiry and lease before each submission
or retry. A change fences the command. The worker never recomputes
different bytes under an existing delivery ID. Unrelated writes outside
the retained vector do not invalidate it. Guarantee requirements and the
residual external-check race follow ADR 0180.

Retain the existing report delivery expiry, receipt and source retention
and per-owner/scope byte and reference quotas. Reject a batch that cannot
fit all references, including empty calendars. Calendar, event or rule
deletion withdraws pending work and scrubs retained report payloads and
source vectors under the existing atomic deletion policy. A host binding
withdrawal fences pending work. Use scope/owner/binding-indexed bounded
retirement batches to scrub its retained payloads. Accepted delivery
cannot be recalled. Provider configuration,
sender authentication, required confidentiality and external client
testing remain separate release decisions.

## Timezone activation for the first batch

The current ADR 0209 snapshot reader requires one captured calendar.
Subject PUBLISH proofs must cover the entire approved contributor set.
For the first batch, propose that activation remain closed while any
subject PUBLISH has unresolved delivery work. Recognize this family by
its validated command tag and binding reference during inventory and
final preflight. Existing per-calendar evidence never substitutes for
subject evidence, even when the subject currently resolves to one
calendar. A missing or inconsistent command shape fails closed.

The host can resolve prior submissions or explicitly withdraw eligible
queued work under existing handoff and fencing rules. An indeterminate
provider handoff requires reconciliation. Terminal history keeps its
original payload digest and recorded outcome. Carrying subject reports
forward across two timezone artifacts requires a separately approved
contributor-set proof. [Current ADR 0209 snapshot input reader](../../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_freebusy_snapshot_inputs_v1.sql)

## Alternatives

- Sending the anonymous export would assume authority and sender identity
  from a download operation.
- Advertising a subset of a subject's calendars could report free time
  when a missing calendar is busy.
- Sending every group member's own periods would add unrelated disclosure
  without providing the single aggregate the group mailbox represents.

## Acceptance conditions

Review the initial subject PUBLISH contract and physical storage before
implementation. Approve group publication and subject/group requests
and replies separately. Verify independent mailbox, owner, subject,
contributor and recipient rights. Reject a missing contributor, an
unapproved route, member-level disclosure, a stale policy or a changed
binding without queued output. Test complete all-free versus unknown,
DATE/DST and recurrence, limits, shared-calendar checks in two subject
contexts, source deletion for empty and populated contributors, fresh
and populated migrations, two-host races and actual process loss with
stable synthetic MIME bytes. Exercise the explicit generated-client
operation and host UI. Exercise timezone activation refusal with pending
subject work and unchanged per-calendar behavior. Real transport needs separate authorization and
verification.

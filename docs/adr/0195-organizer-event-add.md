# ADR 0195: Explicit organizer VEVENT ADD of one inherited occurrence

Status: **Accepted by explicit maintainer agreement on 2026-11-29. Scoped runtime implemented.**

## Context

VEVENT ADD carries a new instance for an existing event without
republishing its full recurrence. [ADR 0192](0192-known-series-event-add.md)
accepts one new inherited original on an adopted recurring invitation.
The organizer already has explicit full REQUEST publication, including
RDATE, and can use that workflow independently. An explicit ADD needs a
safe partial publication and a later complete REQUEST that preserves its
effect. [RFC 5546 section 3.2.4](https://www.rfc-editor.org/rfc/rfc5546.html#section-3.2.4)

## First profile

Expose **Add occurrence and notify** on an already published active
native recurring meeting with a plain supported master REQUEST. The
command binds the event, reviewed native revision, exact publication
and generation, one typed new start, and a stable command UUID. Require
a clean current native snapshot against the accepted full publication
and preserve its fixed, verified organizer and recipient routes.
Require separate native recurrence write authority, organizer ADD and
complete source disclosure authority, and complete immutable message
approval. No ordinary edit sends ADD.

Use the exact DATE, UTC or named-zone start profile of the stored
series. Prove within the shared bounded recurrence budget that the
original is outside existing membership and has no retained exclusion,
override, cancellation or earlier partial-publication identity. The
approved native result is exactly one plain RDATE, with inherited
timing and source properties. Construct the proposed full native
snapshot under the database scope fence. Inherit the occurrence's
effective end or nominal duration with existing temporal semantics and
reject any candidate that requires a PERIOD, detached or range content,
new recipient metadata, or alarms. Decline source or binding profiles
with partial components, cancellation/cutoff proof, or ambiguous
published history.

## Partial publication and dispatch

Compose one ADD VEVENT carrying the published UID, exact organizer,
required SUMMARY, new DTSTART, representable inherited timing and an
actual whole-second database DTSTAMP. Use the fixed published routes
as transport destinations. The first profile omits ATTENDEE in the
ADD component and relies on independently verified route and stored
recipient authority. Retain optional inherited wire omissions and
preserve DATE or pinned zone meaning. Parse the full candidate against
the bounded pure ADD profile and the ADR 0192 projection. The positive
ADD SEQUENCE exceeds the retained full master and earlier ADD floors.
Record it independently of the last full REQUEST and of the native
revision.

Commit the single native RDATE, its revision, the private ADD publication
and immutable recipient intents in one scope transaction. Keep the
full REQUEST as the exact base and make the active ADD proof visible
to protocol lifecycle checks. Admit a new ADD only when prior
publication intents are terminal and no active ADD awaits absorption.
Keep the current full-publication generation unchanged while ADD is
active. Verify the exact effective occurrence and current base on
dispatch, under the declared host consistency guarantee.

Reauthorize a retained exact retry against the pinned publication,
typed original, approved source and exact routes. Return its original
receipt after absorption or later private edits and preserve every
terminal outcome. Reject changed criteria, actor or routes under the
same UUID. The worker rechecks the fixed recipients, complete candidate,
current base/effective proof, authority, expiry and lease before claim
and submission. An uncertain submission retains the delivery identity
and bytes. Stale lease holders cannot overwrite newer attempt results.
An external fresh check retains the documented after-check race.

## Full REQUEST absorption and other paths

Once ADD deliveries are terminal, an explicit full REQUEST may absorb
the active addition. Prove that the full candidate preserves the same
plain original and exact effective occurrence, fixed recipients and
supported series profile. Its master SEQUENCE must exceed the ADD
floor. Commit the full publication and absorption together. Keep the
historical ADD and base available for exact retries while eligible.
Ordinary edits can still create private drafts. A draft that changes or
omits the active added occurrence cannot absorb it, and the organizer
can restore the eligible draft before publishing.

Guard partial REQUEST, cancellation, restoration, reopening, deletion,
REFRESH resend and participation processing that cannot prove the
augmented series. This first profile requires full REQUEST absorption
before those publishing or reconciliation paths proceed. Existing
full-native reads keep their ordinary permissions. No remote instance
removal, automatic REFRESH, or inferred recipient Apply follows.

## Private storage, limits and acceptance

Use three server-only record families for the immutable ADD publication
and active/absorbed proof, one delivery per approved recipient, and
fenced attempts. Pin the exact full REQUEST and the absorbing
publication while required for review or retry. Use unique
scope/meeting/command and publication/recipient identities. Retain one
active addition, at most 32 ADD publications per meeting and 1,024 per
scope, and at most 64 existing recipients subject to the existing
aggregate scope delivery cap. Use a 32 KiB wire ceiling, eight
attempts, 120-second leases, a 30-second transport timeout, seven-day
expiry and 30-day terminal retention. Keep necessary active proof
through expiry and terminal delivery. Prune terminal attempts,
deliveries and absorbed publication history in bounded order before
releasing associated source pins. Reject new work at the caps.

Publishing a full REQUEST alone can carry the same RDATE but sends the
entire series. Rewriting the existing master to treat the partial
message as its checkpoint would lose the exact previous REQUEST and
make retries ambiguous. Retaining separate partial evidence makes
the bounded round trip and later absorption explicit.

Validate exact membership, kind and zone, clean native baseline,
route and source authority, explicit distinction from ordinary edits,
denial rollback, stale decisions, competing attempts and real process
loss around commit and synthetic submission. Exercise repeated exact
retries, pin and quota handling, older-source and lifecycle guards,
fresh and populated migrations, and the supported positive and negative
absorption cases. Run the synthetic ADD through ADR 0192 trusted intake
and explicit Apply, followed by ordinary full REQUEST absorption.
Exercise generated clients, connected Flutter and exact-head hosted
checks. Broader addition profiles, unknown-UID recovery and actual
mail remain separate work.

See the [organizer implementation and validation guide](../organizer-event-additions.md).

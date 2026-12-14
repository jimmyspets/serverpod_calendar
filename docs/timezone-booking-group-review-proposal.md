# Timezone activation review for shared resource bookings

This proposal extends the approved booking review in [ADR 0209](adr/0209-transactional-timezone-data-upgrade.md)
to a host resource whose bookings span multiple calendars. A changed
calendar in such a group requires the group review approved in PR #379.

- Capture every calendar that contributes bookings to the resource under
  the host's coordinated grouping and policy. Include unchanged calendars
  and require current coverage proof for every member. Bind the exact
  member set, scope revisions, calendar IDs and booking input digests to
  the pending upgrade and both artifacts. The owner supplies the reviewed
  group identity and authority. Missing members, inaccessible sources
  and uncoordinated policy block review.
- Use the existing supported event projection on the full comparison
  horizon. Compare all intersections between bookings in different
  member calendars under each artifact. Identify each occurrence by
  its calendar, native event and exact original. Preserve the supported
  busy classifications and exact UTC overlap bounds. A new, removed,
  moved or reclassified overlap is a change even when unioned busy time
  agrees. Use explicit work limits and stop with a blocker if the
  complete comparison cannot be produced.
- Store only the bound proof digest, bounded summaries, outcome,
  policy and grouping digests, and an opaque review reference. The
  trusted host reviews the group result and explicitly authorizes all
  affected member calendars. A decline blocks activation. Unrelated
  calendars and independent groups require their own decisions.
- Recheck the exact member set, proof inputs and present host authority
  in the final locked transaction. Require one current affirmative
  group decision before approving a changed member of that group.
  Include all affected scopes in activation accounting. This does not
  grant exclusive booking rights or write native calendar or resource
  associations.

## Owner commands

The [group reader and recorder](../packages/serverpod_calendar/serverpod_calendar_server/sql/timezone_booking_group_review_v1.sql)
accept the coordinated resource membership as a list of scope IDs and
calendar UUIDs. Capture the page, then run the reviewed proof CLI with
`--resource-booking-overlaps` on both exact artifacts. The comparison
uses one budget of 256 source events, up to 5,000 projected occupied
occurrences per artifact, and a shared 50,000 overlap work limit. It
returns counts, digests and affected calendar IDs.

Pass the approved groups in `bookingGroups` to final activation, keyed
by grouping digest. Each group carries `policyDigest` and `members`.
The existing `booking` context still names the current grouping,
policy and group size for each individually changed calendar.
Group approval replaces the separate singleton decision for those
calendars. Activation also advances scopes affected by a cross-calendar
overlap change.

Validate equal combined occupancy with a new cross-calendar conflict,
unchanged and changed group results, retained originals, incomplete
membership, group or policy drift, declines, exhausted proof limits,
stale activation inputs and bounded abort cleanup.

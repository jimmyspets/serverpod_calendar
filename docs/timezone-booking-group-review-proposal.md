# Timezone activation review for shared resource bookings

This proposal extends the approved booking review in [ADR 0209](adr/0209-transactional-timezone-data-upgrade.md)
to a host resource whose bookings span multiple calendars. A changed
calendar in such a group currently blocks activation.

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

Validate equal combined occupancy with a new cross-calendar conflict,
unchanged and changed group results, retained originals, incomplete
membership, group or policy drift, declines, exhausted proof limits,
stale activation inputs and bounded abort cleanup.

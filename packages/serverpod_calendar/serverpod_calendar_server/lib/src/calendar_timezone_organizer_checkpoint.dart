part of 'calendar_module.dart';

/// Validates saved publication evidence using the worker's existing readers.
/// The offline caller must verify the compiled artifact and capture first.
CalendarSchedulingPublicationKind verifyRetainedOrganizerCheckpoint(
  CalendarSchedulingPublicationRecord publication, {
  required CalendarSchedulingBindingPurpose purpose,
  required UuidValue calendarId,
  required UuidValue eventId,
  required String organizerAddress,
}) {
  final work = RecurrenceWorkBudget(maxWork: eventMaxCandidateWork);
  final CalendarEventPolicySnapshot canonical;
  final IcalendarSchedulingMessage message;
  final CalendarSchedulingPublicationKind kind;
  switch (purpose) {
    case CalendarSchedulingBindingPurpose.invitation:
      if (!{'REQUEST', 'CANCEL'}.contains(publication.method)) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      final checkpoint = _schedulingReadCheckpoint(
        publication,
        sharedWorkBudget: work,
      );
      canonical = checkpoint.canonical;
      message = checkpoint.message;
      kind = checkpoint.kind;
    case CalendarSchedulingBindingPurpose.informationPublication:
      if (!{'PUBLISH', 'CANCEL'}.contains(publication.method)) {
        throw _failure(CalendarFailureCode.unavailable);
      }
      final checkpoint = _readInformationCheckpoint(
        publication,
        sharedWorkBudget: work,
      );
      canonical = checkpoint.canonical;
      message = checkpoint.message;
      kind = checkpoint.kind;
  }
  if (canonical.calendarId != calendarId ||
      canonical.eventId != eventId ||
      canonical.protocolUid != publication.protocolUid ||
      message.uid != publication.protocolUid ||
      message.method.name.toUpperCase() != publication.method) {
    throw _failure(CalendarFailureCode.unavailable);
  }
  final expectedRecipients =
      purpose == CalendarSchedulingBindingPurpose.invitation
      ? publication.recipients
      : const <String>[];
  if (message.events.any(
    (event) =>
        event.participants.organizer?.address != organizerAddress ||
        jsonEncode(
              event.participants.attendees
                  .map((attendee) => attendee.address)
                  .toList()
                ..sort(),
            ) !=
            jsonEncode(expectedRecipients),
  )) {
    throw _failure(CalendarFailureCode.unavailable);
  }
  return kind;
}

/// Export typed old-build evidence without copying its packet or checkpoint.
Map<String, Object?> verifyHistoricalOrganizerCheckpoint(
  CalendarSchedulingPublicationRecord publication, {
  required UuidValue calendarId,
  required UuidValue eventId,
  required String organizerAddress,
}) {
  verifyRetainedOrganizerCheckpoint(
    publication,
    purpose: CalendarSchedulingBindingPurpose.invitation,
    calendarId: calendarId,
    eventId: eventId,
    organizerAddress: organizerAddress,
  );
  final checkpoint = _schedulingReadCheckpoint(publication);
  final expected = _schedulingExpectedState(checkpoint);
  final maximum = checkpoint.ledger.fold(
    checkpoint.individuals.fold(
      publication.sequence,
      (int floor, row) => max(floor, row.version.sequence),
    ),
    (int floor, row) => max(floor, row.sequence),
  );
  var stamp = publication.stamp;
  for (final value in [
    checkpoint.canonical.protocolState?.version.stamp,
    checkpoint.outgoing.protocolState?.version.stamp,
    ...checkpoint.ledger.map((row) => row.stamp),
    ...checkpoint.individuals.map((row) => row.version.stamp),
  ].nonNulls) {
    if (value.isAfter(stamp)) stamp = value;
  }
  final replaceable =
      publication.method == 'REQUEST' &&
      checkpoint.kind == CalendarSchedulingPublicationKind.request &&
      checkpoint.target == null &&
      checkpoint.ledger.length == 1 &&
      checkpoint.individuals.isEmpty &&
      checkpoint.rangeControl == null &&
      checkpoint.publicationExclusions == null &&
      checkpoint.basisRecord?.id == publication.id &&
      !_schedulingRecurring(checkpoint.canonical.content) &&
      !_schedulingRecurring(checkpoint.outgoing.content);
  return {
    'kind': checkpoint.kind.name,
    'target': checkpoint.target?.toJson(),
    'hasOccurrenceCancellations': checkpoint.cancelled.isNotEmpty,
    'usesPublicationExclusions': checkpoint.publicationExclusions != null,
    'hasPublishedRangeCancellation': checkpoint.rangeControl?.active ?? false,
    'publishedRangeStart': checkpoint.rangeControl?.active == true
        ? checkpoint.rangeControl!.anchor.toJson()
        : null,
    'canonicalDigest': _schedulingDigest(_schedulingCanonicalKey(expected)),
    'snapshotDigest': _schedulingDigest(publication.snapshot),
    'projectionDigest': _schedulingDigest(publication.projection),
    'sequenceFloor': maximum,
    'stampFloor': stamp.toUtc().toIso8601String(),
    'replaceable': replaceable,
  };
}

extension _HistoricalOrganizerRead on CalendarService {
  Future<Map<String, dynamic>?> _historicalOrganizer(
    CalendarSchedulingPublicationRecord publication,
    CalendarSchedulingMeetingRecord meeting,
    _Event event,
    Transaction tx,
  ) async {
    final gate = _runtime.timezoneActivation;
    if (gate == null ||
        publication.completedAt == null ||
        meeting.latestPublicationId != publication.id ||
        meeting.generation != publication.generation ||
        meeting.purpose != CalendarSchedulingBindingPurpose.invitation ||
        publication.protocolUid != event.data.protocolUid ||
        meeting.eventId != event.identity.id ||
        meeting.calendarId != event.identity.calendarId) {
      return null;
    }
    const table = 'public.serverpod_calendar_timezone_organizer_history';
    final available = await _session.db.unsafeQuery(
      "SELECT to_regclass('$table') IS NOT NULL",
      transaction: tx,
    );
    if (available.single.single != true) return null;
    final rows = await _session.db.unsafeQuery(
      'SELECT evidence::text FROM $table '
      'WHERE publication_id = CAST(@publication AS uuid) AND candidate_digest = @digest',
      parameters: QueryParameters.named({
        'publication': publication.id.toString(),
        'digest': gate.identity.digest,
      }),
      transaction: tx,
    );
    if (rows.isEmpty) return null;
    final evidence =
        jsonDecode(rows.single.single as String) as Map<String, dynamic>;
    final facts = evidence['historical'] as Map<String, dynamic>;
    final artifact = evidence['candidateArtifact'] as Map;
    if (artifact['iana'] != gate.identity.iana ||
        evidence['profile'] != gate.identity.profile ||
        evidence['eventId'] != event.identity.id.toString() ||
        evidence['calendarId'] != event.identity.calendarId.toString() ||
        evidence['meetingId'] != meeting.id.toString() ||
        evidence['publicationGeneration'] != publication.generation ||
        evidence['sequence'] != publication.sequence ||
        !DateTime.parse(evidence['stamp'] as String)
            .isAtSameMomentAs(publication.stamp) ||
        evidence['method'] != publication.method ||
        jsonEncode(evidence['recipients']) !=
            jsonEncode(publication.recipients) ||
        evidence['payloadDigest'] != publication.payloadDigest ||
        _schedulingDigest(publication.payload) != publication.payloadDigest ||
        facts['snapshotDigest'] != _schedulingDigest(publication.snapshot) ||
        facts['projectionDigest'] !=
            _schedulingDigest(publication.projection)) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    return facts;
  }
}

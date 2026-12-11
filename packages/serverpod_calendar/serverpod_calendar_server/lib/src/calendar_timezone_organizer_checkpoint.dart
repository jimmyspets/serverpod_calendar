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

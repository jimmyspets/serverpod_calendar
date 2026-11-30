part of 'calendar_module.dart';

const _invAddBytes = 32768;
const _invAddRetention = Duration(days: 30);

typedef _InvitationAddBasis = ({
  CalendarInvitationRecord invitation,
  CalendarInvitationLinkRecord link,
  _Event event,
  CalendarInvitationApplicationState accepted,
  CalendarInvitationSourceRecord source,
  IcalendarSchedulingMessage message,
});

typedef _InvitationAddLayer = ({
  CalendarInvitationAddRecord notice,
  CalendarInvitationAddedOriginalRecord applied,
});

typedef _InvitationAddEffective = ({
  _InvitationAddBasis basis,
  CalendarEventContent content,
  List<_InvitationAddLayer> layers,
});

String _invAddInheritedProfile(IcalendarSchedulingEvent master) {
  final values = [
    for (final property
        in master.source.entries.whereType<IcalendarSyntaxProperty>())
      if (!{
        'DTSTART',
        'DTEND',
        'DURATION',
        'RRULE',
        'RDATE',
        'EXDATE',
        'DTSTAMP',
        'SEQUENCE',
        'CREATED',
        'LAST-MODIFIED',
      }.contains(property.canonicalName))
        jsonEncode(_invAddProperty(property)),
  ]..sort();
  return jsonEncode(values);
}

IcalendarSchedulingMessage _invAddParse(
  List<int> bytes,
  RecurrenceWorkBudget work,
) {
  if (bytes.length > _invAddBytes) {
    throw _failure(CalendarFailureCode.limitExceeded);
  }
  final value = _schedulingValue(
    () => parseIcalendarSchedulingMessage(
      bytes,
      syntaxLimits: const IcalendarSyntaxLimits(maxBytes: _invAddBytes),
      sharedWorkBudget: work,
    ),
  );
  if (value.method != IcalendarSchedulingMethod.add ||
      value.events.length != 1) {
    throw _failure(CalendarFailureCode.validation);
  }
  return value;
}

Object _invAddProperty(IcalendarSyntaxProperty value) => [
  value.canonicalName,
  value.value,
  [
    for (final p in value.parameters) [p.canonicalName, p.values],
  ],
];

CalendarEventTiming _invAddOriginal(IcalendarSchedulingEvent value) {
  final date = value.startDate;
  if (date != null) {
    return CalendarEventTiming(
      kind: CalendarEventTimeKind.date,
      start: eventDate(date),
    );
  }
  final timed = value.startTime!;
  return CalendarEventTiming(
    kind: timed.zoneId == null
        ? CalendarEventTimeKind.utc
        : CalendarEventTimeKind.zoned,
    zoneId: timed.zoneId,
    start: eventCivil(timed.civil),
  );
}

/// Compare supplied ADD claims with the exact inherited occurrence. Optional
/// properties that were omitted remain omissions in the retained message.
void _invAddVerifyProjection(
  IcalendarSchedulingMessage basis,
  IcalendarSchedulingMessage addition,
  CalendarInvitationRecipient recipient,
) {
  final master = basis.events.single;
  final added = addition.events.single;
  if (addition.uid != basis.uid ||
      master.participants.organizer?.sentBy != null ||
      added.participants.organizer?.sentBy != null ||
      !master.participants.attendees.any(
        (p) =>
            p.address == recipient.calendarAddress &&
            p.sentBy == null &&
            p.delegatedFrom.isEmpty &&
            p.delegatedTo.isEmpty &&
            p.participationStatus != 'DELEGATED',
      )) {
    throw _failure(CalendarFailureCode.accessDenied);
  }
  if (added.participants.attendees.isNotEmpty &&
      !added.participants.attendees.any(
        (p) => p.address == recipient.calendarAddress,
      )) {
    throw _failure(CalendarFailureCode.accessDenied);
  }
  if (added.participants.attendees.any(
    (p) =>
        p.sentBy != null ||
        p.delegatedFrom.isNotEmpty ||
        p.delegatedTo.isNotEmpty ||
        p.participationStatus == 'DELEGATED',
  )) {
    throw _failure(CalendarFailureCode.validation);
  }
  if (_invAddOriginal(master).kind != _invAddOriginal(added).kind ||
      master.startTime?.zoneId != added.startTime?.zoneId ||
      master.duration != added.duration ||
      (master.endTime == null) != (added.endTime == null) ||
      (master.endDate == null) != (added.endDate == null)) {
    throw _failure(CalendarFailureCode.validation);
  }
  final date = master.dateSpan;
  if (date != null) {
    if (date.dayCount != added.dateSpan!.dayCount) {
      throw _failure(CalendarFailureCode.validation);
    }
  } else {
    final projected = _schedulingValue(
      () => master.timedSpan!.projectAt(added.startTime!),
    );
    if (projected.start != added.startTime!.instant ||
        projected.end != added.timedSpan!.resolved.end) {
      throw _failure(CalendarFailureCode.validation);
    }
  }
  final inherited = master.source.entries
      .whereType<IcalendarSyntaxProperty>()
      .map((field) => jsonEncode(_invAddProperty(field)))
      .toList();
  for (final entry in added.source.entries) {
    if (entry is! IcalendarSyntaxProperty) {
      throw _failure(CalendarFailureCode.validation);
    }
    if ({
      'UID',
      'DTSTAMP',
      'SEQUENCE',
      'DTSTART',
      'DTEND',
      'DURATION',
    }.contains(entry.canonicalName)) {
      continue;
    }
    if (!inherited.remove(jsonEncode(_invAddProperty(entry)))) {
      throw _failure(CalendarFailureCode.validation);
    }
  }
}

CalendarEventContent _invAddAppend(
  CalendarEventContent content,
  CalendarEventTiming original,
  RecurrenceWorkBudget work,
) => _eventReplacementValue(() {
  final recurrence = content.recurrence;
  if (recurrence == null ||
      recurrence.exclusions.any(
        (value) => _invTargetKey(value) == _invTargetKey(original),
      ) ||
      eventSchedulingMember(content, original, sharedWorkBudget: work)) {
    throw _failure(CalendarFailureCode.dependencyConflict);
  }
  return validateEventContent(
    content.copyWith(
      recurrence: recurrence.copyWith(
        inclusions: [...recurrence.inclusions, original],
      ),
    ),
    sharedWorkBudget: work,
  );
});

String _invAddDigest(
  String uid,
  CalendarEventContent content,
  CalendarEventProtocolState protocol,
) => _invitationHash([
  eventImportBaseline(uid, content, null, protocol).canonicalValue,
]);

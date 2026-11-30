part of 'calendar_module.dart';

const _counterMaxBytes = 32768;
const _counterExpiry = Duration(days: 7);
const _counterRetention = Duration(days: 30);

typedef _CounterBasis = ({
  _Event event,
  CalendarSchedulingMeetingRecord meeting,
  CalendarSchedulingPublicationRecord publication,
  _SchedulingCheckpoint checkpoint,
  IcalendarSchedulingMessage published,
  CalendarEventTiming? original,
});

IcalendarSchedulingMessage _counterParse(
  List<int> bytes,
  IcalendarSchedulingMethod method, {
  bool allowInstance = false,
}) {
  if (bytes.length > _counterMaxBytes) {
    throw _failure(CalendarFailureCode.limitExceeded);
  }
  final message = _schedulingValue(
    () => parseIcalendarSchedulingMessage(
      bytes,
      syntaxLimits: const IcalendarSyntaxLimits(maxBytes: _counterMaxBytes),
    ),
  );
  if (message.method != method ||
      message.events.length != 1 ||
      message.events.single.isThisAndFuture ||
      !allowInstance && message.events.single.isOverride ||
      message.events.single.recurrence != null) {
    throw _failure(CalendarFailureCode.validation);
  }
  return message;
}

IcalendarSyntaxProperty? _counterOriginalProperty(
  IcalendarSchedulingEvent component,
) => component.source.entries
    .whereType<IcalendarSyntaxProperty>()
    .where((property) => property.canonicalName == 'RECURRENCE-ID')
    .singleOrNull;

CalendarEventTiming _counterTiming(IcalendarSchedulingEvent source) {
  final date = source.startDate;
  final start = source.startTime;
  if (date == null && start == null) {
    throw _failure(CalendarFailureCode.validation);
  }
  final duration = source.duration;
  return CalendarEventTiming(
    kind: date != null
        ? CalendarEventTimeKind.date
        : start!.zoneId == null
        ? CalendarEventTimeKind.utc
        : CalendarEventTimeKind.zoned,
    start: date != null ? eventDate(date) : eventCivil(start!.civil),
    zoneId: start?.zoneId,
    end: source.endDate != null
        ? eventDate(source.endDate!)
        : source.endTime != null
        ? eventCivil(source.endTime!.civil)
        : null,
    duration: duration == null
        ? null
        : CalendarEventDuration(
            weeks: duration.weeks,
            days: duration.days,
            hours: duration.hours,
            minutes: duration.minutes,
            seconds: duration.seconds,
            microsecond: duration.microsecond,
          ),
  );
}

void _counterCheckSource(
  IcalendarSchedulingMessage input,
  _CounterBasis basis,
  String attendee,
) {
  final published = basis.published.events.single;
  final proposed = input.events.single;
  if (input.uid != basis.publication.protocolUid ||
      proposed.participants.organizer?.address !=
          basis.meeting.organizerAddress ||
      !published.participants.attendees.any(
        (p) =>
            p.address == attendee &&
            p.sentBy == null &&
            p.delegatedFrom.isEmpty &&
            p.delegatedTo.isEmpty &&
            p.participationStatus != 'DELEGATED',
      )) {
    throw _failure(CalendarFailureCode.accessDenied);
  }
  if (!_replySamePoint(_replyOriginal(proposed), basis.original) ||
      (proposed.sequence ?? 0) != (published.sequence ?? 0) ||
      proposed.participants.organizer?.sentBy != null ||
      proposed.participants.attendees.any(
        (p) =>
            basis.original != null && p.address != attendee ||
            p.sentBy != null ||
            p.delegatedFrom.isNotEmpty ||
            p.delegatedTo.isNotEmpty ||
            p.participationStatus == 'DELEGATED',
      )) {
    throw _failure(CalendarFailureCode.validation);
  }
  final timing = _counterTiming(proposed);
  final currentTiming = basis.original == null
      ? basis.checkpoint.outgoing.content.timing
      : _counterTiming(published);
  if (timing.kind != currentTiming.kind ||
      timing.zoneId != currentTiming.zoneId ||
      jsonEncode(timing.toJson()) == jsonEncode(currentTiming.toJson())) {
    throw _failure(CalendarFailureCode.validation);
  }
  _schedulingValue(() => validateEventTiming(timing));
  final fields = published.source.entries
      .whereType<IcalendarSyntaxProperty>()
      .toList();
  for (final entry in proposed.source.entries) {
    if (entry is! IcalendarSyntaxProperty) {
      throw _failure(CalendarFailureCode.validation);
    }
    if (const {
      'UID',
      'DTSTAMP',
      'SEQUENCE',
      'DTSTART',
      'DTEND',
      'DURATION',
      'RECURRENCE-ID',
      'COMMENT',
    }.contains(entry.canonicalName)) {
      continue;
    }
    final participant =
        entry.canonicalName == 'ATTENDEE' || entry.canonicalName == 'ORGANIZER';
    final index = fields.indexWhere((current) {
      if (!participant) {
        return jsonEncode(_invAddProperty(current)) ==
            jsonEncode(_invAddProperty(entry));
      }
      return current.canonicalName == entry.canonicalName &&
          current.value == entry.value &&
          entry.parameters.every(
            (claim) => current.parameters.any(
              (actual) =>
                  actual.canonicalName == claim.canonicalName &&
                  jsonEncode(actual.values) == jsonEncode(claim.values),
            ),
          );
    });
    if (index == -1) {
      throw _failure(CalendarFailureCode.validation);
    }
    fields.removeAt(index);
  }
}

String _counterDeclinePayload(
  _CounterBasis basis,
  String attendee,
  DateTime stamp,
) => _schedulingValue(() {
  final published = basis.published.events.single;
  final event = IcalendarSyntaxComponent('VEVENT', [
    IcalendarSyntaxProperty(
      'UID',
      encodeIcalendarText(basis.publication.protocolUid),
    ),
    IcalendarSyntaxProperty('DTSTAMP', EventComponentWriter().utc(stamp)),
    IcalendarSyntaxProperty('SEQUENCE', (published.sequence ?? 0).toString()),
    IcalendarSyntaxProperty('ORGANIZER', basis.meeting.organizerAddress),
    IcalendarSyntaxProperty('ATTENDEE', attendee),
    ?_counterOriginalProperty(published),
  ]);
  final document = IcalendarSyntaxDocument([
    IcalendarSyntaxComponent('VCALENDAR', [
      IcalendarSyntaxProperty('VERSION', '2.0'),
      IcalendarSyntaxProperty(
        'PRODID',
        '-//Serverpod Calendar//Decline Counter//EN',
      ),
      IcalendarSyntaxProperty('METHOD', 'DECLINECOUNTER'),
      ..._refreshZones(basis.published, event),
      event,
    ]),
  ]);
  final bytes = serializeIcalendarSyntax(
    document,
    limits: const IcalendarSyntaxLimits(maxBytes: _counterMaxBytes),
  );
  _counterParse(
    bytes,
    IcalendarSchedulingMethod.declineCounter,
    allowInstance: basis.original != null,
  );
  return utf8.decode(bytes);
});

import 'dart:convert';

import 'package:serverpod_calendar_core/serverpod_calendar_core.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';
import 'package:test/test.dart';

import 'support/scheduling_fixtures.dart' show rejects;

const _date = 'DTSTART;VALUE=DATE:20300101';
const _rule = 'RRULE:FREQ=DAILY;COUNT=5';
const _original = 'RECURRENCE-ID;VALUE=DATE:20300102';
const _moved = 'DTSTART;VALUE=DATE:20300110';

IcalendarSchedulingMessage _published({
  String masterStart = _date,
  List<String> recurrence = const [_rule, 'EXDATE;VALUE=DATE:20300104'],
  String original = _original,
  String moved = _moved,
  String? oldSequence = '7',
  List<String> masterExtras = const [],
  List<String> instanceExtras = const [],
  List<String>? sibling,
  List<String> zones = const [],
  bool includeMaster = true,
  String method = 'REQUEST',
}) {
  List<String> event(List<String> fields) => [
    'BEGIN:VEVENT',
    'UID:synthetic-projection',
    'DTSTAMP:20270101T000000Z',
    'SUMMARY;LANGUAGE=en:Synthetic invitation',
    'ORGANIZER;CN=Organizer:mailto:organizer@example.invalid',
    'ATTENDEE;CN=Recipient;RSVP=TRUE:mailto:recipient@example.invalid',
    ...fields,
    'END:VEVENT',
  ];
  return parseIcalendarSchedulingMessage(
    utf8.encode(
      [
        'BEGIN:VCALENDAR',
        'VERSION:2.0',
        'PRODID:-//Synthetic projection//EN',
        'METHOD:$method',
        ...zones,
        if (includeMaster)
          ...event([
            masterStart,
            'SEQUENCE:41',
            ...recurrence,
            ...masterExtras,
          ]),
        ...event([
          original,
          moved,
          if (oldSequence != null) 'SEQUENCE:$oldSequence',
          ...instanceExtras,
        ]),
        if (sibling != null) ...event(sibling),
        'END:VCALENDAR',
        '',
      ].join('\r\n'),
    ),
  );
}

CalendarDate _day(int day) => CalendarDate(year: 2030, month: 1, day: day);
DateEventSpan get _dateReplacement =>
    DateEventSpan(start: _day(12), end: _day(14));

IcalendarDetachedTimingProjection _project(
  IcalendarSchedulingMessage message, {
  Object? original,
  Object? replacement,
  int sequence = 8,
  DateTime? stamp,
  RecurrenceWorkBudget? budget,
  IcalendarComponentLimits limits = const IcalendarComponentLimits(),
  IcalendarSyntaxLimits syntaxLimits = const IcalendarSyntaxLimits(),
}) => projectIcalendarDetachedTimingRequest(
  published: message,
  originalStart: original ?? _day(2),
  replacement: replacement ?? _dateReplacement,
  sequence: sequence,
  stamp: stamp ?? DateTime.utc(2027, 1, 1),
  sharedWorkBudget: budget,
  limits: limits,
  syntaxLimits: syntaxLimits,
);

void main() {
  test('DATE changes one moved original and preserves all other entries', () {
    final published = _published(
      sibling: [
        'RECURRENCE-ID;VALUE=DATE:20300103',
        'DTSTART;VALUE=DATE:20300106',
        'SEQUENCE:19',
      ],
      instanceExtras: [
        'DESCRIPTION;LANGUAGE=en:Preserved text',
        'DURATION:P1D',
      ],
    );
    final preserved = published.events[1].source.entries
        .whereType<IcalendarSyntaxProperty>()
        .where(
          (p) => !{
            'DTSTART',
            'DTEND',
            'DURATION',
            'DTSTAMP',
            'SEQUENCE',
          }.contains(p.canonicalName),
        );
    final result = _project(published);
    final detached = result.detached.events.single;
    expect(detached.originalDate, _day(2));
    expect(detached.dateSpan, _dateReplacement);
    expect(detached.sequence, 8);
    expect(detached.stamp, DateTime.utc(2027, 1, 1));
    expect(detached.source.entries, containsAllInOrder(preserved));
    expect(result.complete.events[0].source, same(published.events[0].source));
    expect(result.complete.events[2].source, same(published.events[2].source));
    expect(result.complete.events[1].source, same(detached.source));
    expect(result.complete.events.map((e) => e.sequence), [41, 8, 19]);
    expect(published.events[1].startDate, _day(10));
    for (final value in [result.complete, result.detached]) {
      final wire = serializeIcalendarSchedulingMessage(value);
      final roundTrip = parseIcalendarSchedulingMessage(wire);
      expect(serializeIcalendarSchedulingMessage(roundTrip), wire);
      expect(
        roundTrip.events.singleWhere((e) => e.originalDate == _day(2)).dateSpan,
        _dateReplacement,
      );
    }
  });

  for (final zone in [null, 'Europe/Stockholm']) {
    test(
      'timed ${zone ?? 'UTC'} preserves RDATE PERIOD, original and nominal duration',
      () {
        String time(int day, int hour) =>
            '203001${day.toString().padLeft(2, '0')}T'
            '${hour.toString().padLeft(2, '0')}0000${zone == null ? 'Z' : ''}';
        String property(String name, String value) =>
            zone == null ? '$name:$value' : '$name;TZID=$zone:$value';
        String zoneBody(String name) => utf8
            .decode(
              serializeIcalendarSyntax(
                IcalendarSyntaxDocument([createIcalendarTimeZone(name)]),
              ),
            )
            .trimRight();
        final published = _published(
          masterStart: property('DTSTART', time(1, 9)),
          recurrence: [
            _rule,
            property('RDATE;VALUE=PERIOD', '${time(6, 9)}/PT2H'),
            property('EXDATE', time(4, 9)),
          ],
          original: property('RECURRENCE-ID', time(6, 9)),
          moved: property('DTSTART', time(10, 11)),
          oldSequence: null,
          zones: [zoneBody('Etc/UTC'), if (zone != null) zoneBody(zone)],
        );
        final original = parseIcalendarDateTime(time(6, 9), zoneId: zone);
        final replacement = TimedEventSpan(
          start: parseIcalendarDateTime(time(12, 14), zoneId: zone),
          duration: CalendarDuration(days: 1, hours: 2),
        );
        final result = _project(
          published,
          original: original,
          replacement: replacement,
          sequence: 1,
        );
        final candidate = result.detached.events.single;
        expect(candidate.originalTime, original);
        expect(candidate.timedSpan, replacement);
        expect(candidate.duration, CalendarDuration(days: 1, hours: 2));
        expect(candidate.sequence, 1);
        expect(result.detached.timeZones.keys, zone == null ? isEmpty : [zone]);
        if (zone != null) {
          expect(
            result.detached.timeZones[zone]!.source,
            same(published.timeZones[zone]!.source),
          );
        }
        expect(result.complete.timeZones.keys, published.timeZones.keys);
        expect(
          result.complete.events.first.source,
          same(published.events.first.source),
        );
        expect(
          () => _project(
            published,
            original: original,
            replacement: replacement,
            sequence: 0,
          ),
          rejects(IcalendarComponentError.invalidValue),
        );
        expect(
          () => _project(
            published,
            original: original,
            replacement: TimedEventSpan(
              start: parseIcalendarDateTime(
                '20300112T140000',
                zoneId: 'Etc/UTC',
              ),
              duration: CalendarDuration(hours: 1),
            ),
          ),
          rejects(IcalendarComponentError.invalidValue),
        );
      },
    );
  }

  test('missing, generated, excluded, cancelled, RANGE and ambiguous sources reject', () {
    const range = 'RECURRENCE-ID;VALUE=DATE;RANGE=THISANDFUTURE:20300102';
    for (final source in [
      () => _published(includeMaster: false),
      () => _published(recurrence: []),
      () => _published(recurrence: [_rule, 'EXDATE;VALUE=DATE:20300102']),
      () => _published(masterExtras: ['STATUS:CANCELLED']),
      () => _published(instanceExtras: ['STATUS:CANCELLED']),
      () => _published(original: range),
      () => _published(sibling: [range, 'DTSTART;VALUE=DATE:20300111']),
      () => _published(method: 'COUNTER', includeMaster: false),
      () => _published(
        sibling: [
          'RECURRENCE-ID;VALUE=DATE:20300203',
          'DTSTART;VALUE=DATE:20300206',
        ],
      ),
    ]) {
      expect(
        () => _project(source()),
        rejects(IcalendarComponentError.invalidValue),
      );
    }
    expect(
      () => _project(_published(), original: _day(3)),
      rejects(IcalendarComponentError.invalidValue),
    );
  });

  test('an unrelated valid RANGE remains untouched', () {
    final published = _published(
      sibling: [
        'RECURRENCE-ID;VALUE=DATE;RANGE=THISANDFUTURE:20300103',
        'DTSTART;VALUE=DATE:20300106',
        'SEQUENCE:19',
      ],
    );
    final result = _project(published);
    expect(result.detached.events.single.isThisAndFuture, isFalse);
    expect(
      result.complete.events.last.source,
      same(published.events.last.source),
    );
  });

  test('the exclusive calendar boundary is valid for an explicit end', () {
    final replacement = DateEventSpan(
      start: CalendarDate(year: 2099, month: 12, day: 31),
      end: const CalendarDate.exclusiveEnd(),
    );
    final result = _project(
      _published(),
      replacement: replacement,
      sequence: 2147483647,
    );
    expect(result.detached.events.single.dateSpan, replacement);
    expect(result.detached.events.single.sequence, 2147483647);
    expect(
      () => _project(result.complete, sequence: 2147483647),
      rejects(IcalendarComponentError.invalidValue),
    );
  });

  test('new version, explicit span and aggregate work are bounded', () {
    final published = _published();
    for (final sequence in [7, 2147483648]) {
      expect(
        () => _project(published, sequence: sequence),
        rejects(IcalendarComponentError.invalidValue),
      );
    }
    for (final stamp in [
      DateTime.utc(2026),
      DateTime.utc(2027, 1, 1, 0, 0, 0, 1),
      DateTime(2027, 1, 1),
    ]) {
      expect(
        () => _project(published, stamp: stamp),
        rejects(IcalendarComponentError.invalidValue),
      );
    }
    expect(
      () => _project(published, replacement: DateEventSpan(start: _day(10))),
      rejects(IcalendarComponentError.invalidValue),
    );
    expect(
      () => _project(published, budget: RecurrenceWorkBudget(maxWork: 1)),
      rejects(IcalendarComponentError.limitExceeded),
    );
    expect(
      () => _project(
        published,
        limits: const IcalendarComponentLimits(maxEvents: 1),
      ),
      rejects(IcalendarComponentError.limitExceeded),
    );
    expect(
      () => _project(
        published,
        syntaxLimits: const IcalendarSyntaxLimits(maxBytes: 160),
      ),
      throwsA(
        isA<IcalendarSyntaxException>().having(
          (e) => e.kind,
          'kind',
          IcalendarSyntaxError.limitExceeded,
        ),
      ),
    );
  });
}

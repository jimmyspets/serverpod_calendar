import 'dart:convert';

import 'package:serverpod_calendar_core/serverpod_calendar_core.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';
import 'package:test/test.dart';

import 'support/scheduling_fixtures.dart' as fixture;

const _guest = 'mailto:guest@example.invalid';
const _sourceOrganizer = 'mailto:organizer@example.invalid';
final _replyStamp = DateTime.utc(2026, 10, 23, 10);
const _failure = TypeMatcher<ArgumentError>();

CalendarDate _day(int day) => CalendarDate(year: 2030, month: 1, day: day);

List<String> _claims({String guest = _guest}) => [
  fixture.uid,
  fixture.stamp,
  'ORGANIZER;CN=Organizer:$_sourceOrganizer',
  'ATTENDEE;CN=Guest:$guest',
  'ATTENDEE:mailto:another@example.invalid',
];

List<String> _dateMaster({
  String? rule = 'FREQ=DAILY;COUNT=5',
  List<String> extra = const [],
}) => [
  ..._claims(),
  'DTSTART;VALUE=DATE:20300101',
  'SUMMARY:Retained text',
  'SEQUENCE:9',
  if (rule != null) 'RRULE:$rule',
  ...extra,
];

List<String> _dateOverride(
  int original, {
  int? sequence,
  bool range = false,
  bool cancel = false,
  String guest = _guest,
  int moved = 15,
}) => [
  ..._claims(guest: guest),
  'RECURRENCE-ID;VALUE=DATE${range ? ';RANGE=THISANDFUTURE' : ''}:203001${original.toString().padLeft(2, '0')}',
  if (cancel)
    'STATUS:CANCELLED'
  else ...[
    'DTSTART;VALUE=DATE:203001${moved.toString().padLeft(2, '0')}',
    'SUMMARY:Moved original',
  ],
  if (sequence != null) 'SEQUENCE:$sequence',
];

IcalendarSchedulingMessage _packet(
  List<String> fields, {
  bool cancel = false,
  List<String> zones = const [],
}) => fixture.load(
  fixture.message(cancel ? 'CANCEL' : 'REQUEST', fields, zones: zones),
);

IcalendarOccurrenceReplyBatch _project(
  IcalendarSchedulingMessage request, {
  Object? first,
  Object? last,
  List<IcalendarSchedulingMessage> notices = const [],
  List<IcalendarSchedulingMessage> active = const [],
  RecurrenceWorkBudget? work,
  int maxBytes = 262144,
  int maxReplyBytes = 32768,
  int maxNotices = 64,
  int maxComponents = 1000,
  int maxZones = 32,
  DateTime? stamp,
}) => projectIcalendarOccurrenceReplyBatch(
  request: request,
  firstOriginal: first ?? _day(2),
  lastOriginal: last ?? _day(5),
  attendee: _guest,
  choice: IcalendarOccurrenceReplyChoice.tentative,
  stamp: stamp ?? _replyStamp,
  notices: notices,
  activeRangeCancellations: active,
  maxBytes: maxBytes,
  maxReplyBytes: maxReplyBytes,
  maxNotices: maxNotices,
  maxComponents: maxComponents,
  maxZones: maxZones,
  sharedWorkBudget: work,
);

void main() {
  test('DATE uses exact originals, independent versions and minimal bytes', () {
    final master = _packet(_dateMaster(extra: ['EXDATE;VALUE=DATE:20300103']));
    final single = _packet(_dateOverride(2));
    final range = _packet(_dateOverride(4, range: true, sequence: 0));
    final result = _project(master, notices: [range, single]);
    expect(result.sources.map((s) => s.originalStart), [
      _day(2),
      _day(4),
      _day(5),
    ]);
    expect(result.sources.map((s) => s.component.originalStart), [
      _day(2),
      _day(4),
      _day(4),
    ]);
    expect(result.message.events.map((e) => e.sequence), [null, 0, 0]);
    expect(
      result.message.events.map((e) => e.stamp),
      everyElement(_replyStamp),
    );
    expect(result.sources[0].component.startDate, _day(15));
    expect(result.bytes, _project(master, notices: [single, range]).bytes);
    expect(
      utf8.decode(result.bytes),
      [
        'BEGIN:VCALENDAR',
        'VERSION:2.0',
        'PRODID:-//Serverpod calendar attendee response//EN',
        'METHOD:REPLY',
        for (final day in [2, 4, 5]) ...[
          'BEGIN:VEVENT',
          fixture.uid,
          'DTSTAMP:20261023T100000Z',
          'RECURRENCE-ID;VALUE=DATE:2030010$day',
          if (day != 2) 'SEQUENCE:0',
          'ORGANIZER:$_sourceOrganizer',
          'ATTENDEE;PARTSTAT=TENTATIVE:$_guest',
          'END:VEVENT',
        ],
        'END:VCALENDAR',
        '',
      ].join('\r\n'),
    );
    expect(() => result.sources.clear(), throwsUnsupportedError);
    expect(() => result.bytes[0] = 0, throwsUnsupportedError);
  });

  test(
    'complete bundle preserves its controlling raw component after moves',
    () {
      final bundle = fixture.load(
        fixture.multiple('REQUEST', [
          _dateMaster(),
          _dateOverride(3, sequence: 1, range: true),
          _dateOverride(4, sequence: 0, moved: 20),
        ]),
      );
      final result = _project(bundle);
      expect(result.message.events.map((e) => e.sequence), [9, 1, 0, 1]);
      expect(result.sources.map((s) => s.component.originalStart), [
        null,
        _day(3),
        _day(4),
        _day(3),
      ]);
      expect(result.sources.every((s) => s.message.events.length == 3), isTrue);
      expect(
        () => _project(bundle, notices: [_packet(_dateOverride(5))]),
        throwsA(_failure),
      );
    },
  );

  test('same-anchor single wins, then a later original uses the range', () {
    final master = _packet(_dateMaster());
    final single = _packet(_dateOverride(3, sequence: 0, moved: 20));
    final range = _packet(_dateOverride(3, sequence: 7, range: true));
    final result = _project(master, first: _day(3), notices: [range, single]);
    expect(result.message.events.map((event) => event.sequence), [0, 7, 7]);
    expect(result.sources.map((source) => source.component.isThisAndFuture), [
      false,
      true,
      true,
    ]);
  });

  test('UTC includes explicit PERIOD additions after an UNTIL rule', () {
    TimedValue original(int day) =>
        TimedValue.utc(DateTime.utc(2030, 1, day, 9));
    final request = _packet([
      ..._claims(),
      'DTSTART:20300101T090000Z',
      'SUMMARY:UTC invitation',
      'RRULE:FREQ=DAILY;UNTIL=20300103T090000Z',
      'EXDATE:20300103T090000Z',
      'RDATE;VALUE=PERIOD:20300105T090000Z/PT2H',
    ]);
    final result = _project(request, first: original(2), last: original(5));
    expect(result.message.events.map((e) => e.originalTime), [
      original(2),
      original(5),
    ]);
    expect(result.message.events.map((e) => e.sequence), [null, null]);
    expect(
      () => _project(request, first: original(1), last: original(2)),
      throwsA(_failure),
    );
  });

  test('named-zone identity stays civil across a DST gap with one zone', () {
    const zone = 'Europe/Stockholm';
    TimedValue original(int day, {String zoneId = zone}) => TimedValue.zoned(
      CivilDateTime(
        date: CalendarDate(year: 2030, month: 3, day: day),
        hour: 2,
        minute: 30,
      ),
      zoneId: zoneId,
    );
    final vtimezone = utf8
        .decode(
          serializeIcalendarSyntax(
            IcalendarSyntaxDocument([createIcalendarTimeZone(zone)]),
          ),
        )
        .trimRight();
    final request = _packet(
      [
        ..._claims(),
        'DTSTART;TZID=$zone:20300329T023000',
        'SUMMARY:Zoned invitation',
        'RRULE:FREQ=DAILY;COUNT=4',
      ],
      zones: [vtimezone],
    );
    final result = _project(
      request,
      first: original(30),
      last: TimedValue.zoned(
        CivilDateTime(
          date: CalendarDate(year: 2030, month: 4, day: 2),
          hour: 2,
          minute: 30,
        ),
        zoneId: zone,
      ),
    );
    expect(result.message.timeZones.keys, [zone]);
    expect(
      result.message.events.map(
        (event) => event.originalTime!.civil.date.toString(),
      ),
      ['2030-03-30', '2030-04-01', '2030-04-02'],
    );
    expect(
      () => _project(
        request,
        first: original(30, zoneId: 'Europe/Berlin'),
        last: result.sources.last.originalStart,
      ),
      throwsA(_failure),
    );
    expect(
      () => _project(
        request,
        first: original(30),
        last: result.sources.last.originalStart,
        maxZones: 0,
      ),
      throwsA(isA<RecurrenceLimitException>()),
    );
  });

  test('an active cutoff or cancelled member blocks the entire result', () {
    final master = _packet(_dateMaster());
    final currentRange = _packet(_dateOverride(3, sequence: 8, range: true));
    final cutoff = _packet(
      _dateOverride(3, sequence: 2, range: true, cancel: true),
      cancel: true,
    );
    final laterSingle = _packet(_dateOverride(4, sequence: 11));
    expect(
      () => _project(
        master,
        notices: [currentRange, laterSingle],
        active: [cutoff],
      ),
      throwsA(_failure),
    );
    final singleCancel = _packet(
      _dateOverride(3, sequence: 2, cancel: true),
      cancel: true,
    );
    expect(
      () => _project(master, notices: [singleCancel, laterSingle]),
      throwsA(_failure),
    );
    expect(
      _project(master, notices: [currentRange, laterSingle]).message.events,
      hasLength(4),
    );
    // Eligibility relies on the caller presenting the active cutoff, even when
    // a newer REQUEST has the same anchor. A cutoff in the ordinary list rejects.
    expect(() => _project(master, notices: [cutoff]), throwsA(_failure));
    final earlierCancel = _packet(
      _dateOverride(
        1,
        sequence: 2,
        cancel: true,
      ).where((line) => !line.contains('another@example.invalid')).toList(),
      cancel: true,
    );
    expect(_project(master, notices: [earlierCancel]).sources, hasLength(4));
  });

  test('validates every source, including unrelated prefix packets', () {
    final master = _packet(_dateMaster());
    final valid = _packet(_dateOverride(1, sequence: 4));
    final wrongUid = _packet([
      ..._dateOverride(
        1,
        sequence: 4,
      ).where((field) => !field.startsWith('UID:')),
      'UID:unrelated',
    ]);
    final rosterChange = _packet([
      ..._dateOverride(
        1,
        sequence: 4,
      ).where((field) => !field.contains('another@example.invalid')),
      'ATTENDEE:mailto:unknown@example.invalid',
    ]);
    final nonmember = _packet(_dateOverride(7, sequence: 4));
    for (final invalid in [wrongUid, rosterChange, nonmember]) {
      expect(() => _project(master, notices: [invalid]), throwsA(_failure));
    }
    expect(() => _project(master, notices: [valid, valid]), throwsA(_failure));
  });

  test('requires actual exhaustion and exact ordered endpoints', () {
    final master = _packet(_dateMaster());
    expect(() => _project(master, last: _day(4)), throwsA(_failure));
    expect(() => _project(master, first: _day(5)), throwsA(_failure));
    expect(() => _project(master, last: _day(6)), throwsA(_failure));
    expect(
      () => _project(_packet(_dateMaster(rule: 'FREQ=DAILY'))),
      throwsA(_failure),
    );
    final horizon = _packet([
      ..._claims(),
      'DTSTART;VALUE=DATE:20991230',
      'SUMMARY:Incomplete COUNT',
      'RRULE:FREQ=DAILY;COUNT=3',
    ]);
    expect(
      () => _project(
        horizon,
        first: CalendarDate(year: 2099, month: 12, day: 30),
        last: CalendarDate(year: 2099, month: 12, day: 31),
      ),
      throwsA(_failure),
    );
  });

  test(
    'explicit finite dates without RRULE prove membership and terminal end',
    () {
      final master = _packet(
        _dateMaster(rule: null, extra: ['RDATE;VALUE=DATE:20300102,20300105']),
      );
      expect(_project(master).sources.map((s) => s.originalStart), [
        _day(2),
        _day(5),
      ]);
    },
  );

  test(
    'component, packet, notice, target and shared-work bounds fail closed',
    () {
      final request = _packet(_dateMaster());
      final notice = _packet(_dateOverride(2, sequence: 2));
      for (final call in <void Function()>[
        () => _project(request, notices: [notice], maxNotices: 0),
        () => _project(request, notices: [notice], maxComponents: 3),
        () => _project(request, notices: [notice], maxBytes: 490),
        () => _project(request, work: RecurrenceWorkBudget(maxWork: 2)),
      ]) {
        expect(call, throwsA(isA<RecurrenceLimitException>()));
      }
      final full = RecurrenceWorkBudget(maxWork: 200000);
      expect(
        _project(request, notices: [notice], work: full).sources,
        hasLength(4),
      );
      final short = RecurrenceWorkBudget(maxWork: full.used - 1);
      expect(
        () => _project(request, notices: [notice], work: short),
        throwsA(isA<RecurrenceLimitException>()),
      );
      expect(short.remaining, 0);
      expect(
        () => _project(request, maxReplyBytes: 128),
        throwsA(isA<IcalendarSyntaxException>()),
      );
      expect(
        () => _project(request, stamp: DateTime.utc(2026, 10, 23, 0, 0, 0, 1)),
        throwsA(_failure),
      );
      final many = _packet(_dateMaster(rule: 'FREQ=DAILY;COUNT=65'));
      final last = CalendarDate(year: 2030, month: 3, day: 6);
      expect(_project(many, last: last).sources, hasLength(64));
      expect(
        () => _project(many, first: _day(1), last: last),
        throwsA(isA<RecurrenceLimitException>()),
      );
    },
  );
}

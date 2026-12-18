@TestOn('vm')
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:serverpod_calendar_core/serverpod_calendar_core.dart';
import 'package:test/test.dart';
// The generator and comparator intentionally use the pinned TZF format.
// ignore: implementation_imports
import 'package:timezone/src/tzdb.dart' show tzdbSerialize;
import 'package:timezone/timezone.dart' as tz;

import '../tool/compare_timezone_artifacts.dart';

const _start = -172800000;
const _end = 4102617600000;
const _change = 1893456000000;

tz.Location _zone(
  String name,
  List<tz.TimeZone> values, {
  int change = _change,
  int end = _end,
}) => tz.Location(name, [_start, change, end], [0, 1, 1], values);

tz.TimeZone _offset(int hours, {bool daylight = false, String label = 'TST'}) =>
    tz.TimeZone(
      Duration(hours: hours),
      isDst: daylight,
      abbreviation: label,
    );

Uint8List _artifact(List<tz.Location> zones) {
  final database = tz.LocationDatabase();
  for (final zone in zones) {
    database.add(zone);
  }
  return Uint8List.fromList(tzdbSerialize(database));
}

Map<String, Object> _manifest(
  Uint8List bytes, {
  String release = '2026e',
  int profile = 2,
}) => {
  'timezone': {
    'package': '0.11.2',
    'variant': 'generated-bounded',
    'iana': release,
    'tzfSha256': sha256.convert(bytes).toString(),
    'profile': profile,
    'civilYearEnvelope': [1970, 2100],
    'endExclusive': true,
    'utcPadding': ['1969-12-30T00:00:00Z', '2100-01-03T00:00:00Z'],
  },
};

Map<String, Object> _compare(
  Uint8List current,
  Uint8List candidate, {
  List<String>? availabilityZones,
  List<Object?>? dateBookings,
  List<Object?>? zonedEvents,
  List<Object?>? taskTimings,
  List<Object?>? availabilityGeometry,
}) => compareTimezoneArtifacts(
  currentBytes: current,
  currentToolchain: _manifest(current),
  candidateBytes: candidate,
  candidateToolchain: _manifest(candidate, release: '2026f'),
  availabilityZones: availabilityZones,
  dateBookings: dateBookings,
  zonedEvents: zonedEvents,
  taskTimings: taskTimings,
  availabilityGeometry: availabilityGeometry,
);

void main() {
  test(
    'compares exact zone and alias keys, offset and daylight separately',
    () {
      final old = _artifact([
        _zone('Test/Primary', [_offset(1), _offset(2)]),
        _zone('Test/Alias', [_offset(1), _offset(2)]),
        _zone('Test/Daylight', [_offset(1), _offset(1)]),
        _zone('Test/label', [_offset(0), _offset(0)]),
      ]);
      final candidate = _artifact([
        _zone('Test/Primary', [_offset(1), _offset(2)], change: _change + 1000),
        _zone('Test/Alias', [_offset(1), _offset(3)]),
        _zone('Test/Daylight', [_offset(1), _offset(1, daylight: true)]),
        _zone('Test/Label', [_offset(0), _offset(0)]),
      ]);
      final report = _compare(old, candidate);
      expect(report['addedKeys'], ['Test/Label']);
      expect(report['removedKeys'], ['Test/label']);
      expect(report['offsetChangedKeys'], ['Test/Alias', 'Test/Primary']);
      expect(report['daylightChangedKeys'], ['Test/Daylight']);
      expect(report['currentUnknownCoverageKeys'], isEmpty);
      expect(report['candidateUnknownCoverageKeys'], isEmpty);
    },
  );

  test('normalizes redundant transitions and irrelevant labels', () {
    final old = _artifact([
      _zone('Test/Fixed', [_offset(0), _offset(0)]),
    ]);
    final candidate = _artifact([
      _zone('Test/Fixed', [
        _offset(0),
        _offset(0, label: 'NEW'),
      ], change: _change + 1000),
    ]);
    final report = _compare(old, candidate);
    expect(report['offsetChangedKeys'], isEmpty);
    expect(report['daylightChangedKeys'], isEmpty);
    expect(report['current'], isNot(report['candidate']));
  });

  test('preserves unknown coverage instead of treating it as offset zero', () {
    final old = _artifact([
      _zone('Test/Unknown', [_offset(0, label: '-00'), _offset(0)]),
      _zone('Test/Changed', [_offset(0), _offset(0)]),
    ]);
    final candidate = _artifact([
      _zone('Test/Unknown', [_offset(0, label: '-00'), _offset(0)]),
      _zone('Test/Changed', [_offset(0), _offset(0, label: '-00')]),
    ]);
    final report = _compare(old, candidate);
    expect(report['currentUnknownCoverageKeys'], ['Test/Unknown']);
    expect(report['candidateUnknownCoverageKeys'], [
      'Test/Changed',
      'Test/Unknown',
    ]);
    expect(report['offsetChangedKeys'], ['Test/Changed']);
  });

  test('rejects mismatched checksums and unsupported manifest profiles', () {
    final old = _artifact([
      _zone('Test/A', [_offset(1), _offset(1)]),
    ]);
    final candidate = _artifact([
      _zone('Test/A', [_offset(2), _offset(2)]),
    ]);
    Map<String, Object> compareWith(Object? manifest) =>
        compareTimezoneArtifacts(
          currentBytes: old,
          currentToolchain: _manifest(old),
          candidateBytes: candidate,
          candidateToolchain: manifest,
        );
    expect(() => compareWith(_manifest(old)), throwsFormatException);
    expect(
      () => compareWith(_manifest(candidate, profile: 3)),
      throwsFormatException,
    );
  });

  test('classifies requested availability zones by exact stored key', () {
    final old = _artifact([
      _zone('Test/Primary', [_offset(1), _offset(2)]),
      _zone('Test/Alias', [_offset(1), _offset(2)]),
      _zone('Test/Unknown', [_offset(1), _offset(2)]),
      _zone('Test/Removed', [_offset(1), _offset(2)]),
      _zone('Test/OldUnknown', [_offset(0, label: '-00'), _offset(2)]),
    ]);
    final candidate = _artifact([
      _zone('Test/Primary', [_offset(1), _offset(2)]),
      _zone('Test/Alias', [_offset(1), _offset(3, daylight: true)]),
      _zone('Test/Unknown', [_offset(1), _offset(0, label: '-00')]),
      _zone('Test/OldUnknown', [_offset(1), _offset(2)]),
    ]);
    expect(_compare(old, candidate), isNot(contains('availabilityZoneImpact')));
    final report = _compare(
      old,
      candidate,
      availabilityZones: [
        'Test/Unknown',
        'Test/Alias',
        'Test/Primary',
        'Test/Alias',
        'Test/Removed',
        'Test/alias',
        'Test/OldUnknown',
      ],
    );
    expect(report['availabilityZoneImpact'], {
      'Test/Alias': ['offsetChanged', 'daylightChanged'],
      'Test/OldUnknown': ['currentUnknown'],
      'Test/Primary': ['unchanged'],
      'Test/Removed': ['candidateMissing'],
      'Test/Unknown': ['candidateUnknown'],
      'Test/alias': ['currentMissing', 'candidateMissing'],
    });
    expect(
      () => _compare(old, candidate, availabilityZones: [' Test/Alias']),
      throwsFormatException,
    );
    expect(
      () => _compare(old, candidate, availabilityZones: ['Test/Alias\n']),
      throwsFormatException,
    );
    expect(
      () => _compare(
        old,
        candidate,
        availabilityZones: List.filled(1025, 'Test/Alias'),
      ),
      throwsFormatException,
    );
  });

  test(
    'compares DATE booking windows and preserves empty and blocked states',
    () {
      final old = _artifact([
        _zone('Test/Alias', [_offset(1), _offset(2)]),
        _zone('Test/Skipped', [_offset(0), _offset(0)]),
        _zone('Test/Removed', [_offset(0), _offset(0)]),
      ]);
      final candidate = _artifact([
        _zone('Test/Alias', [_offset(1), _offset(3)]),
        _zone('Test/Skipped', [
          _offset(-12),
          _offset(12),
        ], change: DateTime.utc(2030, 1, 3, 12).millisecondsSinceEpoch),
      ]);
      Map<String, String> booking(String zone) => {
        'zone': zone,
        'start': '20300103',
        'endExclusive': '20300104',
      };
      final report = _compare(
        old,
        candidate,
        dateBookings: [
          booking('Test/Alias'),
          booking('Test/Skipped'),
          booking('Test/Removed'),
        ],
      );
      final checks = report['dateBookingProjections']! as List;
      expect(checks[0], {
        'current': {
          'status': 'projected',
          'start': '2030-01-02T22:00:00.000Z',
          'endExclusive': '2030-01-03T22:00:00.000Z',
        },
        'candidate': {
          'status': 'projected',
          'start': '2030-01-02T21:00:00.000Z',
          'endExclusive': '2030-01-03T21:00:00.000Z',
        },
        'outcome': 'changed',
      });
      expect(checks[1]['candidate'], {'status': 'empty'});
      expect(checks[1]['outcome'], 'changed');
      expect(checks[2]['candidate'], {'status': 'missing'});
      expect(checks[2]['outcome'], 'blocked');
      expect(
        () => _compare(
          old,
          candidate,
          dateBookings: [
            {...booking('Test/Alias'), 'start': '20300230'},
          ],
        ),
        throwsFormatException,
      );
    },
  );

  test('compares zoned ends, nominal and elapsed durations, and points', () {
    final old = _artifact([
      _zone('Test/Alias', [_offset(1), _offset(1)]),
      _zone('Test/Removed', [_offset(1), _offset(1)]),
    ]);
    final candidate = _artifact([
      _zone('Test/Alias', [
        _offset(1),
        _offset(2),
      ], change: DateTime.utc(2030, 1, 3, 2).millisecondsSinceEpoch),
    ]);
    const start = {'zone': 'Test/Alias', 'start': '20300102T090000'};
    final report = _compare(
      old,
      candidate,
      zonedEvents: [
        {...start, 'endExclusive': '20300103T090000'},
        {
          ...start,
          'duration': {'days': 1},
        },
        {
          ...start,
          'duration': {'hours': 24},
        },
        {...start, 'start': '20300103T090000'},
        {...start, 'zone': 'Test/Removed'},
        {...start, 'endExclusive': '20300101T090000'},
      ],
    );
    final checks = report['zonedEventProjections']! as List;
    expect(checks[0]['current']['endExclusive'], '2030-01-03T08:00:00.000Z');
    expect(checks[0]['candidate']['endExclusive'], '2030-01-03T07:00:00.000Z');
    expect(checks[0]['outcome'], 'changed');
    expect(checks[1], checks[0]);
    expect(checks[2]['outcome'], 'unchanged');
    expect(checks[3]['candidate'], {
      'status': 'point',
      'start': '2030-01-03T07:00:00.000Z',
    });
    expect(checks[4]['outcome'], 'blocked');
    expect(checks[4]['candidate'], {'status': 'missing'});
    expect(checks[5]['outcome'], 'blocked');
    expect(checks[5]['candidate'], {'status': 'invalidBounds'});
    expect(
      () => _compare(
        old,
        candidate,
        zonedEvents: [
          {
            ...start,
            'endExclusive': '20300103T090000',
            'duration': {'days': 1},
          },
        ],
      ),
      throwsFormatException,
    );
  });

  test('projects DATE and zoned task milestones against paired artifacts', () {
    final old = _artifact([
      _zone('Test/Alias', [_offset(1), _offset(1)]),
      _zone('Test/Removed', [_offset(1), _offset(1)]),
    ]);
    final candidate = _artifact([
      _zone('Test/Alias', [
        _offset(1),
        _offset(2),
      ], change: DateTime.utc(2030, 1, 3, 2).millisecondsSinceEpoch),
    ]);
    const start = {'zone': 'Test/Alias', 'start': '20300102T090000'};
    final checks =
        _compare(
              old,
              candidate,
              taskTimings: [
                {
                  'start': '20300102',
                  'duration': {'days': 1},
                },
                {'due': '20300103'},
                {...start, 'due': '20300103T090000'},
                {
                  ...start,
                  'duration': {'days': 1},
                },
                {
                  ...start,
                  'duration': {'hours': 24},
                },
                {'zone': 'Test/Alias', 'due': '20300103T090000'},
                {...start, 'zone': 'Test/Removed'},
                {
                  ...start,
                  'start': '20991231T090000',
                  'duration': {'days': 1},
                },
              ],
            )['taskTimingProjections']!
            as List;
    expect(checks[0]['outcome'], 'unchanged');
    expect(checks[0]['candidate'], {
      'status': 'civil',
      'start': '2030-01-02',
      'due': '2030-01-03',
    });
    expect(checks[1]['candidate'], {'status': 'civil', 'due': '2030-01-03'});
    expect(checks[2]['current']['due'], '2030-01-03T08:00:00.000Z');
    expect(checks[2]['candidate']['due'], '2030-01-03T07:00:00.000Z');
    expect(checks[2]['outcome'], 'changed');
    expect(checks[3], checks[2]);
    expect(checks[4]['outcome'], 'unchanged');
    expect(checks[5]['candidate'], {
      'status': 'projected',
      'due': '2030-01-03T07:00:00.000Z',
    });
    expect(checks[6]['outcome'], 'blocked');
    expect(checks[6]['candidate'], {'status': 'missing'});
    expect(checks[7]['outcome'], 'blocked');
    expect(checks[7]['candidate'], {'status': 'invalidBounds'});
    expect(
      () => _compare(
        old,
        candidate,
        taskTimings: [
          {
            'start': '20300102',
            'duration': {'hours': 1},
          },
        ],
      ),
      throwsFormatException,
    );
    expect(
      () => _compare(
        old,
        candidate,
        zonedEvents: List.filled(64, start),
        taskTimings: [
          {'due': '20300103'},
        ],
      ),
      throwsFormatException,
    );
  });

  test('compares availability envelopes and non-recurring openings', () {
    final old = _artifact([
      _zone('Test/Changed', [_offset(1), _offset(1)]),
      _zone('Test/Removed', [_offset(1), _offset(1)]),
    ]);
    final candidate = _artifact([
      _zone('Test/Changed', [
        _offset(1),
        _offset(2),
      ], change: DateTime.utc(2030, 1, 3, 2).millisecondsSinceEpoch),
    ]);
    const zonedStart = {'local': '20300102T090000', 'zone': 'Test/Changed'};
    const zonedEnd = {'local': '20300103T090000', 'zone': 'Test/Changed'};
    const unbounded = {'kind': 'envelope'};
    final checks =
        _compare(
              old,
              candidate,
              availabilityGeometry: [
                unbounded,
                {'kind': 'envelope', 'endExclusive': zonedEnd},
                {
                  'kind': 'opening',
                  'start': zonedStart,
                  'endExclusive': zonedEnd,
                },
                {
                  'kind': 'opening',
                  'start': zonedStart,
                  'duration': {'days': 1},
                },
                {
                  'kind': 'opening',
                  'start': zonedStart,
                  'duration': {'hours': 24},
                },
                {
                  'kind': 'envelope',
                  'start': {'local': '20300103T073000'},
                  'endExclusive': zonedEnd,
                },
                {
                  'kind': 'envelope',
                  'start': {...zonedStart, 'zone': 'Test/Removed'},
                },
                {
                  'kind': 'opening',
                  'start': {'local': '20991231T000000'},
                  'duration': {'days': 1},
                },
                {
                  'kind': 'opening',
                  'start': {'local': '20991231T000000'},
                  'duration': {'days': 2},
                },
              ],
            )['availabilityGeometryProjections']!
            as List;
    expect(checks[0]['outcome'], 'unchanged');
    expect(checks[0]['candidate'], {'status': 'projected'});
    expect(checks[1]['candidate'], {
      'status': 'projected',
      'endExclusive': '2030-01-03T07:00:00.000Z',
    });
    expect(checks[2]['current']['endExclusive'], '2030-01-03T08:00:00.000Z');
    expect(checks[2]['outcome'], 'changed');
    expect(checks[3], checks[2]);
    expect(checks[4]['outcome'], 'unchanged');
    expect(checks[5]['outcome'], 'blocked');
    expect(checks[5]['candidate'], {'status': 'invalidBounds'});
    expect(checks[6]['candidate'], {'status': 'missing'});
    expect(checks[7]['candidate']['endExclusive'], '2100-01-01T00:00:00.000Z');
    expect(checks[8]['outcome'], 'blocked');
    expect(
      () => _compare(
        old,
        candidate,
        availabilityGeometry: [
          {'kind': 'opening', 'start': zonedStart},
        ],
      ),
      throwsFormatException,
    );
    expect(
      () => _compare(
        old,
        candidate,
        taskTimings: List.filled(64, {'due': '20300103'}),
        availabilityGeometry: [unbounded],
      ),
      throwsFormatException,
    );
  });

  test(
    'proves original membership with independent artifact gap and COUNT rules',
    () {
      final old = _artifact([
        _zone('Test/Changed', [_offset(1), _offset(1)]),
      ]);
      final candidate = _artifact([
        _zone('Test/Changed', [
          _offset(1),
          _offset(2),
        ], change: DateTime.utc(2030, 1, 3, 2).millisecondsSinceEpoch),
      ]);
      CivilDateTime local(int day, {int hour = 3}) => CivilDateTime(
        date: CalendarDate(year: 2030, month: 1, day: day),
        hour: hour,
        minute: 30,
      );
      Map<String, Object> compare(
        List<CivilDateTime> originals, {
        List<CivilDateTime> additions = const [],
        List<CivilDateTime> exclusions = const [],
        TimedRecurrenceRule? rule,
        Uint8List? next,
      }) => compareZonedRecurrenceMembership(
        currentBytes: old,
        currentToolchain: _manifest(old),
        candidateBytes: next ?? candidate,
        candidateToolchain: _manifest(next ?? candidate, release: '2026f'),
        zoneId: 'Test/Changed',
        start: local(2),
        originals: originals,
        additions: additions,
        exclusions: exclusions,
        rule:
            rule ??
            TimedRecurrenceRule(
              frequency: TimedRecurrenceFrequency.daily,
              count: 2,
            ),
      );
      List<Map> originalsIn(Map<String, Object> report, String side) =>
          ((report[side] as Map)['originals'] as List).cast<Map>();
      final report = compare([local(2), local(3), local(4)]);
      expect(report['outcome'], 'blocked');
      expect(originalsIn(report, 'current').map((item) => item['member']), [
        true,
        true,
        false,
      ]);
      final after = originalsIn(report, 'candidate');
      expect(after.map((item) => item['member']), [true, false, true]);
      expect(after[2]['instant'], '2030-01-04T01:30:00.000Z');
      expect(after[1], isNot(contains('instant')));

      final explicit = compare([local(3)], additions: [local(3)]);
      expect(explicit['outcome'], 'unchanged');
      expect(
        originalsIn(explicit, 'candidate').single['instant'],
        '2030-01-03T02:30:00.000Z',
      );
      final excluded = compare(
        [local(3)],
        additions: [local(3)],
        exclusions: [local(3)],
      );
      expect(originalsIn(excluded, 'current').single['member'], false);
      expect(originalsIn(excluded, 'candidate').single['member'], false);

      final moved = compare(
        [local(4)],
        rule: TimedRecurrenceRule(
          frequency: TimedRecurrenceFrequency.daily,
          count: 3,
        ),
      );
      expect(moved['outcome'], 'changed');
      expect(
        originalsIn(moved, 'current').single['instant'],
        '2030-01-04T02:30:00.000Z',
      );

      final missing = compare(
        [local(2)],
        next: _artifact([
          _zone('Test/Other', [_offset(1), _offset(1)]),
        ]),
      );
      expect(missing['candidate'], {'status': 'missing'});
      expect(missing['outcome'], 'blocked');

      final tooFar = CivilDateTime(
        date: CalendarDate(year: 2090, month: 1, day: 1),
        hour: 3,
        minute: 30,
      );
      final limited = compare(
        [tooFar],
        rule: TimedRecurrenceRule(frequency: TimedRecurrenceFrequency.minutely),
      );
      expect(limited['current'], {'status': 'workLimit'});
      expect(limited['candidate'], {'status': 'workLimit'});
      expect(limited['outcome'], 'blocked');
    },
  );

  test('projects inherited recurring spans with each artifact', () {
    final old = _artifact([
      _zone('Test/Changed', [_offset(1), _offset(1)]),
    ]);
    final next = _artifact([
      _zone('Test/Changed', [
        _offset(1),
        _offset(2),
      ], change: DateTime.utc(2030, 1, 3, 2).millisecondsSinceEpoch),
    ]);
    CivilDateTime local(int day, {int hour = 9}) => CivilDateTime(
      date: CalendarDate(year: 2030, month: 1, day: day),
      hour: hour,
      minute: 0,
    );
    Map geometry(ZonedRecurringMasterGeometry template) =>
        compareZonedRecurrenceMembership(
              currentBytes: old,
              currentToolchain: _manifest(old),
              candidateBytes: next,
              candidateToolchain: _manifest(next, release: '2026f'),
              zoneId: 'Test/Changed',
              start: local(2),
              originals: [local(4)],
              rule: TimedRecurrenceRule(
                frequency: TimedRecurrenceFrequency.daily,
                count: 3,
              ),
              masterGeometry: template,
            )['masterGeometry']!
            as Map;
    final nominal = geometry((
      endExclusive: null,
      duration: CalendarDuration(days: 1),
    ));
    final explicit = geometry((endExclusive: local(3), duration: null));
    expect(nominal['outcome'], 'changed');
    expect(explicit['outcome'], 'changed');
    expect(nominal['current'], explicit['current']);
    expect(
      nominal['candidate']['originals'][0]['endExclusive'],
      '2030-01-05T07:00:00.000Z',
    );
    expect(
      explicit['candidate']['originals'][0]['endExclusive'],
      '2030-01-05T06:00:00.000Z',
    );

    final point = geometry((endExclusive: null, duration: null));
    expect(point['candidate']['originals'][0], {
      'original': '2030-01-04T09:00:00',
      'start': '2030-01-04T07:00:00.000Z',
    });
    final invalid = geometry((endExclusive: local(2, hour: 8), duration: null));
    expect(invalid['outcome'], 'blocked');
    expect(invalid['candidate'], {'status': 'invalidBounds'});
  });

  test('uses the artifact for a future civil shift and its nominal end', () {
    final old = _artifact([
      _zone('Test/Changed', [_offset(1), _offset(1)]),
    ]);
    final next = _artifact([
      _zone('Test/Changed', [
        _offset(1),
        _offset(2),
      ], change: DateTime.utc(2030, 1, 3, 2).millisecondsSinceEpoch),
    ]);
    CivilDateTime local(int day, int hour) => CivilDateTime(
      date: CalendarDate(year: 2030, month: 1, day: day),
      hour: hour,
      minute: 0,
    );
    final anchor = local(2, 9);
    final original = local(3, 9);
    final comparison = compareZonedRecurrenceMembership(
      currentBytes: old,
      currentToolchain: _manifest(old),
      candidateBytes: next,
      candidateToolchain: _manifest(next, release: '2026f'),
      zoneId: 'Test/Changed',
      start: anchor,
      originals: [anchor, original],
      additions: [original],
      rule: TimedRecurrenceRule(
        frequency: TimedRecurrenceFrequency.daily,
        count: 2,
      ),
      masterGeometry: (endExclusive: null, duration: null),
      timingChanges: (
        singles: {},
        future: {
          anchor: (
            start: local(2, 10),
            endExclusive: null,
            duration: CalendarDuration(days: 1),
          ),
        },
        periods: {
          original: (
            start: original,
            endExclusive: null,
            duration: CalendarDuration(hours: 2),
          ),
        },
      ),
    );
    final geometry = comparison['effectiveGeometry']! as Map;
    expect(geometry['outcome'], 'changed');
    expect(
      geometry['current']['originals'][0]['endExclusive'],
      '2030-01-03T09:00:00.000Z',
    );
    expect(
      geometry['candidate']['originals'][0]['endExclusive'],
      '2030-01-03T08:00:00.000Z',
    );
    expect(geometry['candidate']['originals'][1], {
      'original': '2030-01-03T09:00:00',
      'start': '2030-01-03T08:00:00.000Z',
      'endExclusive': '2030-01-04T08:00:00.000Z',
    });
  });

  test('compares the complete zoned recurrence or reports a blocker', () {
    final old = _artifact([
      _zone('Test/Changed', [_offset(1), _offset(1)]),
    ]);
    final next = _artifact([
      _zone('Test/Changed', [
        _offset(1),
        _offset(2),
      ], change: DateTime.utc(2030, 1, 3, 2).millisecondsSinceEpoch),
    ]);
    final unknown = _artifact([
      _zone('Test/Changed', [_offset(1), _offset(0, label: '-00')]),
    ]);
    CivilDateTime local(int day) => CivilDateTime(
      date: CalendarDate(year: 2030, month: 1, day: day),
      hour: 3,
      minute: 30,
    );
    Map<String, Object> compare(
      Uint8List candidate, {
      List<CivilDateTime> retained = const [],
      int? count = 3,
    }) => compareRecurringEventHorizon(
      currentBytes: old,
      currentToolchain: _manifest(old),
      candidateBytes: candidate,
      candidateToolchain: _manifest(candidate, release: '2026f'),
      zoneId: 'Test/Changed',
      start: local(2),
      masterGeometry: (endExclusive: null, duration: null),
      rule: TimedRecurrenceRule(
        frequency: TimedRecurrenceFrequency.daily,
        count: count,
      ),
      retainedOriginals: retained,
    );
    final different = compare(next);
    expect(different['outcome'], 'changed');
    expect(different['removedOriginals'], 1);
    expect(different['addedOriginals'], 1);
    expect(different['changedSpans'], 1);
    expect((different['candidate'] as Map)['occurrences'], 3);
    final same = compare(old);
    expect(same['outcome'], 'unchanged');
    expect(same['current'], same['candidate']);
    final retained = compare(next, retained: [local(3)]);
    expect(retained['outcome'], 'blocked');
    expect(retained['candidate'], {'status': 'originalMissing'});
    expect(retained, isNot(contains('removedOriginals')));
    expect(compare(unknown)['candidate'], {'status': 'unknown'});
    final limited = compare(next, count: null);
    expect(limited['current'], {'status': 'workLimit'});
    expect(limited['candidate'], {'status': 'workLimit'});
    expect(limited, isNot(contains('addedOriginals')));
  });

  test('proves UTC recurring geometry independent of named-zone data', () {
    final old = _artifact([
      _zone('Test/Before', [_offset(1), _offset(1)]),
    ]);
    final next = _artifact([
      _zone('Test/After', [_offset(0, label: '-00'), _offset(2)]),
    ]);
    CivilDateTime local(int day) => CivilDateTime(
      date: CalendarDate(year: 2030, month: 1, day: day),
      hour: 9,
      minute: 0,
    );
    final anchor = local(2);
    final future = local(3);
    final explicit = local(5);
    final result = compareRecurringEventHorizon(
      currentBytes: old,
      currentToolchain: _manifest(old),
      candidateBytes: next,
      candidateToolchain: _manifest(next, release: '2026f'),
      zoneId: null,
      start: anchor,
      rule: TimedRecurrenceRule(
        frequency: TimedRecurrenceFrequency.daily,
        count: 3,
      ),
      masterGeometry: (endExclusive: local(3), duration: null),
      additions: [explicit],
      exclusions: [local(4)],
      retainedOriginals: [explicit],
      timingChanges: (
        singles: {},
        periods: {},
        future: {
          future: (
            start: local(4),
            endExclusive: null,
            duration: CalendarDuration(days: 1),
          ),
        },
      ),
    );
    expect(result['outcome'], 'unchanged');
    expect(result['current'], result['candidate']);
    expect((result['current'] as Map)['occurrences'], 3);
    expect(result['currentArtifact'], isNot(result['candidateArtifact']));
  });

  test(
    'preserves skipped DATE originals and compares effective civil spans',
    () {
      final old = _artifact([
        _zone('Test/Changed', [_offset(-10), _offset(-10)]),
      ]);
      final next = _artifact([
        _zone('Test/Changed', [
          _offset(-10),
          _offset(14),
        ], change: DateTime.utc(2030, 1, 3, 10).millisecondsSinceEpoch),
      ]);
      CalendarDate date(int day) =>
          CalendarDate(year: 2030, month: 1, day: day);
      final master = DateEventSpan(start: date(2));
      final result = compareDateRecurringHorizon(
        currentBytes: old,
        currentToolchain: _manifest(old),
        candidateBytes: next,
        candidateToolchain: _manifest(next, release: '2026f'),
        availabilityZone: 'Test/Changed',
        master: master,
        recurrence: DateRecurrenceSet(
          start: master.start,
          rule: DateRecurrenceRule(
            frequency: DateRecurrenceFrequency.daily,
            count: 4,
          ),
          maxExplicitDates: 256,
        ),
        retainedOriginals: [date(3)],
        singles: {date(4): DateEventSpan(start: date(5), end: date(7))},
        future: [
          DateEventRangeChange(
            originalStart: date(5),
            replacement: DateEventSpan(start: date(6)),
          ),
        ],
      );
      expect(result['outcome'], 'changed');
      expect(result['addedOriginals'], 0);
      expect(result['removedOriginals'], 0);
      expect(result['changedSpans'], 3);
      expect((result['candidate'] as Map)['occurrences'], 4);
    },
  );

  test('proves DATE task milestones as civil start and due values', () {
    final old = _artifact([
      _zone('Test/Before', [_offset(1), _offset(1)]),
    ]);
    final next = _artifact([
      _zone('Test/After', [_offset(4), _offset(5)]),
    ]);
    CalendarDate date(int day) => CalendarDate(year: 2030, month: 1, day: day);
    Map<String, Object> compare(List<CalendarDate> retained) =>
        compareDateTaskHorizon(
          currentBytes: old,
          currentToolchain: _manifest(old),
          candidateBytes: next,
          candidateToolchain: _manifest(next, release: '2026f'),
          master: DateTaskTiming(
            start: date(2),
            duration: CalendarDuration(days: 1),
          ),
          recurrence: DateRecurrenceSet(
            start: date(2),
            rule: DateRecurrenceRule(
              frequency: DateRecurrenceFrequency.daily,
              count: 4,
            ),
            maxExplicitDates: 256,
          ),
          retainedOriginals: retained,
          singles: {date(4): DateTaskTiming(start: date(7))},
          future: {date(3): DateTaskTiming(start: date(4), due: date(6))},
        );
    final result = compare([date(4)]);
    expect(result['outcome'], 'unchanged');
    expect(result['current'], result['candidate']);
    final expected = [
      ['2030-01-02', '2030-01-02', '2030-01-03'],
      ['2030-01-03', '2030-01-04', '2030-01-06'],
      ['2030-01-04', '2030-01-07', null],
      ['2030-01-05', '2030-01-06', '2030-01-08'],
    ];
    expect(
      (result['current'] as Map)['milestoneDigest'],
      sha256.convert(utf8.encode(jsonEncode(expected))).toString(),
    );
    final blocked = compare([date(6)]);
    expect(blocked['outcome'], 'blocked');
    expect(blocked['current'], {'status': 'originalMissing'});
  });

  test('compares timed task due milestones with each artifact', () {
    final old = _artifact([
      _zone('Test/Changed', [_offset(1), _offset(1)]),
    ]);
    final next = _artifact([
      _zone('Test/Changed', [
        _offset(1),
        _offset(2),
      ], change: DateTime.utc(2030, 1, 3, 2).millisecondsSinceEpoch),
    ]);
    CivilDateTime local(int day, {int hour = 9}) => CivilDateTime(
      date: CalendarDate(year: 2030, month: 1, day: day),
      hour: hour,
      minute: 0,
    );
    Map<String, Object> compare(
      TimedTaskHorizonTiming timing, {
      String? zone = 'Test/Changed',
      List<CivilDateTime> retained = const [],
      Map<CivilDateTime, TimedTaskHorizonTiming> future = const {},
    }) => compareTimedTaskHorizon(
      currentBytes: old,
      currentToolchain: _manifest(old),
      candidateBytes: next,
      candidateToolchain: _manifest(next, release: '2026f'),
      zoneId: zone,
      master: timing,
      rule: TimedRecurrenceRule(
        frequency: TimedRecurrenceFrequency.daily,
        count: 3,
      ),
      retainedOriginals: retained,
      future: future,
    );
    final explicit = compare((start: local(2), due: local(3), duration: null));
    final nominal = compare((
      start: local(2),
      due: null,
      duration: CalendarDuration(days: 1),
    ));
    expect(explicit['outcome'], 'changed');
    expect(nominal['outcome'], 'changed');
    expect(explicit['current'], nominal['current']);
    final expectedCandidate = [
      [
        '2030-01-02T09:00:00',
        '2030-01-02T08:00:00.000Z',
        '2030-01-03T07:00:00.000Z',
      ],
      [
        '2030-01-03T09:00:00',
        '2030-01-03T07:00:00.000Z',
        '2030-01-04T06:00:00.000Z',
      ],
      [
        '2030-01-04T09:00:00',
        '2030-01-04T07:00:00.000Z',
        '2030-01-05T06:00:00.000Z',
      ],
    ];
    expect(
      (explicit['candidate'] as Map)['milestoneDigest'],
      sha256.convert(utf8.encode(jsonEncode(expectedCandidate))).toString(),
    );
    final utc = compare(
      (start: local(2), due: null, duration: null),
      zone: null,
      future: {
        local(3): (start: local(3, hour: 10), due: local(4), duration: null),
      },
    );
    expect(utc['outcome'], 'unchanged');
    expect(utc['current'], utc['candidate']);
    final blocked = compare(
      (start: local(2), due: null, duration: null),
      retained: [local(7)],
    );
    expect(blocked['outcome'], 'blocked');
    expect(blocked['current'], {'status': 'originalMissing'});
  });

  test(
    'compares a mixed rule across artifacts with stable opening identities',
    () {
      final old = _artifact([
        _zone('Test/Changed', [_offset(1), _offset(1)]),
      ]);
      final next = _artifact([
        _zone('Test/Changed', [
          _offset(1),
          _offset(2),
        ], change: DateTime.utc(2030, 1, 3, 2).millisecondsSinceEpoch),
      ]);
      CivilDateTime local(int day) => CivilDateTime(
        date: CalendarDate(year: 2030, month: 1, day: day),
        hour: 9,
        minute: 0,
      );
      final geometry = (
        endExclusive: null,
        duration: CalendarDuration(hours: 1),
      );
      final zoned = AvailabilityOpeningHorizon(
        start: local(2),
        zoneId: 'Test/Changed',
        geometry: geometry,
        rule: TimedRecurrenceRule(
          frequency: TimedRecurrenceFrequency.daily,
          count: 3,
        ),
        additions: [local(7)],
        exclusions: [local(4)],
        periods: {
          local(7): (
            start: local(7),
            endExclusive: null,
            duration: CalendarDuration(hours: 2),
          ),
        },
      );
      final utc = AvailabilityOpeningHorizon(
        start: local(2),
        geometry: geometry,
      );
      Map<String, Object> compare(
        Map<String, AvailabilityOpeningHorizon> openings,
      ) => compareAvailabilityHorizon(
        currentBytes: old,
        currentToolchain: _manifest(old),
        candidateBytes: next,
        candidateToolchain: _manifest(next, release: '2026f'),
        openings: openings,
        envelopeBounds: {
          'start': {'local': '20300103T090000', 'zone': 'Test/Changed'},
        },
      );
      final result = compare({'a': zoned, 'b': utc});
      expect(result['outcome'], 'changed');
      expect(result['changedSpans'], 2);
      expect((result['envelope'] as Map)['outcome'], 'changed');
      expect((result['openingCoverage'] as Map)['outcome'], 'changed');
      expect((result['candidate'] as Map)['occurrences'], 4);
      final expectedCandidate = [
        [
          '["a","2030-01-02T09:00:00"]',
          '2030-01-02T08:00:00.000Z',
          '2030-01-02T09:00:00.000Z',
        ],
        [
          '["a","2030-01-03T09:00:00"]',
          '2030-01-03T07:00:00.000Z',
          '2030-01-03T08:00:00.000Z',
        ],
        [
          '["a","2030-01-07T09:00:00"]',
          '2030-01-07T07:00:00.000Z',
          '2030-01-07T09:00:00.000Z',
        ],
        [
          '["b","2030-01-02T09:00:00"]',
          '2030-01-02T09:00:00.000Z',
          '2030-01-02T10:00:00.000Z',
        ],
      ];
      expect(
        (result['candidate'] as Map)['spanDigest'],
        sha256.convert(utf8.encode(jsonEncode(expectedCandidate))).toString(),
      );
      expect(compare({'b': utc, 'a': zoned}), result);
      final blocked = compare({
        'a': zoned,
        'c': AvailabilityOpeningHorizon(
          start: local(2),
          geometry: geometry,
          zoneId: 'Test/Missing',
        ),
      });
      expect(blocked['outcome'], 'blocked');
      expect(blocked['blockedOpening'], 'c');
      expect(blocked['current'], {'status': 'missing'});
      expect(blocked['candidate'], {'status': 'missing'});
      expect(blocked.containsKey('changedSpans'), isFalse);
    },
  );

  test('blocks aggregate opening spans above the rule limit', () {
    final artifact = _artifact([
      _zone('Test/Fixed', [_offset(1), _offset(1)]),
    ]);
    final opening = AvailabilityOpeningHorizon(
      start: CivilDateTime(
        date: CalendarDate(year: 2030, month: 1, day: 2),
        hour: 9,
        minute: 0,
      ),
      geometry: (endExclusive: null, duration: CalendarDuration(hours: 1)),
      rule: TimedRecurrenceRule(
        frequency: TimedRecurrenceFrequency.daily,
        count: 6000,
      ),
    );
    final result = compareAvailabilityHorizon(
      currentBytes: artifact,
      currentToolchain: _manifest(artifact),
      candidateBytes: artifact,
      candidateToolchain: _manifest(artifact),
      openings: {'a': opening, 'b': opening},
    );
    expect(result['outcome'], 'blocked');
    expect(result['blockedOpening'], 'b');
    expect(result['current'], {'status': 'workLimit'});
    expect(result['candidate'], {'status': 'workLimit'});
  });

  test('checks both aggregate limits after reusing a UTC expansion', () {
    final old = _artifact([
      _zone('Test/Changed', [_offset(1), _offset(1)]),
    ]);
    final next = _artifact([
      _zone('Test/Changed', [_offset(2), _offset(2)]),
    ]);
    final start = CivilDateTime(
      date: CalendarDate(year: 2030, month: 1, day: 1),
      hour: 9,
      minute: 0,
    );
    final geometry = (endExclusive: null, duration: CalendarDuration(hours: 1));
    final result = compareAvailabilityHorizon(
      currentBytes: old,
      currentToolchain: _manifest(old),
      candidateBytes: next,
      candidateToolchain: _manifest(next, release: '2026f'),
      openings: {
        'a': AvailabilityOpeningHorizon(
          start: start,
          geometry: geometry,
          zoneId: 'Test/Changed',
          rule: TimedRecurrenceRule(
            frequency: TimedRecurrenceFrequency.daily,
            until: DateTime.utc(2030, 1, 2, 7, 30),
          ),
        ),
        'b': AvailabilityOpeningHorizon(
          start: start,
          geometry: geometry,
          rule: TimedRecurrenceRule(
            frequency: TimedRecurrenceFrequency.daily,
            count: 9999,
          ),
        ),
      },
    );
    expect(result['outcome'], 'blocked');
    expect(result['blockedOpening'], 'b');
    expect(result['current'], {'status': 'incomplete'});
    expect(result['candidate'], {'status': 'workLimit'});
  });

  test('an excluded cancelled opening original blocks the whole proof', () {
    final artifact = _artifact([
      _zone('Test/Fixed', [_offset(1), _offset(1)]),
    ]);
    CivilDateTime local(int day) => CivilDateTime(
      date: CalendarDate(year: 2030, month: 1, day: day),
      hour: 9,
      minute: 0,
    );
    final result = compareAvailabilityHorizon(
      currentBytes: artifact,
      currentToolchain: _manifest(artifact),
      candidateBytes: artifact,
      candidateToolchain: _manifest(artifact),
      openings: {
        'opening': AvailabilityOpeningHorizon(
          start: local(1),
          geometry: (endExclusive: null, duration: CalendarDuration(hours: 1)),
          rule: TimedRecurrenceRule(
            frequency: TimedRecurrenceFrequency.daily,
            count: 3,
          ),
          exclusions: [local(2)],
          cancelledOriginals: {local(2)},
        ),
      },
    );
    expect(result['outcome'], 'blocked');
    expect(result['blockedOpening'], 'opening');
    expect(result['current'], {'status': 'originalMissing'});
    expect(result['candidate'], {'status': 'originalMissing'});
  });

  test('clips and merges effective opening coverage across adjacent spans', () {
    final old = _artifact([
      _zone('Test/Changed', [_offset(1), _offset(1)]),
    ]);
    final next = _artifact([
      _zone('Test/Changed', [_offset(2), _offset(2)]),
    ]);
    final start = CivilDateTime(
      date: CalendarDate(year: 2030, month: 1, day: 3),
      hour: 9,
      minute: 0,
    );
    final geometry = (endExclusive: null, duration: CalendarDuration(hours: 2));
    final result = compareAvailabilityHorizon(
      currentBytes: old,
      currentToolchain: _manifest(old),
      candidateBytes: next,
      candidateToolchain: _manifest(next, release: '2026f'),
      openings: {
        'zoned': AvailabilityOpeningHorizon(
          start: start,
          geometry: geometry,
          zoneId: 'Test/Changed',
        ),
        'utc': AvailabilityOpeningHorizon(start: start, geometry: geometry),
      },
      envelopeBounds: {
        'start': {'local': '20300103T083000'},
        'endExclusive': {'local': '20300103T103000'},
      },
    );
    expect(result['outcome'], 'changed');
    expect(result['changedSpans'], 1);
    final coverage = result['openingCoverage'] as Map;
    expect(coverage['outcome'], 'unchanged');
    final digest = sha256
        .convert(
          utf8.encode(
            jsonEncode([
              ['2030-01-03T08:30:00.000Z', '2030-01-03T10:30:00.000Z'],
            ]),
          ),
        )
        .toString();
    expect(coverage['current'], {'intervals': 1, 'digest': digest});
    expect(coverage['candidate'], coverage['current']);
  });

  test('composes calendar availability before comparing coverage', () {
    final old = _artifact([
      _zone('Test/Changed', [_offset(1), _offset(1)]),
    ]);
    final next = _artifact([
      _zone('Test/Changed', [_offset(2), _offset(2)]),
    ]);
    final start = CivilDateTime(
      date: CalendarDate(year: 2030, month: 1, day: 3),
      hour: 9,
      minute: 0,
    );
    final window = {
      'start': {'local': '20300103T000000'},
      'endExclusive': {'local': '20300104T000000'},
    };
    final moving = AvailabilityRuleHorizon(
      priority: 2,
      closedKind: AvailabilityKind.tentative,
      envelopeBounds: window,
      openings: {
        'moving': AvailabilityOpeningHorizon(
          start: start,
          geometry: (endExclusive: null, duration: CalendarDuration(hours: 1)),
          zoneId: 'Test/Changed',
        ),
      },
    );
    final covering = AvailabilityRuleHorizon(
      priority: 1,
      closedKind: AvailabilityKind.busy,
      envelopeBounds: window,
      openings: {},
    );
    Map<String, Object> compare(
      Map<String, AvailabilityRuleHorizon> rules, {
      bool fallback = false,
    }) => compareCalendarAvailabilityCoverage(
      currentBytes: old,
      currentToolchain: _manifest(old),
      candidateBytes: next,
      candidateToolchain: _manifest(next, release: '2026f'),
      rules: rules,
      fallbackUnavailable: fallback,
    );
    expect(compare({'moving': moving})['outcome'], 'changed');
    final masked = compare({'moving': moving, 'covering': covering});
    expect(masked['outcome'], 'unchanged');
    final expected = [
      ['1969-12-30T00:00:00.000Z', '2030-01-03T00:00:00.000Z', 'free'],
      ['2030-01-03T00:00:00.000Z', '2030-01-04T00:00:00.000Z', 'busy'],
      ['2030-01-04T00:00:00.000Z', '2100-01-03T00:00:00.000Z', 'free'],
    ];
    expect(masked['current'], {
      'intervals': 3,
      'digest': sha256.convert(utf8.encode(jsonEncode(expected))).toString(),
    });
    expect(compare({'covering': covering, 'moving': moving}), masked);
    expect(
      compare({
        'moving': moving,
        'covering': covering,
      }, fallback: true)['current'],
      isNot(masked['current']),
    );
    final blocked = compare({
      'covering': covering,
      'missing': AvailabilityRuleHorizon(
        openings: {
          'unknown': AvailabilityOpeningHorizon(
            start: start,
            geometry: (
              endExclusive: null,
              duration: CalendarDuration(hours: 1),
            ),
            zoneId: 'Test/Missing',
          ),
        },
      ),
    });
    expect(blocked['outcome'], 'blocked');
    expect(blocked['blockedRule'], 'missing');
    expect(blocked.containsKey('current'), isFalse);
  });

  test(
    'compares DATE and timed booking coverage with cancellation and status',
    () {
      final old = _artifact([
        _zone('Test/Changed', [_offset(1), _offset(1)]),
      ]);
      final next = _artifact([
        _zone('Test/Changed', [_offset(2), _offset(2)]),
      ]);
      CalendarDate date(int day) =>
          CalendarDate(year: 2030, month: 1, day: day);
      CivilDateTime local(int day, int hour) =>
          CivilDateTime(date: date(day), hour: hour, minute: 0);
      final dateBooking = DateBookingHorizon(
        availabilityZone: 'Test/Changed',
        master: DateEventSpan(start: date(3)),
        recurrence: DateRecurrenceSet(start: date(3), maxExplicitDates: 0),
      );
      final timed = TimedBookingHorizon(
        start: local(3, 9),
        geometry: (endExclusive: null, duration: CalendarDuration(hours: 2)),
        rule: TimedRecurrenceRule(
          frequency: TimedRecurrenceFrequency.daily,
          count: 4,
        ),
        status: BookingHorizonStatus.tentative,
        cancelledOriginals: {local(4, 9)},
        cancelledFrom: local(6, 9),
      );
      Map<String, Object> compare(Map<String, BookingHorizon> events) =>
          compareCalendarBookingCoverage(
            currentBytes: old,
            currentToolchain: _manifest(old),
            candidateBytes: next,
            candidateToolchain: _manifest(next, release: '2026f'),
            events: events,
          );
      final events = {
        'date': dateBooking,
        'series': timed,
        'transparent': TimedBookingHorizon(
          start: local(4, 9),
          geometry: timed.geometry,
          transparent: true,
          zoneId: 'Test/Missing',
        ),
        'cancelled': TimedBookingHorizon(
          start: local(4, 9),
          geometry: timed.geometry,
          status: BookingHorizonStatus.cancelled,
          zoneId: 'Test/Missing',
        ),
        'point': TimedBookingHorizon(
          start: local(4, 9),
          geometry: (endExclusive: null, duration: null),
        ),
      };
      final result = compare(events);
      expect(result['outcome'], 'changed');
      expect(result['changedBookingEvents'], ['date']);
      final expectedCandidate = [
        ['1969-12-30T00:00:00.000Z', '2030-01-02T22:00:00.000Z', 'free'],
        ['2030-01-02T22:00:00.000Z', '2030-01-03T22:00:00.000Z', 'busy'],
        ['2030-01-03T22:00:00.000Z', '2030-01-05T09:00:00.000Z', 'free'],
        ['2030-01-05T09:00:00.000Z', '2030-01-05T11:00:00.000Z', 'tentative'],
        ['2030-01-05T11:00:00.000Z', '2100-01-03T00:00:00.000Z', 'free'],
      ];
      expect(result['candidate'], {
        'intervals': 5,
        'digest': sha256
            .convert(utf8.encode(jsonEncode(expectedCandidate)))
            .toString(),
      });
      final masked = compare({
        ...events,
        'cover': TimedBookingHorizon(
          start: local(2, 0),
          geometry: (endExclusive: local(4, 0), duration: null),
        ),
      });
      expect(masked['outcome'], 'unchanged');
      expect(masked['changedBookingEvents'], ['date']);
      final blocked = compare({
        ...events,
        'orphan': TimedBookingHorizon(
          start: local(3, 9),
          geometry: timed.geometry,
          cancelledOriginals: {local(4, 9)},
        ),
      });
      expect(blocked['outcome'], 'blocked');
      expect(blocked['blockedEvent'], 'orphan');
      expect(blocked.containsKey('current'), isFalse);
    },
  );

  test('overlays calendar closures and bookings under both artifacts', () {
    final old = _artifact([
      _zone('Test/Changed', [_offset(1), _offset(1)]),
    ]);
    final next = _artifact([
      _zone('Test/Changed', [_offset(2), _offset(2)]),
    ]);
    CivilDateTime local(int hour) => CivilDateTime(
      date: CalendarDate(year: 2030, month: 1, day: 3),
      hour: hour,
      minute: 0,
    );
    final span = (endExclusive: null, duration: CalendarDuration(hours: 1));
    final events = <String, BookingHorizon>{
      'moves': TimedBookingHorizon(
        start: local(9),
        geometry: span,
        zoneId: 'Test/Changed',
      ),
      'fixed': TimedBookingHorizon(
        start: local(11),
        geometry: span,
        status: BookingHorizonStatus.tentative,
      ),
    };
    final closure = AvailabilityRuleHorizon(
      envelopeBounds: {
        'start': {'local': '20300103T070000'},
        'endExclusive': {'local': '20300103T100000'},
      },
      openings: {},
    );
    Map<String, Object> compare(Map<String, AvailabilityRuleHorizon> rules) =>
        compareCombinedCalendarCoverage(
          currentBytes: old,
          currentToolchain: _manifest(old),
          candidateBytes: next,
          candidateToolchain: _manifest(next, release: '2026f'),
          events: events,
          rules: rules,
          fallbackUnavailable: false,
        );
    expect(compare({})['outcome'], 'changed');
    final combined = compare({'closure': closure});
    expect(combined['outcome'], 'unchanged');
    expect(combined['changedBookingEvents'], ['moves']);
    final expected = [
      ['1969-12-30T00:00:00.000Z', '2030-01-03T07:00:00.000Z', 'free'],
      ['2030-01-03T07:00:00.000Z', '2030-01-03T10:00:00.000Z', 'unavailable'],
      ['2030-01-03T10:00:00.000Z', '2030-01-03T11:00:00.000Z', 'free'],
      ['2030-01-03T11:00:00.000Z', '2030-01-03T12:00:00.000Z', 'tentative'],
      ['2030-01-03T12:00:00.000Z', '2100-01-03T00:00:00.000Z', 'free'],
    ];
    expect(combined['candidate'], {
      'intervals': 5,
      'digest': sha256.convert(utf8.encode(jsonEncode(expected))).toString(),
    });
    final invalid = compare({
      'closure': closure,
      'missing': AvailabilityRuleHorizon(
        openings: {
          'missing': AvailabilityOpeningHorizon(
            start: local(11),
            geometry: span,
            zoneId: 'Test/Missing',
          ),
        },
      ),
    });
    expect(invalid['outcome'], 'blocked');
    expect(invalid['blockedFamily'], 'availability');
    expect(invalid['blockedRule'], 'missing');
    expect(invalid.containsKey('current'), isFalse);
    expect(invalid.containsKey('changedBookingEvents'), isFalse);
  });

  test('compares exact cross-calendar intersections with the same union', () {
    final old = _artifact([
      _zone('Test/Changed', [_offset(1), _offset(1)]),
    ]);
    final next = _artifact([
      _zone('Test/Changed', [_offset(2), _offset(2)]),
    ]);
    TimedBookingHorizon booking(int start, {String? zone}) =>
        TimedBookingHorizon(
          start: CivilDateTime(
            date: CalendarDate(year: 2030, month: 1, day: 3),
            hour: start,
            minute: 0,
          ),
          zoneId: zone,
          geometry: (endExclusive: null, duration: CalendarDuration(hours: 1)),
        );
    final fixed = {'early': booking(7), 'late': booking(8)};
    final moving = {'moving': booking(9, zone: 'Test/Changed')};
    Map<String, Object> compare(
      Map<String, Map<String, BookingHorizon>> calendars,
    ) => compareResourceBookingOverlaps(
      currentBytes: old,
      currentToolchain: _manifest(old),
      candidateBytes: next,
      candidateToolchain: _manifest(next, release: '2026f'),
      calendars: calendars,
    );
    final union = compareCalendarBookingCoverage(
      currentBytes: old,
      currentToolchain: _manifest(old),
      candidateBytes: next,
      candidateToolchain: _manifest(next, release: '2026f'),
      events: {...fixed, ...moving},
    );
    expect(union['outcome'], 'unchanged');

    final result = compare({'fixed': fixed, 'moving': moving, 'empty': {}});
    expect(result['outcome'], 'changed');
    expect((result['currentSummary'] as Map)['pairs'], 1);
    expect((result['candidateSummary'] as Map)['pairs'], 1);
    expect(result['changedCalendars'], ['fixed', 'moving']);
    expect(compare({'moving': moving, 'fixed': fixed, 'empty': {}}), result);
    expect(
      compare({
        'same': {...fixed, ...moving},
        'empty': {},
      })['outcome'],
      'unchanged',
    );

    final dense = compare({
      'a': {for (var index = 0; index < 128; index++) 'a-$index': booking(8)},
      'b': {for (var index = 0; index < 128; index++) 'b-$index': booking(8)},
    });
    expect(dense['outcome'], 'blocked');
    expect(dense['reason'], 'overlapWorkLimit');
  });

  test('reports booking overlaps introduced and removed by an artifact', () {
    final old = _artifact([
      _zone('Test/Changed', [_offset(1), _offset(1)]),
    ]);
    final next = _artifact([
      _zone('Test/Changed', [_offset(2), _offset(2)]),
    ]);
    CivilDateTime local(int hour) => CivilDateTime(
      date: CalendarDate(year: 2030, month: 1, day: 3),
      hour: hour,
      minute: 0,
    );
    TimedBookingHorizon booking(int start, {String? zone}) =>
        TimedBookingHorizon(
          start: local(start),
          zoneId: zone,
          geometry: (endExclusive: null, duration: CalendarDuration(hours: 1)),
        );
    Map<String, Object> compare(Map<String, BookingHorizon> events) =>
        compareCalendarBookingOverlaps(
          currentBytes: old,
          currentToolchain: _manifest(old),
          candidateBytes: next,
          candidateToolchain: _manifest(next, release: '2026f'),
          events: events,
        );
    final events = {
      'early': booking(7),
      'late': booking(8),
      'moving': booking(9, zone: 'Test/Changed'),
    };
    final result = compare(events);
    expect(result['outcome'], 'changed');
    expect(result['currentPairs'], 1);
    expect(result['candidatePairs'], 1);
    final changes = (result['changedPairs'] as List).cast<Map>();
    expect(changes.map((change) => change['events']), [
      ['early', 'moving'],
      ['late', 'moving'],
    ]);
    expect(changes.map((change) => change['outcome']), [
      'introduced',
      'removed',
    ]);
    expect((changes.first['candidate'] as Map)['intervals'], 1);
    expect(
      compare({
        'moving': events['moving']!,
        'late': events['late']!,
        'early': events['early']!,
      }),
      result,
    );

    final dense = compare({
      for (var index = 0; index < 256; index++) 'event-$index': booking(8),
    });
    expect(dense['outcome'], 'blocked');
    expect(dense['reason'], 'overlapWorkLimit');
    expect(dense.containsKey('changedPairs'), isFalse);
  });

  test(
    'retained zone proof isolates exact keys and observes daylight changes',
    () {
      final old = _artifact([
        _zone('Test/Equivalent', [_offset(1), _offset(1)]),
        _zone('Test/Daylight', [_offset(2), _offset(2)]),
        _zone('Test/Unknown', [_offset(0, label: '-00'), _offset(0)]),
      ]);
      final next = _artifact([
        _zone('Test/Equivalent', [_offset(1), _offset(1, label: 'NAME')]),
        _zone('Test/Daylight', [_offset(2), _offset(2, daylight: true)]),
        _zone('Test/Unknown', [_offset(0), _offset(0)]),
      ]);
      final proof = RetainedSourceZoneProof(
        currentBytes: old,
        currentToolchain: _manifest(old),
        candidateBytes: next,
        candidateToolchain: _manifest(next, release: '2026f'),
      );
      expect(proof.blocker([]), isNull);
      expect(proof.blocker(['Test/Equivalent']), isNull);
      expect(proof.blocker(['Test/Daylight']), 'sourceZoneChanged');
      expect(proof.blocker(['Test/Unknown']), 'sourceZoneUnknown');
      expect(
        proof.blocker(['Test/Daylight', 'Test/Unknown']),
        'sourceZoneUnknown',
      );
      expect(
        proof.blocker(['Test/Daylight', 'Test/equivalent']),
        'sourceZoneMissing',
      );
      expect(proof.blocker(['Test/equivalent']), 'sourceZoneMissing');
    },
  );

  test('matches the old saved snapshot and compares only its exact window', () {
    final old = _artifact([
      _zone('Test/Changed', [_offset(1), _offset(1)]),
    ]);
    final next = _artifact([
      _zone('Test/Changed', [_offset(2), _offset(2)]),
    ]);
    CivilDateTime local(int day, int hour) => CivilDateTime(
      date: CalendarDate(year: 2030, month: 1, day: day),
      hour: hour,
      minute: 0,
    );
    final span = (endExclusive: null, duration: CalendarDuration(hours: 1));
    TimedBookingHorizon moving(int day) => TimedBookingHorizon(
      start: local(day, 9),
      geometry: span,
      zoneId: 'Test/Changed',
    );
    final window = UtcWindow(
      start: DateTime.utc(2030, 1, 3, 7, 30),
      end: DateTime.utc(2030, 1, 3, 8, 30),
    );
    final saved = AvailabilityInterval(
      window: UtcWindow(start: DateTime.utc(2030, 1, 3, 8), end: window.end),
      kind: AvailabilityKind.busy,
    );
    Map<String, Object> compare(
      Map<String, BookingHorizon> events,
      List<AvailabilityInterval> occupied,
    ) => compareCombinedCalendarCoverage(
      currentBytes: old,
      currentToolchain: _manifest(old),
      candidateBytes: next,
      candidateToolchain: _manifest(next, release: '2026f'),
      events: events,
      rules: {},
      fallbackUnavailable: false,
      snapshot: (window: window, occupied: occupied),
    );
    final changed = compare({'moving': moving(3)}, [saved]);
    expect(changed['outcome'], 'changed');
    expect((changed['current'] as Map)['intervals'], 1);
    expect((changed['candidate'] as Map)['intervals'], 1);
    final mismatch = compare({'moving': moving(3)}, []);
    expect(mismatch['reason'], 'storedSnapshotMismatch');
    expect(mismatch.containsKey('candidate'), isFalse);
    expect(compare({'outside': moving(4)}, [])['outcome'], 'unchanged');
    final invalid = compare({'moving': moving(3)}, [saved, saved]);
    expect(invalid['reason'], 'invalidStoredSnapshot');
  });

  test('snapshot proof charges free gaps to the native partition limit', () {
    final bytes = _artifact([
      _zone('Test/Fixed', [_offset(1), _offset(1)]),
    ]);
    final result = compareCombinedCalendarCoverage(
      currentBytes: bytes,
      currentToolchain: _manifest(bytes),
      candidateBytes: bytes,
      candidateToolchain: _manifest(bytes, release: '2026f'),
      events: {
        'dense': TimedBookingHorizon(
          start: CivilDateTime(
            date: CalendarDate(year: 2030, month: 1, day: 3),
            hour: 0,
            minute: 0,
          ),
          geometry: (
            endExclusive: null,
            duration: CalendarDuration(minutes: 30),
          ),
          rule: TimedRecurrenceRule(
            frequency: TimedRecurrenceFrequency.hourly,
            count: 501,
          ),
        ),
      },
      rules: {},
      fallbackUnavailable: false,
      snapshot: (
        window: UtcWindow(
          start: DateTime.utc(2030, 1, 3),
          end: DateTime.utc(2030, 2, 1),
        ),
        occupied: [],
      ),
    );
    expect(result['reason'], 'snapshotProjectionLimit');
    expect(result.containsKey('current'), isFalse);
  });

  test('rejects corrupt artifacts and missing supported boundaries', () {
    final good = _artifact([
      _zone('Test/A', [_offset(1), _offset(1)]),
    ]);
    final shortHorizon = _artifact([
      _zone('Test/A', [_offset(1), _offset(1)], end: _end - 1000),
    ]);
    expect(() => _compare(good, shortHorizon), throwsFormatException);
    expect(
      () => _compare(good, Uint8List.fromList([0, 1, 2])),
      throwsFormatException,
    );
  });
}

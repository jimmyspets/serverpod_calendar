import 'dart:convert';
import 'dart:io';

import 'package:serverpod_calendar_core/serverpod_calendar_core.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
// The offline command uses the same canonical DATE decoder as event storage.
import 'package:serverpod_calendar_server/src/event_values.dart'
    show validateEventTiming;

import '../../../serverpod_calendar_core/tool/compare_timezone_artifacts.dart'
    show compareTimezoneArtifactFiles;

const _pageBytes = 128 * 1024;
const _maxCounter = 9007199254740991;
final _uuid = RegExp(
  r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
);
final _zoneKey = RegExp(r'^[A-Za-z0-9_+./-]+$');
final _digest = RegExp(r'^[0-9a-f]{64}$');

void main(List<String> args) {
  if (args.length != 5) {
    stderr.writeln(
      'Usage: dart run packages/serverpod_calendar/serverpod_calendar_server/'
      'tool/timezone_event_geometry_preflight.dart '
      'OLD.tzf OLD_TOOLCHAIN.json CANDIDATE.tzf CANDIDATE_TOOLCHAIN.json PAGE.json',
    );
    exitCode = 64;
    return;
  }
  try {
    final file = File(args[4]).openSync();
    final List<int> encoded;
    try {
      encoded = file.readSync(_pageBytes + 1);
    } finally {
      file.closeSync();
    }
    if (encoded.isEmpty || encoded.length > _pageBytes) {
      throw const FormatException('Event proof page exceeds its bounds.');
    }
    final result = proveEventGeometryPage(
      jsonDecode(utf8.decode(encoded)),
      (kind, bookings) => compareTimezoneArtifactFiles(
        args.take(4).toList(),
        dateBookings: kind == CalendarEventTimeKind.date ? bookings : null,
        zonedEvents: kind == CalendarEventTimeKind.zoned ? bookings : null,
      ),
    );
    stdout.writeln(const JsonEncoder.withIndent('  ').convert(result));
  } on FileSystemException {
    stderr.writeln(
      'Could not read the event proof page or reviewed artifacts.',
    );
    exitCode = 1;
  } on FormatException catch (error) {
    stderr.writeln(error.message);
    exitCode = 1;
  }
}

Map<String, Object?> proveEventGeometryPage(
  Object? page,
  Map<String, Object> Function(CalendarEventTimeKind, List<Object?>) compare,
) {
  if (page is! Map ||
      !_isUuid(page['upgradeId']) ||
      (page['afterEvent'] != null && !_isUuid(page['afterEvent'])) ||
      !_validCounter(page['pageSize']) ||
      (page['pageSize'] as int) > 64 ||
      ![
        'generation',
        'scopeId',
        'scopeRevision',
        'preparationRevision',
      ].every((key) => _validCounter(page[key]))) {
    throw const FormatException('Invalid event proof page identity.');
  }
  final kind = switch (page['timingKind']) {
    'date' => CalendarEventTimeKind.date,
    'zoned' => CalendarEventTimeKind.zoned,
    _ => throw const FormatException('Invalid event proof timing kind.'),
  };
  final items = page['items'];
  if (items is! List || items.length > (page['pageSize'] as int)) {
    throw const FormatException('Invalid event proof page size.');
  }
  final entries = <Map<String, Object?>>[];
  final bookings = <Map<String, Object>>[];
  String? previous = page['afterEvent'] as String?;
  for (final item in items) {
    if (item is! Map ||
        !_isUuid(item['eventId']) ||
        !_isDigest(item['inputDigest']) ||
        !_validCounter(item['eventRevision'])) {
      throw const FormatException('Invalid event proof reference.');
    }
    final id = item['eventId'] as String;
    if (previous != null && id.compareTo(previous) <= 0) {
      throw const FormatException(
        'Event proof references are out of order.',
      );
    }
    previous = id;
    final booking = _booking(item['zone'], item['timing'], kind);
    entries.add({
      'eventId': id,
      'eventRevision': item['eventRevision'],
      'inputDigest': item['inputDigest'],
      if (booking == null) ...{
        'outcome': 'blocked',
        'reason': kind == CalendarEventTimeKind.date
            ? 'invalidDateTiming'
            : 'invalidZonedTiming',
      } else
        'projectionIndex': bookings.length,
    });
    if (booking != null) bookings.add(booking);
  }
  final nextAfter = page['nextAfter'];
  if (nextAfter != null && (previous == null || nextAfter != previous)) {
    throw const FormatException('Invalid event proof continuation.');
  }
  final report = compare(kind, bookings);
  if (!_sameArtifact(page['current'], report['current']) ||
      !_sameArtifact(page['candidate'], report['candidate']) ||
      page['profile'] != report['profile']) {
    throw const FormatException(
      'Event proof artifacts do not match the page.',
    );
  }
  final projections =
      report[kind == CalendarEventTimeKind.date
          ? 'dateBookingProjections'
          : 'zonedEventProjections'];
  if (projections is! List || projections.length != bookings.length) {
    throw const FormatException('Incomplete event projection report.');
  }
  for (final entry in entries) {
    final index = entry.remove('projectionIndex');
    if (index is int) {
      entry['geometry'] = projections[index];
    }
  }
  return {
    for (final key in [
      'upgradeId',
      'generation',
      'scopeId',
      'scopeRevision',
      'preparationRevision',
      'current',
      'candidate',
      'profile',
      'timingKind',
      'afterEvent',
      'pageSize',
      'nextAfter',
    ])
      key: page[key],
    'entries': entries,
  };
}

bool _isUuid(Object? value) =>
    value is String && value.length == 36 && _uuid.hasMatch(value);

bool _isDigest(Object? value) =>
    value is String && value.length == 64 && _digest.hasMatch(value);

bool _validCounter(Object? value) =>
    value is int && value >= 1 && value <= _maxCounter;

bool _sameArtifact(Object? expected, Object? observed) =>
    expected is Map &&
    expected.length == 2 &&
    observed is Map &&
    expected['iana'] == observed['iana'] &&
    expected['sha256'] == observed['sha256'];

Map<String, Object>? _booking(
  Object? zone,
  Object? rawTiming,
  CalendarEventTimeKind kind,
) {
  if (zone is! String ||
      zone.length > 255 ||
      _zoneKey.firstMatch(zone)?.end != zone.length ||
      rawTiming is! Map<String, dynamic>) {
    return null;
  }
  try {
    final timing = CalendarEventTiming.fromJson(rawTiming);
    if (timing.kind != kind) return null;
    if (kind == CalendarEventTimeKind.zoned) {
      return _zonedBooking(zone, timing);
    }
    final (date, _) = validateEventTiming(timing);
    return {
      'zone': zone,
      'start': date!.start.toString().replaceAll('-', ''),
      'endExclusive': date.endExclusive.toString().replaceAll('-', ''),
    };
  } on ArgumentError {
    return null;
  } on FormatException {
    return null;
  } on TypeError {
    return null;
  }
}

Map<String, Object>? _zonedBooking(String zone, CalendarEventTiming timing) {
  if (timing.zoneId != zone ||
      (timing.end != null && timing.duration != null)) {
    return null;
  }
  final original = timing.duration;
  final duration = original == null
      ? null
      : CalendarDuration(
          weeks: original.weeks,
          days: original.days,
          hours: original.hours,
          minutes: original.minutes,
          seconds: original.seconds,
          microsecond: original.microsecond,
        );
  if (duration?.isZero == true) return null;
  return {
    'zone': zone,
    'start': _wall(timing.start),
    if (timing.end case final end?) 'endExclusive': _wall(end, exclusive: true),
    if (duration != null)
      'duration': {
        'weeks': duration.weeks,
        'days': duration.days,
        'hours': duration.hours,
        'minutes': duration.minutes,
        'seconds': duration.seconds,
      },
  };
}

String _wall(CalendarEventCivil value, {bool exclusive = false}) {
  final date =
      exclusive && value.year == 2100 && value.month == 1 && value.day == 1
      ? const CalendarDate.exclusiveEnd()
      : CalendarDate(year: value.year, month: value.month, day: value.day);
  final civil = CivilDateTime(
    date: date,
    hour: value.hour,
    minute: value.minute,
    second: value.second,
    microsecond: value.microsecond,
  );
  final clock = [
    civil.hour,
    civil.minute,
    civil.second,
  ].map((field) => field.toString().padLeft(2, '0')).join();
  return '${date.toString().replaceAll('-', '')}T$clock';
}

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:serverpod_calendar_core/serverpod_calendar_core.dart';
import 'package:timezone/timezone.dart' as tz;
// This tool compares generated TZF artifacts using the same pinned decoder
// as the runtime and encoder. It does not initialize the host registry.
// ignore: implementation_imports
import 'package:timezone/src/tzdb.dart' show tzdbDeserialize;

import 'package:serverpod_calendar_core/src/date_event_expansion.dart'
    show dateEventSpanAt;
import 'package:serverpod_calendar_core/src/date_event_span.dart'
    show projectDateEventSpan;
import 'package:serverpod_calendar_core/src/named_zone_resolver.dart'
    show resolveDateBoundaryForArtifact, resolverForArtifactLocation;

import 'package:serverpod_calendar_core/src/task_timing.dart'
    show timedTaskTimingForArtifact;
import 'package:serverpod_calendar_core/src/timed_event_series.dart'
    show shiftTimedEventCivil;
import 'package:serverpod_calendar_core/src/timed_event_span.dart'
    show timedEventSpanForArtifact;
import 'package:serverpod_calendar_core/src/timed_recurrence.dart'
    show expandTimedRecurrenceForArtifact;
import 'package:serverpod_calendar_core/src/timed_value.dart'
    show civilEncoding, timedValueForZoneResolution;

import 'package:serverpod_calendar_core/src/utc_arithmetic.dart'
    show utcMicroseconds;

part 'availability_geometry_proof.dart';
part 'availability_horizon_proof.dart';
part 'calendar_availability_coverage_proof.dart';
part 'calendar_booking_coverage_proof.dart';
part 'calendar_booking_overlap_proof.dart';
part 'resource_booking_overlap_proof.dart';
part 'calendar_combined_coverage_proof.dart';
part 'recurring_date_horizon_proof.dart';
part 'recurring_date_task_horizon_proof.dart';
part 'recurring_horizon_proof.dart';
part 'recurring_membership_proof.dart';
part 'recurring_span_proof.dart';
part 'recurring_timed_task_horizon_proof.dart';
part 'retained_source_zone_proof.dart';
part 'task_timing_proof.dart';
part 'zoned_event_proof.dart';

const _startMs = -172800000;
const _endMs = 4102617600000;
const _maxArtifactBytes = 2 * 1024 * 1024;
const _maxManifestBytes = 64 * 1024;
const _maxKeys = 1024;
const _maxTransitionsPerKey = 2048;

void main(List<String> args) {
  if (args.length < 4 || args.length > 9) {
    stderr.writeln(
      'Usage: dart run packages/serverpod_calendar_core/tool/'
      'compare_timezone_artifacts.dart OLD.tzf OLD_TOOLCHAIN.json '
      'CANDIDATE.tzf CANDIDATE_TOOLCHAIN.json '
      '[AVAILABILITY_ZONES.json [DATE_BOOKINGS.json [ZONED_EVENTS.json '
      '[TASK_TIMINGS.json [AVAILABILITY_GEOMETRY.json]]]]]',
    );
    exitCode = 64;
    return;
  }
  try {
    final report = compareTimezoneArtifactFiles(
      args.take(4).toList(),
      availabilityZones: args.length >= 5
          ? _availabilityZoneKeys(
              jsonDecode(utf8.decode(_read(args[4], _maxManifestBytes))),
            )
          : null,
      dateBookings: args.length >= 6
          ? _dateBookingInputs(
              jsonDecode(utf8.decode(_read(args[5], _maxManifestBytes))),
            )
          : null,
      zonedEvents: args.length >= 7
          ? _zonedEventInputs(
              jsonDecode(utf8.decode(_read(args[6], _maxManifestBytes))),
            )
          : null,
      taskTimings: args.length >= 8
          ? _taskTimingInputs(
              jsonDecode(utf8.decode(_read(args[7], _maxManifestBytes))),
            )
          : null,
      availabilityGeometry: args.length == 9
          ? _availabilityGeometryInputs(
              jsonDecode(utf8.decode(_read(args[8], _maxManifestBytes))),
            )
          : null,
    );
    stdout.writeln(const JsonEncoder.withIndent('  ').convert(report));
  } on FileSystemException {
    stderr.writeln(
      'Could not read the reviewed timezone artifacts or manifests.',
    );
    exitCode = 1;
  } on FormatException catch (error) {
    stderr.writeln(error.message);
    exitCode = 1;
  }
}

/// Reads the paired reviewed artifacts with the same bounds as the CLI.
Map<String, Object> compareTimezoneArtifactFiles(
  List<String> paths, {
  List<String>? availabilityZones,
  List<Object?>? dateBookings,
  List<Object?>? zonedEvents,
  List<Object?>? taskTimings,
  List<Object?>? availabilityGeometry,
}) {
  if (paths.length != 4) {
    throw const FormatException(
      'Expected exactly two artifacts and manifests.',
    );
  }
  return compareTimezoneArtifacts(
    currentBytes: _read(paths[0], _maxArtifactBytes),
    currentToolchain: jsonDecode(
      utf8.decode(_read(paths[1], _maxManifestBytes)),
    ),
    candidateBytes: _read(paths[2], _maxArtifactBytes),
    candidateToolchain: jsonDecode(
      utf8.decode(_read(paths[3], _maxManifestBytes)),
    ),
    availabilityZones: availabilityZones,
    dateBookings: dateBookings,
    zonedEvents: zonedEvents,
    taskTimings: taskTimings,
    availabilityGeometry: availabilityGeometry,
  );
}

Uint8List _read(String path, int limit) {
  // Read at most one byte above the cap, even if a file grows during reading.
  final file = File(path).openSync();
  try {
    final bytes = file.readSync(limit + 1);
    if (bytes.isEmpty || bytes.length > limit) {
      throw const FormatException('Timezone input exceeds its size bounds.');
    }
    return bytes;
  } finally {
    file.closeSync();
  }
}

/// Compares occurrence-calculation offsets and the daylight flags used in
/// publication over the entire generated padding horizon. Keys are exact and
/// independent, including aliases. An unknown period is recorded explicitly.
Map<String, Object> compareTimezoneArtifacts({
  required Uint8List currentBytes,
  required Object? currentToolchain,
  required Uint8List candidateBytes,
  required Object? candidateToolchain,
  List<String>? availabilityZones,
  List<Object?>? dateBookings,
  List<Object?>? zonedEvents,
  List<Object?>? taskTimings,
  List<Object?>? availabilityGeometry,
}) {
  if ((dateBookings?.length ?? 0) +
          (zonedEvents?.length ?? 0) +
          (taskTimings?.length ?? 0) +
          (availabilityGeometry?.length ?? 0) >
      64) {
    throw const FormatException(
      'Timezone timing proof page exceeds its bounds.',
    );
  }
  final current = _artifact(currentBytes, currentToolchain, 'Current');
  final candidate = _artifact(candidateBytes, candidateToolchain, 'Candidate');
  final currentKeys = current.zones.keys.toSet();
  final candidateKeys = candidate.zones.keys.toSet();
  final offsetChanges = <String>{};
  final daylightChanges = <String>{};
  for (final key in currentKeys.intersection(candidateKeys)) {
    final before = current.zones[key]!;
    final after = candidate.zones[key]!;
    if (!_sameSteps(before.offsets, after.offsets)) offsetChanges.add(key);
    if (!_sameSteps(before.daylight, after.daylight)) daylightChanges.add(key);
  }
  return {
    'current': {'iana': current.iana, 'sha256': current.digest},
    'candidate': {'iana': candidate.iana, 'sha256': candidate.digest},
    'profile': 2,
    'utcPadding': ['1969-12-30T00:00:00Z', '2100-01-03T00:00:00Z'],
    'addedKeys': candidateKeys.difference(currentKeys).toList()..sort(),
    'removedKeys': currentKeys.difference(candidateKeys).toList()..sort(),
    'offsetChangedKeys': offsetChanges.toList()..sort(),
    'daylightChangedKeys': daylightChanges.toList()..sort(),
    'currentUnknownCoverageKeys': _unknownKeys(current.zones),
    'candidateUnknownCoverageKeys': _unknownKeys(candidate.zones),
    if (availabilityZones != null)
      'availabilityZoneImpact': {
        for (final key in _availabilityZoneKeys(availabilityZones))
          key: _availabilityZoneImpact(
            current.zones[key],
            candidate.zones[key],
            offsetChanged: offsetChanges.contains(key),
            daylightChanged: daylightChanges.contains(key),
          ),
      },
    if (dateBookings != null)
      'dateBookingProjections': [
        for (final input in _dateBookingInputs(dateBookings))
          _dateBookingProof(input, current.locations, candidate.locations),
      ],
    if (zonedEvents != null)
      'zonedEventProjections': [
        for (final input in _zonedEventInputs(zonedEvents))
          _zonedEventProof(input, current.locations, candidate.locations),
      ],
    if (taskTimings != null)
      'taskTimingProjections': [
        for (final input in _taskTimingInputs(taskTimings))
          _taskTimingProof(input, current.locations, candidate.locations),
      ],
    if (availabilityGeometry != null)
      'availabilityGeometryProjections': [
        for (final input in _availabilityGeometryInputs(availabilityGeometry))
          _availabilityGeometryProof(
            input,
            current.locations,
            candidate.locations,
          ),
      ],
  };
}

List<Object?> _dateBookingInputs(Object? input) {
  if (input is! List || input.length > 64) {
    throw const FormatException('Invalid DATE booking proof list.');
  }
  return input;
}

CalendarDate _bookingDate(Object? value, {required bool exclusiveEnd}) {
  if (value is! String ||
      !RegExp(r'^[0-9]{8}$').hasMatch(value) ||
      value.length != 8) {
    throw const FormatException('Invalid DATE booking bounds.');
  }
  if (exclusiveEnd && value == '21000101') {
    return const CalendarDate.exclusiveEnd();
  }
  try {
    return CalendarDate(
      year: int.parse(value.substring(0, 4)),
      month: int.parse(value.substring(4, 6)),
      day: int.parse(value.substring(6, 8)),
    );
  } on ArgumentError {
    throw const FormatException('Invalid DATE booking bounds.');
  }
}

Map<String, Object> _dateBookingProof(
  Object? input,
  Map<String, tz.Location> current,
  Map<String, tz.Location> candidate,
) {
  if (input is! Map ||
      input.length != 3 ||
      !input.containsKey('start') ||
      !input.containsKey('endExclusive')) {
    throw const FormatException('Invalid DATE booking proof fields.');
  }
  final key = _availabilityZoneKeys([input['zone']]).single;
  final start = _bookingDate(input['start'], exclusiveEnd: false);
  final end = _bookingDate(input['endExclusive'], exclusiveEnd: true);
  if (start.compareTo(end) >= 0) {
    throw const FormatException('Invalid DATE booking bounds.');
  }
  final span = DateEventSpan(start: start, end: end);
  final previous = _projectDateBooking(span, current[key]);
  final next = _projectDateBooking(span, candidate[key]);
  final blocked =
      previous.status == 'missing' ||
      previous.status == 'unknown' ||
      next.status == 'missing' ||
      next.status == 'unknown';
  return {
    'current': _projectionJson(previous),
    'candidate': _projectionJson(next),
    'outcome': blocked
        ? 'blocked'
        : previous.window?.start == next.window?.start &&
              previous.window?.end == next.window?.end
        ? 'unchanged'
        : 'changed',
  };
}

typedef _DateProjection = ({String status, UtcWindow? window});

_DateProjection _projectDateBooking(DateEventSpan span, tz.Location? zone) {
  if (zone == null) return (status: 'missing', window: null);
  try {
    final window = projectDateEventSpan(
      span,
      (date) => resolveDateBoundaryForArtifact(date, zone),
    );
    return (status: window == null ? 'empty' : 'projected', window: window);
  } on ZoneCoverageException {
    return (status: 'unknown', window: null);
  } on ArgumentError {
    return (status: 'unknown', window: null);
  }
}

Map<String, Object> _projectionJson(_DateProjection projection) => {
  'status': projection.status,
  if (projection.window case final window?) ...{
    'start': window.start.toIso8601String(),
    'endExclusive': window.end.toIso8601String(),
  },
};

List<String> _availabilityZoneKeys(Object? input) {
  final syntax = RegExp(r'^[A-Za-z0-9_+./-]+$');
  if (input is! List ||
      input.length > _maxKeys ||
      input.any(
        (key) =>
            key is! String ||
            key.length > 255 ||
            syntax.firstMatch(key)?.end != key.length,
      )) {
    throw const FormatException('Invalid availability-zone key list.');
  }
  return input.cast<String>().toSet().toList()..sort();
}

List<String> _availabilityZoneImpact(
  _ZoneProfile? current,
  _ZoneProfile? candidate, {
  required bool offsetChanged,
  required bool daylightChanged,
}) {
  final findings = [
    if (current == null)
      'currentMissing'
    else if (current.offsets.any((step) => step.value == null))
      'currentUnknown',
    if (candidate == null)
      'candidateMissing'
    else if (candidate.offsets.any((step) => step.value == null))
      'candidateUnknown',
  ];
  if (findings.isNotEmpty) return findings;
  return [
    if (offsetChanged) 'offsetChanged',
    if (daylightChanged) 'daylightChanged',
    if (!offsetChanged && !daylightChanged) 'unchanged',
  ];
}

typedef _Step<T> = ({int instant, T? value});
typedef _ZoneProfile = ({List<_Step<int>> offsets, List<_Step<bool>> daylight});

bool _sameSteps<T>(List<_Step<T>> before, List<_Step<T>> after) {
  if (before.length != after.length) return false;
  for (var i = 0; i < before.length; i++) {
    if (before[i] != after[i]) return false;
  }
  return true;
}

List<String> _unknownKeys(Map<String, _ZoneProfile> zones) => [
  for (final entry in zones.entries)
    if (entry.value.offsets.any((step) => step.value == null)) entry.key,
]..sort();

typedef _ReviewedArtifact = ({
  String iana,
  String digest,
  Map<String, _ZoneProfile> zones,
  Map<String, tz.Location> locations,
});

_ReviewedArtifact _artifact(Uint8List bytes, Object? toolchain, String label) {
  final timezone = toolchain is Map ? toolchain['timezone'] : null;
  if (timezone is! Map ||
      timezone['package'] != '0.11.2' ||
      timezone['variant'] != 'generated-bounded' ||
      timezone['profile'] != 2 ||
      timezone['endExclusive'] != true ||
      !_matchesList(timezone['civilYearEnvelope'], const [1970, 2100]) ||
      !_matchesList(timezone['utcPadding'], const [
        '1969-12-30T00:00:00Z',
        '2100-01-03T00:00:00Z',
      ])) {
    throw FormatException(
      '$label manifest has an unsupported timezone profile.',
    );
  }
  final iana = timezone['iana'];
  final expectedHash = timezone['tzfSha256'];
  if (iana is! String ||
      !RegExp(r'^\d{4}[a-z]{1,3}$').hasMatch(iana) ||
      expectedHash is! String ||
      !RegExp(r'^[0-9a-f]{64}$').hasMatch(expectedHash)) {
    throw FormatException('$label manifest has an invalid artifact identity.');
  }
  if (bytes.isEmpty || bytes.length > _maxArtifactBytes) {
    throw FormatException('$label artifact exceeds its size bounds.');
  }
  final digest = sha256.convert(bytes).toString();
  if (digest != expectedHash) {
    throw FormatException(
      '$label artifact checksum does not match the manifest.',
    );
  }
  final List<tz.Location> locations;
  try {
    locations = tzdbDeserialize(bytes)
        .take(_maxKeys + 1)
        .toList(growable: false);
  } on FormatException {
    throw FormatException('$label artifact is not a supported TZF file.');
  } on RangeError {
    throw FormatException('$label artifact is not a supported TZF file.');
  }
  if (locations.isEmpty || locations.length > _maxKeys) {
    throw FormatException(
      '$label artifact has an invalid number of zone keys.',
    );
  }
  final zones = <String, _ZoneProfile>{};
  for (final zone in locations) {
    if (zone.name.isEmpty ||
        zone.name.length > 255 ||
        zones.containsKey(zone.name)) {
      throw FormatException(
        '$label artifact contains an invalid exact zone key.',
      );
    }
    zones[zone.name] = _zoneProfile(zone, label);
  }
  return (
    iana: iana,
    digest: digest,
    zones: zones,
    locations: {for (final zone in locations) zone.name: zone},
  );
}

bool _matchesList(Object? input, List<Object> expected) =>
    input is List &&
    input.length == expected.length &&
    Iterable<int>.generate(expected.length)
        .every((i) => input[i] == expected[i]);

_ZoneProfile _zoneProfile(tz.Location zone, String label) {
  final times = zone.transitionAt;
  final indices = zone.transitionZone;
  if (times.length < 2 ||
      times.length > _maxTransitionsPerKey ||
      times.length != indices.length ||
      times.first != _startMs ||
      times.last != _endMs) {
    throw FormatException(
      '$label artifact lacks the required bounded transitions.',
    );
  }
  final offsets = <_Step<int>>[];
  final daylight = <_Step<bool>>[];
  for (var i = 0; i < times.length; i++) {
    final instant = times[i];
    final index = indices[i];
    if ((i > 0 && instant <= times[i - 1]) ||
        instant % 1000 != 0 ||
        index < 0 ||
        index >= zone.zones.length) {
      throw FormatException('$label artifact contains an invalid transition.');
    }
    if (instant == _endMs) continue;
    final value = zone.zones[index];
    final known = value.abbreviation != '-00';
    final offset = known ? value.offset.inMilliseconds : null;
    if (offset != null &&
        (offset % 1000 != 0 || offset.abs() >= Duration.millisecondsPerDay)) {
      throw FormatException(
        '$label artifact contains an unsupported UTC offset.',
      );
    }
    final isDaylight = known ? value.isDst : null;
    if (offsets.isEmpty || offsets.last.value != offset) {
      offsets.add((instant: instant, value: offset));
    }
    if (daylight.isEmpty || daylight.last.value != isDaylight) {
      daylight.add((instant: instant, value: isDaylight));
    }
  }
  return (offsets: offsets, daylight: daylight);
}

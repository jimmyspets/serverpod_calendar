import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart' show UuidValue;
import 'package:serverpod_calendar_core/serverpod_calendar_core.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart'
    show
        IcalendarComponentException,
        IcalendarFreeBusyMethod,
        IcalendarSyntaxComponent,
        IcalendarSyntaxException,
        IcalendarSyntaxProperty,
        IcalendarSyntaxLimits,
        parseIcalendarFreeBusyMessage,
        parseIcalendarSchedulingMessage;
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:serverpod_calendar_server/src/alarm_values.dart'
    show
        alarmAnchorWindow,
        alarmEventAnchorCompatible,
        alarmTaskAnchorCompatible,
        alarmTiming,
        eventAlarmTimingDigest,
        taskAlarmTimingDigest;
import 'package:serverpod_calendar_server/src/calendar_module.dart'
    show
        validateRetainedTaskAlarmOccurrences,
        verifyHistoricalOrganizerCheckpoint,
        verifyRetainedOrganizerCheckpoint;
// The offline command uses the same canonical DATE decoder as event storage.
import 'package:serverpod_calendar_server/src/event_values.dart'
    show
        eventAlarmCandidates,
        eventDateRule,
        eventTimedRule,
        validateEventTiming,
        validateEventContent,
        validateEventOverrides;
import 'package:serverpod_calendar_server/src/availability_values.dart'
    show validateAvailabilityContent, validateAvailabilityEdits;
import 'package:serverpod_calendar_server/src/free_busy_exchange_values.dart'
    show freeBusyEventSourceDigest, freeBusyAvailabilitySourceDigest;

import 'timezone_retained_import_source_proof.dart'
    show requireCompiledCandidateArtifact, requireCompiledCurrentArtifact;

import 'package:serverpod_calendar_server/src/task_recurrence_values.dart'
    show encodeTaskOriginalKey, taskAlarmCandidates, taskAlarmEndLookback;
import 'package:serverpod_calendar_server/src/task_values.dart'
    show validateTaskContent, validateTaskProgress;

import '../../../serverpod_calendar_core/tool/compare_timezone_artifacts.dart'
    show
        AvailabilityOpeningHorizon,
        AvailabilityRuleHorizon,
        BookingHorizon,
        BookingHorizonStatus,
        CalendarFreeBusySnapshotGeometry,
        RetainedSourceZoneProof,
        DateBookingHorizon,
        TimedBookingHorizon,
        compareCalendarBookingCoverageFiles,
        compareCalendarBookingOverlapsFiles,
        compareResourceBookingOverlapsFiles,
        compareCombinedCalendarCoverageFiles,
        compareCalendarAvailabilityCoverageFiles,
        compareAvailabilityHorizonFiles,
        compareDateRecurringHorizonFiles,
        compareDateTaskHorizonFiles,
        compareTimedTaskHorizonFiles,
        TimedTaskHorizonTiming,
        compareTimezoneArtifactFiles,
        compareZonedRecurrenceMembershipFiles,
        compareRecurringEventHorizonFiles,
        ZonedRecurringMasterGeometry,
        ZonedRecurringSpan,
        ZonedRecurringTimingChanges;

part 'timezone_availability_geometry_preflight.dart';
part 'timezone_availability_horizon_preflight.dart';
part 'timezone_calendar_availability_preflight.dart';
part 'timezone_calendar_booking_preflight.dart';
part 'timezone_resource_booking_preflight.dart';
part 'timezone_calendar_combined_preflight.dart';
part 'timezone_freebusy_snapshot_preflight.dart';
part 'timezone_freebusy_source_refs_preflight.dart';
part 'timezone_organizer_wire_preflight.dart';
part 'timezone_organizer_checkpoint_preflight.dart';
part 'timezone_fixed_alarm_preflight.dart';
part 'timezone_relative_alarm_preflight.dart';
part 'timezone_alarm_plan_preflight.dart';
part 'timezone_date_event_horizon_preflight.dart';
part 'timezone_date_task_horizon_preflight.dart';
part 'timezone_event_originals_preflight.dart';
part 'timezone_event_spans_preflight.dart';
part 'timezone_timed_task_horizon_preflight.dart';

const _pageBytes = 128 * 1024;
const _maxCounter = 9007199254740991;
final _uuid = RegExp(
  r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
);
final _zoneKey = RegExp(r'^[A-Za-z0-9_+./-]+$');
final _digest = RegExp(r'^[0-9a-f]{64}$');

void main(List<String> args) {
  final calendarAvailability = args.firstOrNull == '--calendar-availability';
  final bookingGroup = args.firstOrNull == '--resource-booking-overlaps';
  final bookingOverlaps = args.firstOrNull == '--calendar-booking-overlaps';
  final calendarBooking =
      args.firstOrNull == '--calendar-bookings' || bookingOverlaps;
  final calendarCombined = args.firstOrNull == '--calendar-coverage';
  final freeBusySnapshot = args.firstOrNull == '--freebusy-snapshot';
  final candidatePlan = args.firstOrNull == '--alarm-plan-candidate';
  final alarmPlan = args.firstOrNull == '--alarm-plan' || candidatePlan;
  final candidateAlarm = args.firstOrNull == '--relative-alarm-candidate';
  final relativeAlarm =
      args.firstOrNull == '--relative-alarm' || candidateAlarm;
  final fixedAlarm = args.firstOrNull == '--fixed-alarm';
  final candidateCheckpoint =
      args.firstOrNull == '--organizer-checkpoint-candidate';
  final historicalCheckpoint =
      args.firstOrNull == '--organizer-historical-checkpoint';
  final organizerCheckpoint =
      args.firstOrNull == '--organizer-checkpoint' ||
      candidateCheckpoint ||
      historicalCheckpoint;
  final organizerWire = args.firstOrNull == '--organizer-wire';
  final organizerRefreshWire = args.firstOrNull == '--organizer-refresh-wire';
  final freeBusySourceRefs = args.firstOrNull == '--freebusy-source-refs';
  final tasks = args.firstOrNull == '--tasks';
  final availabilityHorizon = args.firstOrNull == '--availability-horizon';
  final availability =
      args.firstOrNull == '--availability' || availabilityHorizon;
  final taskHorizon = args.firstOrNull == '--task-horizon';
  final horizon = args.firstOrNull == '--event-horizon' || taskHorizon;
  final eventSpans = args.firstOrNull == '--event-spans' || horizon;
  final eventOriginals = args.firstOrNull == '--event-originals';
  final taskOriginals = args.firstOrNull == '--task-originals';
  if (alarmPlan ||
      relativeAlarm ||
      fixedAlarm ||
      organizerCheckpoint ||
      organizerWire ||
      organizerRefreshWire ||
      freeBusySourceRefs ||
      freeBusySnapshot ||
      calendarCombined ||
      bookingGroup ||
      calendarAvailability ||
      calendarBooking ||
      tasks ||
      availability ||
      eventOriginals ||
      taskOriginals ||
      eventSpans) {
    args = args.skip(1).toList();
  }
  if (args.length != 5) {
    stderr.writeln(
      'Usage: dart run packages/serverpod_calendar/serverpod_calendar_server/'
      'tool/timezone_event_geometry_preflight.dart [--tasks|--availability|--availability-horizon|--calendar-availability|--calendar-bookings|--calendar-booking-overlaps|--resource-booking-overlaps|--calendar-coverage|--freebusy-snapshot|--freebusy-source-refs|--organizer-wire|--organizer-refresh-wire|--organizer-checkpoint|--organizer-checkpoint-candidate|--organizer-historical-checkpoint|--fixed-alarm|--relative-alarm|--relative-alarm-candidate|--alarm-plan|--alarm-plan-candidate|--event-originals|--task-originals|--event-spans|--event-horizon|--task-horizon] '
      'OLD.tzf OLD_TOOLCHAIN.json CANDIDATE.tzf CANDIDATE_TOOLCHAIN.json PAGE.json',
    );
    exitCode = 64;
    return;
  }
  try {
    final pageLimit = bookingGroup
        ? 64 * 1024 * 1024
        : organizerCheckpoint
        ? 7 * 1024 * 1024
        : freeBusySourceRefs
        ? 5 * 1024 * 1024
        : organizerWire || organizerRefreshWire || relativeAlarm || alarmPlan
        ? 3 * 1024 * 1024
        : freeBusySnapshot
        ? 2 * 1024 * 1024
        : calendarCombined
        ? 512 * 1024
        : calendarAvailability ||
              calendarBooking ||
              eventOriginals ||
              taskOriginals ||
              eventSpans
        ? 256 * 1024
        : _pageBytes;
    final file = File(args[4]).openSync();
    final List<int> encoded;
    try {
      encoded = file.readSync(pageLimit + 1);
    } finally {
      file.closeSync();
    }
    if (encoded.isEmpty || encoded.length > pageLimit) {
      throw const FormatException('Timing proof page exceeds its bounds.');
    }
    final page = jsonDecode(utf8.decode(encoded));
    final paths = args.take(4).toList();
    final result = alarmPlan
        ? _proveAlarmPlan(page, paths, candidate: candidatePlan)
        : relativeAlarm
        ? _proveRelativeAlarm(page, paths, candidate: candidateAlarm)
        : fixedAlarm
        ? _proveFixedAlarm(page, paths)
        : organizerCheckpoint
        ? _proveOrganizerCheckpoint(
            page,
            paths,
            candidate: candidateCheckpoint,
            historical: historicalCheckpoint,
          )
        : organizerWire
        ? _proveOrganizerWire(page, paths)
        : organizerRefreshWire
        ? _proveOrganizerRefreshWire(page, paths)
        : freeBusySourceRefs
        ? _proveFreeBusySourceRefs(page, paths)
        : freeBusySnapshot
        ? _proveFreeBusySnapshot(page, paths)
        : calendarCombined
        ? _proveCombinedCalendarCoverage(page, paths)
        : calendarAvailability
        ? _proveCalendarAvailability(page, paths)
        : bookingGroup
        ? _proveResourceBookingGroup(page, paths)
        : calendarBooking
        ? _proveCalendarBooking(page, paths, overlaps: bookingOverlaps)
        : eventOriginals || taskOriginals || eventSpans
        ? _proveOriginalsPage(
            page,
            paths,
            tasks: taskOriginals || taskHorizon,
            spans: eventSpans,
            horizon: horizon,
          )
        : availability
        ? _proveAvailabilityPage(
            page,
            (inputs) => compareTimezoneArtifactFiles(
              paths,
              availabilityGeometry: inputs,
            ),
            horizonPaths: availabilityHorizon ? paths : null,
          )
        : _proveTimingPage(
            page,
            (kind, bookings) => compareTimezoneArtifactFiles(
              paths,
              dateBookings: !tasks && kind == 'date' ? bookings : null,
              zonedEvents: !tasks && kind == 'zoned' ? bookings : null,
              taskTimings: tasks ? bookings : null,
            ),
            tasks: tasks,
          );
    stdout.writeln(const JsonEncoder.withIndent('  ').convert(result));
  } on FileSystemException {
    stderr.writeln(
      'Could not read the timing proof page or reviewed artifacts.',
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
) => _proveTimingPage(
  page,
  (kind, bookings) =>
      compare(CalendarEventTimeKind.values.byName(kind), bookings),
  tasks: false,
);

Map<String, Object?> _proveTimingPage(
  Object? page,
  Map<String, Object> Function(String, List<Object?>) compare, {
  required bool tasks,
}) {
  final idKey = tasks ? 'taskId' : 'eventId';
  final revisionKey = tasks ? 'taskRevision' : 'eventRevision';
  final cursorKey = tasks ? 'afterTask' : 'afterEvent';
  if (page is! Map ||
      !_isUuid(page['upgradeId']) ||
      (page[cursorKey] != null && !_isUuid(page[cursorKey])) ||
      !_validCounter(page['pageSize']) ||
      (page['pageSize'] as int) > 64 ||
      ![
        'generation',
        'scopeId',
        'scopeRevision',
        'preparationRevision',
      ].every((key) => _validCounter(page[key]))) {
    throw const FormatException('Invalid timing proof page identity.');
  }
  final kind = page['timingKind'];
  if (kind is! String || (kind != 'date' && kind != 'zoned')) {
    throw const FormatException('Invalid proof timing kind.');
  }
  final items = page['items'];
  if (items is! List || items.length > (page['pageSize'] as int)) {
    throw const FormatException('Invalid timing proof page size.');
  }
  final entries = <Map<String, Object?>>[];
  final bookings = <Map<String, Object>>[];
  String? previous = page[cursorKey] as String?;
  for (final item in items) {
    if (item is! Map ||
        !_isUuid(item[idKey]) ||
        !_isDigest(item['inputDigest']) ||
        !_validCounter(item[revisionKey])) {
      throw const FormatException('Invalid timing proof reference.');
    }
    final id = item[idKey] as String;
    if (previous != null && id.compareTo(previous) <= 0) {
      throw const FormatException(
        'Timing proof references are out of order.',
      );
    }
    previous = id;
    final booking = tasks
        ? _taskBooking(_verifiedTaskTiming(item), kind)
        : _booking(
            item['zone'],
            item['timing'],
            CalendarEventTimeKind.values.byName(kind),
          );
    entries.add({
      idKey: id,
      revisionKey: item[revisionKey],
      'inputDigest': item['inputDigest'],
      if (booking == null) ...{
        'outcome': 'blocked',
        'reason': kind == 'date' ? 'invalidDateTiming' : 'invalidZonedTiming',
      } else
        'projectionIndex': bookings.length,
    });
    if (booking != null) bookings.add(booking);
  }
  final nextAfter = page['nextAfter'];
  if (nextAfter != null && (previous == null || nextAfter != previous)) {
    throw const FormatException('Invalid timing proof continuation.');
  }
  final report = compare(kind, bookings);
  if (!_sameArtifact(page['current'], report['current']) ||
      !_sameArtifact(page['candidate'], report['candidate']) ||
      page['profile'] != report['profile']) {
    throw const FormatException(
      'Timing proof artifacts do not match the page.',
    );
  }
  final projections =
      report[tasks
          ? 'taskTimingProjections'
          : kind == 'date'
          ? 'dateBookingProjections'
          : 'zonedEventProjections'];
  if (projections is! List || projections.length != bookings.length) {
    throw const FormatException('Incomplete timing projection report.');
  }
  for (final entry in entries) {
    final index = entry.remove('projectionIndex');
    if (index is int) {
      entry[tasks ? 'milestones' : 'geometry'] = projections[index];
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
      cursorKey,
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

Object? _verifiedTaskTiming(Map<dynamic, dynamic> item) {
  final timingJson = item['timingJson'];
  if (timingJson is! String || timingJson.length > 1024) {
    throw const FormatException('Invalid task timing input.');
  }
  final bytes = utf8.encode(timingJson);
  if (bytes.length > 1024 ||
      sha256.convert(bytes).toString() != item['inputDigest']) {
    throw const FormatException('Task timing input digest does not match.');
  }
  return jsonDecode(timingJson);
}

Map<String, Object>? _taskBooking(Object? rawTiming, String kind) {
  if (rawTiming is! Map<String, dynamic>) return null;
  try {
    final timing = CalendarTaskTiming.fromJson(rawTiming);
    final zone = timing.zoneId;
    final start = timing.start;
    final due = timing.due;
    final original = timing.duration;
    if (timing.kind.name != kind ||
        (start == null && due == null) ||
        (original != null && (due != null || start == null))) {
      return null;
    }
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
    String encodeDate(CalendarDate date) => date.toString().replaceAll('-', '');
    String? startText;
    String? dueText;
    if (kind == 'date') {
      if (zone != null) return null;
      CalendarDate? date(CalendarEventCivil? value) {
        if (value == null) return null;
        if (value.hour != 0 ||
            value.minute != 0 ||
            value.second != 0 ||
            value.microsecond != 0) {
          throw ArgumentError('DATE task has a clock field.');
        }
        return CalendarDate(
          year: value.year,
          month: value.month,
          day: value.day,
        );
      }

      final civil = DateTaskTiming(
        start: date(start),
        due: date(due),
        duration: duration,
      );
      if (civil.start case final value?) startText = encodeDate(value);
      if (civil.due case final value?) dueText = encodeDate(value);
    } else {
      if (zone == null ||
          zone.length > 255 ||
          _zoneKey.firstMatch(zone)?.end != zone.length) {
        return null;
      }
      if (start != null) startText = _wall(start);
      if (due != null) dueText = _wall(due);
    }
    return {
      'zone': ?zone,
      'start': ?startText,
      'due': ?dueText,
      if (duration != null)
        'duration': {
          'weeks': duration.weeks,
          'days': duration.days,
          'hours': duration.hours,
          'minutes': duration.minutes,
          'seconds': duration.seconds,
        },
    };
  } on ArgumentError {
    return null;
  } on FormatException {
    return null;
  } on TypeError {
    return null;
  }
}

part of 'compare_timezone_artifacts.dart';

enum BookingHorizonStatus { confirmed, tentative, cancelled }

sealed class BookingHorizon {
  const BookingHorizon({
    this.status = BookingHorizonStatus.confirmed,
    this.transparent = false,
  });

  final BookingHorizonStatus status;
  final bool transparent;

  (_RecurringSpanProjection, _RecurringSpanProjection) _project(
    _ReviewedArtifact current,
    _ReviewedArtifact candidate,
    RecurrenceWorkBudget work,
  );

  Set<String> get _cancelledKeys;
  String? get _cutoffKey;
}

final class TimedBookingHorizon extends BookingHorizon {
  const TimedBookingHorizon({
    required this.start,
    required this.geometry,
    this.zoneId,
    this.rule,
    this.additions = const [],
    this.exclusions = const [],
    this.timingChanges,
    this.cancelledOriginals = const {},
    this.cancelledFrom,
    super.status,
    super.transparent,
  });

  final CivilDateTime start;
  final ZonedRecurringMasterGeometry geometry;
  final String? zoneId;
  final TimedRecurrenceRule? rule;
  final List<CivilDateTime> additions;
  final List<CivilDateTime> exclusions;
  final ZonedRecurringTimingChanges? timingChanges;
  final Set<CivilDateTime> cancelledOriginals;
  final CivilDateTime? cancelledFrom;

  @override
  (_RecurringSpanProjection, _RecurringSpanProjection) _project(
    _ReviewedArtifact current,
    _ReviewedArtifact candidate,
    RecurrenceWorkBudget work,
  ) {
    if ({...cancelledOriginals, ...?timingChanges?.singles.keys}.length +
            (timingChanges?.future.length ?? 0) +
            (cancelledFrom == null ? 0 : 1) >
        128) {
      throw const FormatException('Invalid booking timed override bounds.');
    }
    final retained = _validateRecurringHorizonInputs(
      zoneId,
      start,
      additions,
      exclusions,
      [...cancelledOriginals, ?cancelledFrom],
      timingChanges,
    );
    _RecurringSpanProjection project(_ReviewedArtifact artifact) =>
        _projectRecurringHorizon(
          artifact.locations[zoneId],
          artifact.zones[zoneId],
          start,
          rule,
          additions,
          exclusions,
          retained,
          geometry,
          timingChanges,
          work,
          utc: zoneId == null,
        );
    final before = project(current);
    return (before, zoneId == null ? before : project(candidate));
  }

  @override
  Set<String> get _cancelledKeys => {
    for (final value in cancelledOriginals) value.toString(),
  };

  @override
  String? get _cutoffKey => cancelledFrom?.toString();
}

final class DateBookingHorizon extends BookingHorizon {
  const DateBookingHorizon({
    required this.availabilityZone,
    required this.master,
    required this.recurrence,
    this.singles = const {},
    this.future = const [],
    this.cancelledOriginals = const {},
    this.cancelledFrom,
    super.status,
    super.transparent,
  });

  final String availabilityZone;
  final DateEventSpan master;
  final DateRecurrenceSet recurrence;
  final Map<CalendarDate, DateEventSpan> singles;
  final List<DateEventRangeChange> future;
  final Set<CalendarDate> cancelledOriginals;
  final CalendarDate? cancelledFrom;

  @override
  (_RecurringSpanProjection, _RecurringSpanProjection) _project(
    _ReviewedArtifact current,
    _ReviewedArtifact candidate,
    RecurrenceWorkBudget work,
  ) {
    _availabilityZoneKeys([availabilityZone]);
    final anchors = future.map((value) => value.originalStart).toSet();
    final retained = {
      ...anchors,
      ...singles.keys,
      ...cancelledOriginals,
      ?cancelledFrom,
    };
    if (master.start != recurrence.start ||
        recurrence.inclusions.length + recurrence.exclusions.length > 256 ||
        retained.length > 256 ||
        {...singles.keys, ...cancelledOriginals}.length +
                future.length +
                (cancelledFrom == null ? 0 : 1) >
            128 ||
        anchors.length != future.length ||
        singles.keys.any(anchors.contains)) {
      throw const FormatException('Invalid booking DATE horizon bounds.');
    }
    final (status, spans) = _retainedDateSpans(
      master,
      recurrence,
      retained,
      singles,
      future,
      work,
    );
    _RecurringSpanProjection project(_ReviewedArtifact artifact) =>
        _projectRetainedDateSpans(
          status,
          spans,
          artifact.locations[availabilityZone],
          artifact.zones[availabilityZone],
          work,
        );
    return (project(current), project(candidate));
  }

  @override
  Set<String> get _cancelledKeys => {
    for (final value in cancelledOriginals) value.toString(),
  };

  @override
  String? get _cutoffKey => cancelledFrom?.toString();
}

Map<String, Object> compareCalendarBookingCoverageFiles(
  List<String> paths, {
  required Map<String, BookingHorizon> events,
}) {
  return _compareBookingFiles(paths, events, compareCalendarBookingCoverage);
}

Map<String, Object> _compareBookingFiles(
  List<String> paths,
  Map<String, BookingHorizon> events,
  Map<String, Object> Function({
    required Uint8List currentBytes,
    required Object? currentToolchain,
    required Uint8List candidateBytes,
    required Object? candidateToolchain,
    required Map<String, BookingHorizon> events,
  })
  compare,
) {
  if (paths.length != 4) {
    throw const FormatException(
      'Expected exactly two artifacts and manifests.',
    );
  }
  return compare(
    currentBytes: _read(paths[0], _maxArtifactBytes),
    currentToolchain: jsonDecode(
      utf8.decode(_read(paths[1], _maxManifestBytes)),
    ),
    candidateBytes: _read(paths[2], _maxArtifactBytes),
    candidateToolchain: jsonDecode(
      utf8.decode(_read(paths[3], _maxManifestBytes)),
    ),
    events: events,
  );
}

/// Compare native booking coverage across one calendar's complete source set.
/// Booking classification uses master status and transparency. Retained
/// cancellation anchors are verified before filtering projected occurrences.
Map<String, Object> compareCalendarBookingCoverage({
  required Uint8List currentBytes,
  required Object? currentToolchain,
  required Uint8List candidateBytes,
  required Object? candidateToolchain,
  required Map<String, BookingHorizon> events,
}) {
  final current = _artifact(currentBytes, currentToolchain, 'Current');
  final candidate = _artifact(candidateBytes, candidateToolchain, 'Candidate');
  final identities = _calendarCoverageArtifactIdentity(current, candidate);
  final projected = _projectCalendarBookings(
    current,
    candidate,
    RecurrenceWorkBudget(maxWork: 200000),
    events,
  );
  if (projected.failure case final failure?) return {...identities, ...failure};
  return {
    ...identities,
    ..._compareCoveragePartitions(
      _partitionCalendarCoverage(
        projected.before.map((row) => row.interval).toList(),
      ),
      _partitionCalendarCoverage(
        projected.after.map((row) => row.interval).toList(),
      ),
    ),
    'changedBookingEvents': projected.changed,
  };
}

typedef _OccupiedBooking = ({
  String event,
  String original,
  AvailabilityInterval interval,
});

typedef _CoverageBookings = ({
  List<_OccupiedBooking> before,
  List<_OccupiedBooking> after,
  List<String> changed,
  Map<String, Object>? failure,
});

_CoverageBookings _projectCalendarBookings(
  _ReviewedArtifact current,
  _ReviewedArtifact candidate,
  RecurrenceWorkBudget work,
  Map<String, BookingHorizon> events,
) {
  _CoverageBookings blocked(String reason, {String? event}) => (
    before: const [],
    after: const [],
    changed: const [],
    failure: {'outcome': 'blocked', 'reason': reason, 'blockedEvent': ?event},
  );

  if (events.length > 256 ||
      events.keys.any((id) => id.isEmpty || id.length > 128)) {
    return blocked('sourceLimit');
  }
  final before = <_OccupiedBooking>[];
  final after = <_OccupiedBooking>[];
  final changed = <String>[];
  final window = _availabilityProofWindow();
  for (final id in events.keys.toList()..sort()) {
    final booking = events[id]!;
    if (booking.status == BookingHorizonStatus.cancelled ||
        booking.transparent) {
      continue;
    }
    final _RecurringSpanProjection old;
    final _RecurringSpanProjection next;
    try {
      (old, next) = booking._project(current, candidate, work);
    } on FormatException {
      return blocked('invalidEventInputs', event: id);
    } on ArgumentError {
      return blocked('invalidEventInputs', event: id);
    }
    if (old.spans == null || next.spans == null) {
      return blocked('eventProjectionBlocked', event: id);
    }
    final kind = booking.status == BookingHorizonStatus.tentative
        ? AvailabilityKind.tentative
        : AvailabilityKind.busy;
    final cancelled = booking._cancelledKeys;
    final cutoff = booking._cutoffKey;
    Map<String, UtcWindow>? collect(
      Map<String, _RecurringUtcSpan> spans,
      List<_OccupiedBooking> bookings,
    ) {
      final occupied = <String, UtcWindow>{};
      for (final entry in spans.entries) {
        final span = entry.value;
        if (span.start == null ||
            span.endExclusive == null ||
            cancelled.contains(entry.key) ||
            (cutoff != null && entry.key.compareTo(cutoff) >= 0)) {
          continue;
        }
        final clipped = UtcWindow(
          start: DateTime.parse(span.start!),
          end: DateTime.parse(span.endExclusive!),
        ).intersection(window);
        if (clipped == null) continue;
        if (bookings.length == 5000) return null;
        bookings.add((
          event: id,
          original: entry.key,
          interval: AvailabilityInterval(window: clipped, kind: kind),
        ));
        occupied[entry.key] = clipped;
      }
      return occupied;
    }

    final currentOccupied = collect(old.spans!, before);
    final candidateOccupied = collect(next.spans!, after);
    if (currentOccupied == null || candidateOccupied == null) {
      return blocked('projectedBookingLimit', event: id);
    }
    if (currentOccupied.length != candidateOccupied.length ||
        currentOccupied.entries.any(
          (entry) => candidateOccupied[entry.key] != entry.value,
        )) {
      changed.add(id);
    }
  }

  return (before: before, after: after, changed: changed, failure: null);
}

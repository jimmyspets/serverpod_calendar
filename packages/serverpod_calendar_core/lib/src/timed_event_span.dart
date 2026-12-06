import 'calendar_duration.dart';
import 'named_zone_resolver.dart';
import 'timed_value.dart';
import 'utc_arithmetic.dart';
import 'utc_event_span.dart';
import 'utc_window.dart';

/// Preserved UTC or zoned event bounds, including an omitted-end point.
final class TimedEventSpan {
  TimedEventSpan({
    required TimedValue start,
    TimedValue? end,
    CalendarDuration? duration,
  }) : this._(null, start: start, end: end, duration: duration);

  TimedEventSpan._(
    this._resolver, {
    required this.start,
    this.end,
    this.duration,
  }) {
    start.civil.date.requireOrdinary('start');
    if (end != null && duration != null) {
      throw ArgumentError('End and duration are exclusive');
    }
    if (end != null && !start.sameProfile(end!)) {
      throw ArgumentError('End must use the start temporal profile');
    }
    if (duration != null && (duration!.sign < 0 || duration!.isZero)) {
      throw ArgumentError('Event duration must be positive');
    }
    final finish = endExclusive;
    if (start.zoneId == null) TimedValue.utcEnd(finish);
    if ((end != null || duration != null) && !finish.isAfter(start.instant)) {
      throw ArgumentError('Event end must follow start');
    }
  }
  final TimedValue start;
  final TimedValue? end;
  final CalendarDuration? duration;
  final NamedZoneResolver? _resolver;
  DateTime get endExclusive =>
      end?.instant ?? (duration == null ? start.instant : _addDuration(start));
  BigInt get elapsedMicroseconds =>
      utcMicroseconds(endExclusive) - utcMicroseconds(start.instant);
  bool get isPoint => end == null && duration == null;
  UtcEventSpan get resolved => isPoint
      ? UtcEventSpan.projected(start: start.instant)
      : UtcEventSpan.projected(start: start.instant, end: endExclusive);
  bool occursIn(UtcWindow window) => resolved.occursIn(window);

  /// RRULE instances inherit exact length for explicit end, nominal units for
  /// DURATION. The resolved projection never replaces the preserved template.
  UtcEventSpan projectAt(TimedValue value) {
    value.civil.date.requireOrdinary("occurrenceStart");
    if (!start.sameProfile(value)) {
      throw ArgumentError('Different temporal profiles');
    }
    if (isPoint) return UtcEventSpan.projected(start: value.instant);
    final finish = duration != null
        ? _addDuration(value)
        : utcFromMicroseconds(
            utcMicroseconds(value.instant) + elapsedMicroseconds,
          );
    // Duration application validates zone endpoints. Exact-end propagation must
    // also prove coverage; do not re-resolve a later-fold endpoint.
    if (value.zoneId != null) {
      final resolver = _resolver;
      if (resolver == null) {
        validateZonedInstant(finish, value.zoneId!);
      } else {
        resolver.localAt(finish, zoneId: value.zoneId!);
      }
    } else {
      TimedValue.utcEnd(finish);
    }
    return UtcEventSpan.projected(start: value.instant, end: finish);
  }

  DateTime _addDuration(TimedValue value) {
    final resolver = _resolver;
    return resolver == null
        ? value.add(duration!)
        : duration!.addToZoned(
            value.civil,
            zoneId: value.zoneId!,
            resolver: resolver,
          );
  }

  @override
  bool operator ==(Object other) =>
      other is TimedEventSpan &&
      start == other.start &&
      end == other.end &&
      duration == other.duration;
  @override
  int get hashCode => Object.hash(start, end, duration);
}

/// Internal span construction with one explicitly selected timezone artifact.
TimedEventSpan timedEventSpanForArtifact({
  required ZoneResolution start,
  ZoneResolution? end,
  CalendarDuration? duration,
  required NamedZoneResolver resolver,
}) => TimedEventSpan._(
  resolver,
  start: timedValueForZoneResolution(start),
  end: end == null ? null : timedValueForZoneResolution(end),
  duration: duration,
);

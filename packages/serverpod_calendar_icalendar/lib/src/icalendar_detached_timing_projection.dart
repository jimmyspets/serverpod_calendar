part of 'icalendar_event_calendar.dart';

/// The outgoing instance REQUEST and the corresponding complete REQUEST.
final class IcalendarDetachedTimingProjection {
  const IcalendarDetachedTimingProjection._(this.detached, this.complete);

  final IcalendarSchedulingMessage detached, complete;
}

/// Replaces the timing of one already published detached REQUEST component.
///
/// [originalStart] is a [CalendarDate] or [TimedValue]. [replacement] is an
/// explicitly bounded [DateEventSpan] or [TimedEventSpan] in the same profile.
/// The supplied sequence must increase and the whole-second UTC stamp must
/// not precede the selected component's stamp. No versions are allocated here.
IcalendarDetachedTimingProjection projectIcalendarDetachedTimingRequest({
  required IcalendarSchedulingMessage published,
  required Object originalStart,
  required Object replacement,
  required int sequence,
  required DateTime stamp,
  IcalendarSyntaxLimits syntaxLimits = const IcalendarSyntaxLimits(),
  IcalendarComponentLimits limits = const IcalendarComponentLimits(),
  RecurrenceWorkBudget? sharedWorkBudget,
}) {
  limits.validate();
  final budget = componentGuard(
    () => ComponentBudget(limits, sharedWorkBudget: sharedWorkBudget),
  );
  serializeIcalendarSyntax(published.source, limits: syntaxLimits);
  if (published.events.length > limits.maxEvents) {
    componentFail(IcalendarComponentError.limitExceeded);
  }
  if (published.method != IcalendarSchedulingMethod.request ||
      (originalStart is! CalendarDate && originalStart is! TimedValue)) {
    componentFail(IcalendarComponentError.invalidValue);
  }
  final master = published.events
      .where((event) => !event.isOverride)
      .singleOrNull;
  final selected = published.events
      .where((event) => originalStart == event.originalStart)
      .singleOrNull;
  if (master == null ||
      master.recurrence == null ||
      selected == null ||
      selected.isThisAndFuture ||
      sequence <= (selected.sequence ?? 0) ||
      sequence > 2147483647 ||
      stamp.isBefore(selected.stamp)) {
    componentFail(IcalendarComponentError.invalidValue);
  }

  final timing = componentGuard(() {
    final stampValue = serializeIcalendarDateTime(TimedValue.utc(stamp));
    final (start, end, duration) = switch ((originalStart, replacement)) {
      (CalendarDate(), DateEventSpan span)
          when span != selected.dateSpan &&
              (span.end != null || span.duration != null) =>
        (span.start, span.end, span.duration),
      (TimedValue original, TimedEventSpan span)
          when original.sameProfile(span.start) &&
              span != selected.timedSpan &&
              !span.isPoint =>
        (span.start, span.end, span.duration),
      _ => componentFail(IcalendarComponentError.invalidValue),
    };
    return (
      stampValue,
      [
        _detachedTimingProperty('DTSTART', start),
        if (end != null) _detachedTimingProperty('DTEND', end),
        if (duration != null)
          IcalendarSyntaxProperty(
            'DURATION',
            serializeIcalendarDuration(duration),
          ),
      ],
    );
  });

  const replaced = {'DTSTART', 'DTEND', 'DURATION', 'SEQUENCE', 'DTSTAMP'};
  final updated = IcalendarSyntaxComponent(selected.source.name, [
    for (final entry in selected.source.entries)
      if (entry is IcalendarSyntaxProperty && entry.canonicalName == 'DTSTART')
        ...timing.$2
      else if (entry is! IcalendarSyntaxProperty ||
          !replaced.contains(entry.canonicalName))
        entry,
    IcalendarSyntaxProperty('SEQUENCE', '$sequence'),
    IcalendarSyntaxProperty('DTSTAMP', timing.$1),
  ]);
  final envelope = published.source.components.single;
  IcalendarSchedulingMessage validate(Iterable<IcalendarSyntaxEntry> entries) =>
      validateIcalendarSchedulingMessage(
        IcalendarSyntaxDocument([
          IcalendarSyntaxComponent(envelope.name, entries),
        ]),
        syntaxLimits: syntaxLimits,
        limits: limits,
        sharedWorkBudget: budget.sharedWork,
      );

  final complete = validate([
    for (final entry in envelope.entries)
      identical(entry, selected.source) ? updated : entry,
  ]);
  componentGuard(() => _validateDetachedSeriesTiming(complete, budget));
  final zoneId = selected.originalTime?.zoneId;
  final zone = zoneId == null ? null : published.timeZones[zoneId]?.source;
  final detached = validate([
    ...envelope.entries.whereType<IcalendarSyntaxProperty>(),
    ?zone,
    updated,
  ]);
  final actual = detached.events.single;
  if (actual.originalStart != originalStart ||
      (actual.dateSpan ?? actual.timedSpan) != replacement) {
    componentFail(IcalendarComponentError.invalidValue);
  }
  return IcalendarDetachedTimingProjection._(detached, complete);
}

IcalendarSyntaxProperty _detachedTimingProperty(String name, Object value) {
  final exclusiveEnd = name == 'DTEND';
  if (value is CalendarDate) {
    return IcalendarSyntaxProperty(
      name,
      serializeIcalendarDate(value, exclusiveEnd: exclusiveEnd),
      parameters: [
        IcalendarSyntaxParameter('VALUE', ['DATE']),
      ],
    );
  }
  final time = value as TimedValue;
  return IcalendarSyntaxProperty(
    name,
    serializeIcalendarDateTime(time, exclusiveEnd: exclusiveEnd),
    parameters: [
      if (time.zoneId case final zone?)
        IcalendarSyntaxParameter('TZID', [zone]),
    ],
  );
}

void _validateDetachedSeriesTiming(
  IcalendarSchedulingMessage value,
  ComponentBudget budget,
) {
  final master = value.events.singleWhere((event) => !event.isOverride);
  final singles = value.events.where(
    (event) => event.isOverride && !event.isThisAndFuture,
  );
  final ranges = value.events.where((event) => event.isThisAndFuture);
  final limits = budget.limits;
  if (master.dateSpan case final span?) {
    final base = DateEventExceptionSet(
      series: DateEventSeries(
        recurrence: master.recurrence!.dateSet!,
        span: span,
      ),
      exceptions: [
        for (final event in singles)
          DateEventException.replace(
            originalStart: event.originalDate!,
            replacement: event.dateSpan!,
          ),
      ],
      maxExceptions: limits.maxOverridesPerEvent,
      maxValidationCandidateDays: limits.maxCandidates,
      maxValidationRuleOccurrences: limits.maxValidationOccurrences,
      maxValidationResults: limits.maxValidationOccurrences,
      sharedWorkBudget: budget.sharedWork,
    );
    DateEventRangeSet(
      base: base,
      changes: [
        for (final event in ranges)
          DateEventRangeChange(
            originalStart: event.originalDate!,
            replacement: event.dateSpan!,
          ),
      ],
      maxRangeChanges: limits.maxOverridesPerEvent,
      maxValidationCandidateDays: limits.maxCandidates,
      maxValidationRuleOccurrences: limits.maxValidationOccurrences,
      maxValidationResults: limits.maxValidationOccurrences,
      sharedWorkBudget: budget.sharedWork,
    );
    return;
  }
  TimedEventSeries(
    recurrence: master.recurrence!.timedSet!,
    span: master.timedSpan!,
    exceptions: [
      for (final event in singles)
        TimedEventException.replace(event.originalTime!, event.timedSpan!),
    ],
    changes: [
      for (final event in ranges)
        TimedEventRangeChange(
          originalStart: event.originalTime!,
          replacement: event.timedSpan!,
        ),
    ],
    maxChanges: limits.maxOverridesPerEvent,
    maxValidationCandidateWork: limits.maxCandidates,
    maxValidationOccurrences: limits.maxValidationOccurrences,
    sharedWorkBudget: budget.sharedWork,
  );
}

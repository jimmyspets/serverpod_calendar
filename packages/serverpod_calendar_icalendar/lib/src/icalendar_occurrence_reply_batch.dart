part of 'icalendar_event_calendar.dart';

enum IcalendarOccurrenceReplyChoice { accepted, tentative, declined }

/// A source match for one DATE or timed original, without any trust claim.
final class IcalendarOccurrenceReplySource {
  const IcalendarOccurrenceReplySource._(
    this.originalStart,
    this.message,
    this.component,
  );

  /// Exact [CalendarDate] or [TimedValue] identity before any timing move.
  final Object originalStart;
  final IcalendarSchedulingMessage message;
  final IcalendarSchedulingEvent component;
}

final class IcalendarOccurrenceReplyBatch {
  IcalendarOccurrenceReplyBatch._(
    this.message,
    List<int> bytes,
    List<IcalendarOccurrenceReplySource> sources,
  ) : bytes = List.unmodifiable(bytes),
      sources = List.unmodifiable(sources);

  final IcalendarSchedulingMessage message;
  final List<int> bytes;
  final List<IcalendarOccurrenceReplySource> sources;
}

/// Builds one minimal REPLY component. The enclosing message must be validated
/// separately, including the named zone and method profile.
IcalendarSyntaxComponent createIcalendarMinimalReplyEvent({
  required String uid,
  required String organizer,
  required String attendee,
  required IcalendarOccurrenceReplyChoice choice,
  required DateTime stamp,
  Object? originalStart,
  int? sequence,
}) => IcalendarSyntaxComponent('VEVENT', [
  IcalendarSyntaxProperty('UID', encodeIcalendarText(uid)),
  IcalendarSyntaxProperty(
    'DTSTAMP',
    serializeIcalendarDateTime(TimedValue.utc(stamp)),
  ),
  if (originalStart != null) _replyOriginalProperty(originalStart),
  if (sequence != null) IcalendarSyntaxProperty('SEQUENCE', '$sequence'),
  IcalendarSyntaxProperty('ORGANIZER', organizer),
  IcalendarSyntaxProperty(
    'ATTENDEE',
    attendee,
    parameters: [
      IcalendarSyntaxParameter('PARTSTAT', [choice.name.toUpperCase()]),
    ],
  ),
]);

IcalendarSyntaxProperty _replyOriginalProperty(Object original) =>
    switch (original) {
      CalendarDate value => IcalendarSyntaxProperty(
        'RECURRENCE-ID',
        serializeIcalendarDate(value),
        parameters: [
          IcalendarSyntaxParameter('VALUE', ['DATE']),
        ],
      ),
      TimedValue value => IcalendarSyntaxProperty(
        'RECURRENCE-ID',
        serializeIcalendarDateTime(value),
        parameters: [
          if (value.zoneId case final zone?)
            IcalendarSyntaxParameter('TZID', [zone]),
        ],
      ),
      _ => throw ArgumentError('Expected a DATE or timed original'),
    };

const _replyBatchMaxWork = 200000;
const _replyBatchRuleLimit = 10000;

/// Projects one finite recurring suffix as a minimal REPLY with exact source
/// versions. The caller supplies current notices and still-active cutoffs.
/// This proof does not discover history, infer restoration, or send anything.
IcalendarOccurrenceReplyBatch projectIcalendarOccurrenceReplyBatch({
  required IcalendarSchedulingMessage request,
  required Object firstOriginal,
  required Object lastOriginal,
  required String attendee,
  required IcalendarOccurrenceReplyChoice choice,
  required DateTime stamp,
  Iterable<IcalendarSchedulingMessage> notices = const [],
  Iterable<IcalendarSchedulingMessage> activeRangeCancellations = const [],
  int maxNotices = 64,
  int maxBytes = 262144,
  int maxReplyBytes = 32768,
  int maxComponents = 1000,
  int maxZones = 32,
  RecurrenceWorkBudget? sharedWorkBudget,
}) {
  RangeError.checkValueInInterval(maxNotices, 0, 64);
  RangeError.checkValueInInterval(maxBytes, 1, 262144);
  RangeError.checkValueInInterval(maxReplyBytes, 1, 32768);
  RangeError.checkValueInInterval(maxComponents, 1, 1000);
  RangeError.checkValueInInterval(maxZones, 0, 32);
  final work =
      sharedWorkBudget ?? RecurrenceWorkBudget(maxWork: _replyBatchMaxWork);
  if (work.maxWork > _replyBatchMaxWork) {
    throw ArgumentError('Invalid REPLY batch work bound');
  }
  TimedValue.utc(stamp);
  if (firstOriginal is! CalendarDate && firstOriginal is! TimedValue ||
      lastOriginal is! CalendarDate && lastOriginal is! TimedValue) {
    throw ArgumentError('Expected DATE or timed originals');
  }
  final syntax = IcalendarSyntaxLimits(
    maxBytes: maxBytes,
    maxComponents: maxComponents,
  );
  var inputBytes = 0, components = 0, zones = 0, noticeCount = 0;
  void chargeComponent(IcalendarSyntaxComponent component) {
    work.charge();
    if (++components > maxComponents ||
        component.canonicalName == 'VTIMEZONE' && ++zones > maxZones) {
      throw const RecurrenceLimitException('replyBatchComponents');
    }
    for (final child
        in component.entries.whereType<IcalendarSyntaxComponent>()) {
      chargeComponent(child);
    }
  }

  IcalendarSchedulingMessage validate(IcalendarSchedulingMessage packet) {
    final encoded = serializeIcalendarSyntax(packet.source, limits: syntax);
    inputBytes += encoded.length;
    _chargeReplyBytes(encoded, work);
    if (inputBytes > maxBytes) {
      throw const RecurrenceLimitException('replyBatchInputBytes');
    }
    for (final component in packet.source.components) {
      chargeComponent(component);
    }
    return validateIcalendarSchedulingMessage(
      packet.source,
      syntaxLimits: syntax,
      sharedWorkBudget: work,
    );
  }

  final basis = validate(request);
  if (basis.method != IcalendarSchedulingMethod.request) {
    throw ArgumentError('A recurring REQUEST is required');
  }
  final master = basis.events.where((e) => !e.isOverride).singleOrNull;
  final recurrence = master?.recurrence;
  if (master == null || recurrence == null) {
    throw ArgumentError('Expected one recurring master');
  }
  final roster = _replyRoster(master, attendee, work);
  final organizer = master.participants.organizer!.address;

  // Apply the existing complete calendar semantics, including the validity of
  // every supplied bundled override. The scheduling source remains untouched.
  final root = basis.source.components.single;
  validateIcalendarEventCalendar(
    IcalendarSyntaxDocument([
      IcalendarSyntaxComponent(
        root.name,
        root.entries.where(
          (entry) =>
              entry is! IcalendarSyntaxProperty ||
              entry.canonicalName != 'METHOD',
        ),
      ),
    ]),
    syntaxLimits: syntax,
    sharedWorkBudget: work,
  );
  final originals = _finiteReplyOriginals(recurrence, work);
  final members = <Object>{};
  var firstIndex = -1;
  for (var i = 0; i < originals.length; i++) {
    work.charge();
    final original = originals[i];
    if (!members.add(original)) {
      throw StateError('Duplicate generated original');
    }
    if (original == firstOriginal) firstIndex = i;
  }
  if (firstIndex < 0 ||
      firstIndex == originals.length - 1 ||
      originals.last != lastOriginal) {
    throw ArgumentError(
      'Expected exact endpoints of a finite recurring suffix',
    );
  }
  if (originals.length - firstIndex > 64) {
    throw const RecurrenceLimitException('replyBatchOriginals');
  }

  final singles = <Object, IcalendarOccurrenceReplySource>{};
  final ranges = <Object, IcalendarOccurrenceReplySource>{};
  final cutoffs = <Object>{};
  void add(
    IcalendarSchedulingMessage message,
    IcalendarSchedulingEvent event, {
    bool cutoff = false,
  }) {
    final original = event.originalStart;
    final sourceRoster = _replyRoster(event, attendee, work);
    final cancellation = message.method == IcalendarSchedulingMethod.cancel;
    if (original == null ||
        !members.contains(original) ||
        message.uid != basis.uid ||
        event.recurrence != null ||
        event.participants.organizer?.address != organizer ||
        !roster.containsAll(sourceRoster) ||
        !cancellation && sourceRoster.length != roster.length ||
        cutoff != (event.isThisAndFuture && cancellation) ||
        cancellation && event.status != IcalendarEventStatus.cancelled) {
      throw ArgumentError('Unsupported correlated occurrence source');
    }
    if (cutoff) {
      if (!cutoffs.add(original)) {
        throw ArgumentError('Duplicate cancellation cutoff');
      }
      return;
    }
    final collection = event.isThisAndFuture ? ranges : singles;
    if (collection.containsKey(original)) {
      throw ArgumentError('Duplicate occurrence source');
    }
    collection[original] = IcalendarOccurrenceReplySource._(
      original,
      message,
      event,
    );
  }

  for (final event in basis.events.where((e) => e.isOverride)) {
    add(basis, event);
  }
  void addNotice(IcalendarSchedulingMessage input, {required bool cutoff}) {
    work.charge();
    if (++noticeCount > maxNotices) {
      throw const RecurrenceLimitException('replyBatchNotices');
    }
    final checked = validate(input);
    if (basis.events.length != 1 ||
        checked.events.length != 1 ||
        (checked.method != IcalendarSchedulingMethod.request &&
            checked.method != IcalendarSchedulingMethod.cancel)) {
      throw ArgumentError('Unsupported linked occurrence history');
    }
    add(checked, checked.events.single, cutoff: cutoff);
  }

  for (final notice in notices) {
    addNotice(notice, cutoff: false);
  }
  for (final cutoff in activeRangeCancellations) {
    addNotice(cutoff, cutoff: true);
  }

  if (cutoffs.any((cutoff) => _replyOriginalOrder(cutoff, lastOriginal) <= 0)) {
    throw ArgumentError('Recurring suffix contains a cancelled original');
  }
  final orderedRanges = ranges.keys.toList()..sort(_replyOriginalOrder);
  var rangeIndex = 0;
  IcalendarOccurrenceReplySource? range;
  final sources = <IcalendarOccurrenceReplySource>[];
  for (final original in originals.skip(firstIndex)) {
    work.charge();
    while (rangeIndex < orderedRanges.length &&
        _replyOriginalOrder(orderedRanges[rangeIndex], original) <= 0) {
      work.charge();
      range = ranges[orderedRanges[rangeIndex++]];
    }
    final selected = singles[original] ?? range;
    final event = selected?.component ?? master;
    final message = selected?.message ?? basis;
    if (message.method == IcalendarSchedulingMethod.cancel ||
        event.status == IcalendarEventStatus.cancelled) {
      throw ArgumentError('Recurring suffix contains a cancelled original');
    }
    sources.add(IcalendarOccurrenceReplySource._(original, message, event));
  }

  final replySyntax = IcalendarSyntaxLimits(
    maxBytes: maxReplyBytes,
    maxComponents: maxComponents,
  );
  final document = IcalendarSyntaxDocument([
    IcalendarSyntaxComponent('VCALENDAR', [
      IcalendarSyntaxProperty('VERSION', '2.0'),
      IcalendarSyntaxProperty(
        'PRODID',
        '-//Serverpod calendar attendee response//EN',
      ),
      IcalendarSyntaxProperty('METHOD', 'REPLY'),
      if (firstOriginal is TimedValue && firstOriginal.zoneId != null)
        createIcalendarTimeZone(firstOriginal.zoneId!),
      for (final source in sources)
        createIcalendarMinimalReplyEvent(
          uid: basis.uid,
          organizer: organizer,
          attendee: attendee,
          choice: choice,
          stamp: stamp,
          originalStart: source.originalStart,
          sequence: source.component.sequence,
        ),
    ]),
  ]);
  final bytes = serializeIcalendarSyntax(document, limits: replySyntax);
  _chargeReplyBytes(bytes, work);
  final reply = parseIcalendarSchedulingMessage(
    bytes,
    syntaxLimits: replySyntax,
    sharedWorkBudget: work,
  );
  if (reply.method != IcalendarSchedulingMethod.reply ||
      reply.uid != basis.uid ||
      reply.events.length != sources.length) {
    throw StateError('Invalid REPLY batch projection');
  }
  for (var i = 0; i < sources.length; i++) {
    work.charge();
    final event = reply.events[i], source = sources[i];
    if (event.originalStart != source.originalStart ||
        event.isThisAndFuture ||
        event.stamp != stamp ||
        event.sequence != source.component.sequence ||
        event.participants.organizer?.address != organizer ||
        event.participants.attendees.single.address != attendee ||
        event.participants.attendees.single.participationStatus !=
            choice.name.toUpperCase()) {
      throw StateError('REPLY batch changed a projected component');
    }
  }
  return IcalendarOccurrenceReplyBatch._(reply, bytes, sources);
}

void _chargeReplyBytes(List<int> bytes, RecurrenceWorkBudget work) {
  for (var i = 0; i < bytes.length; i += 64) {
    work.charge();
  }
}

Set<String> _replyRoster(
  IcalendarSchedulingEvent event,
  String attendee,
  RecurrenceWorkBudget work,
) {
  final participants = event.participants;
  if (participants.organizer == null ||
      participants.organizer!.sentBy != null ||
      participants.attendees.length > 64) {
    throw ArgumentError('Unsupported participant claims');
  }
  final roster = <String>{};
  for (final claim in participants.attendees) {
    work.charge();
    if (claim.sentBy != null ||
        claim.delegatedFrom.isNotEmpty ||
        claim.delegatedTo.isNotEmpty ||
        claim.participationStatus?.toUpperCase() == 'DELEGATED' ||
        !roster.add(claim.address)) {
      throw ArgumentError('Unsupported attendee claims');
    }
  }
  if (!roster.contains(attendee)) {
    throw ArgumentError('Expected exact attendee claim');
  }
  return roster;
}

int _replyOriginalOrder(Object a, Object b) => switch ((a, b)) {
  (CalendarDate a, CalendarDate b) => a.compareTo(b),
  (TimedValue a, TimedValue b) => a.compareTo(b),
  _ => throw ArgumentError('Original profiles differ'),
};

List<Object> _finiteReplyOriginals(
  IcalendarEventRecurrence recurrence,
  RecurrenceWorkBudget work,
) {
  if (recurrence.dateSet case final set?) {
    final from = CalendarDate(year: 1970, month: 1, day: 1);
    final through = CalendarDate(year: 2099, month: 12, day: 31);
    final rule = set.rule;
    if (rule != null && rule.until == null) {
      final count = rule.count;
      if (count == null ||
          DateRecurrenceGenerator()
                  .expand(
                    start: set.start,
                    rule: rule,
                    from: from,
                    through: through,
                    maxCandidateDays: _replyBatchMaxWork,
                    maxResults: _replyBatchRuleLimit,
                    sharedWorkBudget: work,
                  )
                  .length !=
              count) {
        throw ArgumentError('DATE recurrence ending cannot be proven');
      }
    }
    return set.expand(
      from: from,
      through: through,
      maxCandidateDays: _replyBatchMaxWork,
      maxRuleOccurrences: _replyBatchRuleLimit,
      maxResults: _replyBatchRuleLimit,
      sharedWorkBudget: work,
    );
  }
  final set = recurrence.timedSet!;
  final zone = set.start.zoneId;
  var maximum = Duration.zero, minimum = Duration.zero;
  if (zone != null) {
    final resolver = NamedZoneResolver();
    maximum = resolver.maximumOffset(zoneId: zone);
    minimum = maximum - resolver.offsetRange(zoneId: zone);
  }
  final window = UtcWindow(
    start: DateTime.utc(1970).subtract(maximum),
    end: DateTime.utc(2100).subtract(minimum),
  );
  final rule = set.rule;
  // Near the horizon, a zoned UNTIL alone cannot establish coverage of the
  // unsupported next civil year. Keep the existing conservative limit.
  final safeEnd = zone == null
      ? DateTime.utc(2100)
      : DateTime.utc(2099, 12, 30);
  if (rule != null && !(rule.until?.isBefore(safeEnd) ?? false)) {
    final count = rule.count;
    if (count == null ||
        TimedRecurrenceGenerator()
                .expand(
                  start: set.start,
                  rule: rule,
                  window: window,
                  maxCandidateWork: _replyBatchMaxWork,
                  maxResults: _replyBatchRuleLimit,
                  sharedWorkBudget: work,
                )
                .length !=
            count) {
      throw ArgumentError('Timed recurrence ending cannot be proven');
    }
  }
  return set
      .expand(
        window: window,
        maxCandidateWork: _replyBatchMaxWork,
        maxRuleOccurrences: _replyBatchRuleLimit,
        maxResults: _replyBatchRuleLimit,
        sharedWorkBudget: work,
      )
      .toList()
    ..sort();
}

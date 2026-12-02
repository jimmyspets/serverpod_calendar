part of 'event_values.dart';

List<CalendarEventFutureContentRule>? validateEventFutureContent(
  CalendarEventContent content,
  CalendarEventTimingOverrides? timing,
  List<CalendarEventFutureContentRule>? rules, {
  RecurrenceWorkBudget? sharedWorkBudget,
}) {
  if (rules == null || rules.isEmpty) return null;
  if (content.recurrence?.rule == null &&
      (content.recurrence?.inclusions.isEmpty ?? true) &&
      (content.periods?.isEmpty ?? true)) {
    throw ArgumentError('Future content requires recurrence');
  }
  if (rules.length +
          (timing?.singles.length ?? 0) +
          (timing?.future.length ?? 0) +
          (timing?.cancelledFrom == null ? 0 : 1) >
      eventMaxOverrides) {
    throw const RecurrenceLimitException('maxOverrides');
  }
  final budget = EventMetadataBudget();
  final normalized = <CalendarEventFutureContentRule>[];
  for (final rule in rules) {
    final changes = _validatedFutureChanges(rule.changes, stored: true);
    for (final change in changes) {
      budget.charge(change.text);
    }
    normalized.add(rule.copyWith(changes: changes));
  }
  validateEventOverrides(
    content,
    CalendarEventTimingOverrides(
      singles: [
        for (final rule in normalized)
          CalendarEventSingleOverride(
            originalStart: rule.originalStart,
            cancelled: true,
          ),
      ],
      future: [],
    ),
    sharedWorkBudget: sharedWorkBudget,
  );
  return List.unmodifiable(
    normalized..sort(
      (a, b) =>
          _anchorKey(a.originalStart).compareTo(_anchorKey(b.originalStart)),
    ),
  );
}

List<CalendarEventFutureContentChange> _validatedFutureChanges(
  List<CalendarEventFutureContentChange> changes, {
  bool stored = false,
}) {
  if (changes.isEmpty ||
      changes.length > 3 ||
      changes.map((change) => change.field).toSet().length != changes.length) {
    throw ArgumentError('One to three unique content fields required');
  }
  for (final change in changes) {
    final text = change.text;
    if (change.action == CalendarEventFutureContentAction.setValue) {
      if (text == null || text.isEmpty) {
        throw ArgumentError('Set requires text');
      }
      validateCalendarPlainText(
        text,
        maxCodePoints: change.field == CalendarEventContentField.description
            ? 16384
            : 4096,
      );
    } else if (text != null ||
        (stored &&
            change.action == CalendarEventFutureContentAction.removeRule)) {
      throw ArgumentError('Invalid future content action');
    }
  }
  return List.unmodifiable(
    [...changes]..sort((a, b) => a.field.index.compareTo(b.field.index)),
  );
}

List<CalendarEventFutureContentRule>? changeEventFutureContentRules(
  CalendarEventContent content,
  CalendarEventTimingOverrides? timing,
  List<CalendarEventFutureContentRule>? current,
  CalendarEventFutureContentRequest request,
) {
  final changes = _validatedFutureChanges(request.changes);
  final anchor = request.originalStart;
  // Validate membership even when removing an absent rule.
  _profile(content.timing, anchor, anchor: true);
  validateEventOverrides(
    content,
    CalendarEventTimingOverrides(
      singles: [
        CalendarEventSingleOverride(originalStart: anchor, cancelled: true),
      ],
      future: [],
    ),
  );
  final key = _anchorKey(anchor);
  final rules = [...?current];
  final index = rules.indexWhere(
    (rule) => _anchorKey(rule.originalStart) == key,
  );
  final existing = {
    if (index >= 0)
      for (final change in rules[index].changes) change.field: change,
  };
  final cancelled =
      content.status == CalendarEventStatus.cancelled ||
      eventFutureCancelled(timing, anchor) ||
      (timing?.singles.any(
            (own) => own.cancelled && _anchorKey(own.originalStart) == key,
          ) ??
          false);
  for (final change in changes) {
    if (change.action == CalendarEventFutureContentAction.removeRule) {
      existing.remove(change.field);
    } else {
      if (cancelled) {
        throw ArgumentError('Cannot set a rule on a cancelled original');
      }
      existing[change.field] = change;
    }
  }
  if (index >= 0) rules.removeAt(index);
  if (existing.isNotEmpty) {
    rules.add(
      CalendarEventFutureContentRule(
        originalStart: anchor,
        changes: existing.values.toList(),
      ),
    );
  }
  return validateEventFutureContent(content, timing, rules);
}

const eventFutureContentFieldGroups = {
  CalendarEventContentField.summary: CalendarEventFieldGroup.summary,
  CalendarEventContentField.description: CalendarEventFieldGroup.description,
  CalendarEventContentField.location: CalendarEventFieldGroup.location,
};

(CalendarEventOccurrenceContent, List<CalendarEventFutureContentAnchor>?)
resolveEventFutureContent(
  CalendarEventContent master,
  CalendarEventOccurrenceContent? own,
  CalendarEventTiming original,
  List<CalendarEventFutureContentRule>? rules,
  Set<CalendarEventFieldGroup> groups, {
  RecurrenceWorkBudget? work,
}) {
  final content = eventEffectiveOccurrenceContent(master, own);
  if (rules == null || !groups.any(eventOccurrenceContentGroups.contains)) {
    return (content, null);
  }
  final key = _anchorKey(original);
  final controlling =
      <
        CalendarEventContentField,
        (CalendarEventFutureContentChange, CalendarEventTiming)
      >{};
  for (final rule in rules) {
    work?.charge();
    if (_anchorKey(rule.originalStart).compareTo(key) > 0) break;
    for (final change in rule.changes) {
      if (groups.contains(eventFutureContentFieldGroups[change.field])) {
        controlling[change.field] = (change, rule.originalStart);
      }
    }
  }
  final anchors = <CalendarEventFutureContentAnchor>[];
  var effective = content;
  for (final MapEntry(key: field, value: (change, at)) in controlling.entries) {
    final ownValue = switch (field) {
      CalendarEventContentField.summary => own?.summary,
      CalendarEventContentField.description => own?.description,
      CalendarEventContentField.location => own?.location,
    };
    if (ownValue != null) continue;
    anchors.add(
      CalendarEventFutureContentAnchor(field: field, originalStart: at),
    );
    if (change.action == CalendarEventFutureContentAction.followMaster) {
      continue;
    }
    final value = change.text ?? '';
    final parameters =
        effective.textParameters ?? CalendarEventTextParameters();
    effective = switch (field) {
      CalendarEventContentField.summary => effective.copyWith(
        summary: value,
        textParameters: parameters.copyWith(summary: null),
      ),
      CalendarEventContentField.description => effective.copyWith(
        description: value,
        textParameters: parameters.copyWith(description: null),
      ),
      CalendarEventContentField.location => effective.copyWith(
        location: value,
        textParameters: parameters.copyWith(location: null),
      ),
    };
  }
  return (effective, anchors.isEmpty ? null : List.unmodifiable(anchors));
}

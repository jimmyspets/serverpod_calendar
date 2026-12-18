part of 'compare_timezone_artifacts.dart';

Map<String, Object> compareDateTaskHorizonFiles(
  List<String> paths, {
  required DateTaskTiming master,
  required DateRecurrenceSet recurrence,
  List<CalendarDate> retainedOriginals = const [],
  Map<CalendarDate, DateTaskTiming> singles = const {},
  Map<CalendarDate, DateTaskTiming> future = const {},
}) {
  if (paths.length != 4) {
    throw const FormatException(
      'Expected exactly two artifacts and manifests.',
    );
  }
  return compareDateTaskHorizon(
    currentBytes: _read(paths[0], _maxArtifactBytes),
    currentToolchain: jsonDecode(
      utf8.decode(_read(paths[1], _maxManifestBytes)),
    ),
    candidateBytes: _read(paths[2], _maxArtifactBytes),
    candidateToolchain: jsonDecode(
      utf8.decode(_read(paths[3], _maxManifestBytes)),
    ),
    master: master,
    recurrence: recurrence,
    retainedOriginals: retainedOriginals,
    singles: singles,
    future: future,
  );
}

/// DATE task milestones are civil and invariant across timezone artifacts.
/// The report binds both artifacts and never projects a busy interval.
Map<String, Object> compareDateTaskHorizon({
  required Uint8List currentBytes,
  required Object? currentToolchain,
  required Uint8List candidateBytes,
  required Object? candidateToolchain,
  required DateTaskTiming master,
  required DateRecurrenceSet recurrence,
  List<CalendarDate> retainedOriginals = const [],
  Map<CalendarDate, DateTaskTiming> singles = const {},
  Map<CalendarDate, DateTaskTiming> future = const {},
}) {
  if (master.start != recurrence.start ||
      retainedOriginals.length > 256 ||
      recurrence.inclusions.length + recurrence.exclusions.length > 256 ||
      singles.length + future.length > 128 ||
      singles.keys.any(future.containsKey) ||
      [
        ...singles.values,
        ...future.values,
      ].any((timing) => timing.start == null)) {
    throw const FormatException('Invalid recurring DATE task horizon bounds.');
  }
  final retained = {...retainedOriginals, ...singles.keys, ...future.keys};
  if (retained.length > 256) {
    throw const FormatException('Invalid retained task original count.');
  }
  final current = _artifact(currentBytes, currentToolchain, 'Current');
  final candidate = _artifact(candidateBytes, candidateToolchain, 'Candidate');
  final (status, milestones) = _dateTaskMilestones(
    master,
    recurrence,
    retained,
    singles,
    future,
  );
  final summary = {
    'status': status,
    if (milestones != null) ...{
      'occurrences': milestones.length,
      'milestoneDigest': sha256
          .convert(
            utf8.encode(
              jsonEncode([
                for (final entry in milestones.entries)
                  [entry.key, entry.value.start, entry.value.due],
              ]),
            ),
          )
          .toString(),
    },
  };
  return {
    'currentArtifact': {'iana': current.iana, 'sha256': current.digest},
    'candidateArtifact': {'iana': candidate.iana, 'sha256': candidate.digest},
    'profile': 2,
    'current': summary,
    'candidate': summary,
    'outcome': milestones == null ? 'blocked' : 'unchanged',
    if (milestones != null) ...{
      'addedOriginals': 0,
      'removedOriginals': 0,
      'changedMilestones': 0,
    },
  };
}

typedef _DateMilestones = ({String start, String? due});

(String, Map<String, _DateMilestones>?) _dateTaskMilestones(
  DateTaskTiming master,
  DateRecurrenceSet recurrence,
  Set<CalendarDate> retained,
  Map<CalendarDate, DateTaskTiming> singles,
  Map<CalendarDate, DateTaskTiming> future,
) {
  final work = RecurrenceWorkBudget(maxWork: 200000);
  try {
    final starts = recurrence.expand(
      from: CalendarDate(year: 1970, month: 1, day: 1),
      through: CalendarDate(year: 2099, month: 12, day: 31),
      maxCandidateDays: work.maxWork,
      maxRuleOccurrences: 10000,
      maxResults: 10000,
      sharedWorkBudget: work,
    );
    if (!starts.toSet().containsAll(retained)) {
      return ('originalMissing', null);
    }
    final anchors = future.keys.toList()..sort();
    final milestones = <String, _DateMilestones>{};
    var rangeIndex = 0;
    var template = master;
    var shift = 0;
    for (final original in starts) {
      work.charge();
      while (rangeIndex < anchors.length &&
          anchors[rangeIndex].compareTo(original) <= 0) {
        final anchor = anchors[rangeIndex++];
        template = future[anchor]!;
        shift = anchor.daysUntil(template.start!);
      }
      final timing = singles[original] ?? template.at(original.addDays(shift));
      milestones[original.toString()] = (
        start: timing.start!.toString(),
        due: timing.effectiveDue?.toString(),
      );
    }
    return ('projected', milestones);
  } on RecurrenceLimitException {
    return ('workLimit', null);
  } on ArgumentError {
    return ('invalidRecurrence', null);
  }
}

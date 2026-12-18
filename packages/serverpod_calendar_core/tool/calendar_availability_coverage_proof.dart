part of 'compare_timezone_artifacts.dart';

/// Inputs for one availability definition on the same captured calendar.
final class AvailabilityRuleHorizon {
  const AvailabilityRuleHorizon({
    required this.openings,
    this.envelopeBounds = const {},
    this.priority = 0,
    this.closedKind = AvailabilityKind.unavailable,
  });

  final Map<String, AvailabilityOpeningHorizon> openings;
  final Map<String, Object?> envelopeBounds;
  final int priority;
  final AvailabilityKind closedKind;
}

/// Read the artifact pair for the complete calendar availability comparison.
Map<String, Object> compareCalendarAvailabilityCoverageFiles(
  List<String> paths, {
  required Map<String, AvailabilityRuleHorizon> rules,
  required bool fallbackUnavailable,
}) {
  if (paths.length != 4) {
    throw const FormatException(
      'Expected exactly two artifacts and manifests.',
    );
  }
  return compareCalendarAvailabilityCoverage(
    currentBytes: _read(paths[0], _maxArtifactBytes),
    currentToolchain: jsonDecode(
      utf8.decode(_read(paths[1], _maxManifestBytes)),
    ),
    candidateBytes: _read(paths[2], _maxArtifactBytes),
    candidateToolchain: jsonDecode(
      utf8.decode(_read(paths[3], _maxManifestBytes)),
    ),
    rules: rules,
    fallbackUnavailable: fallbackUnavailable,
  );
}

/// Compare the complete background availability partition of one calendar.
/// All rules share a proof budget, and a blocked rule suppresses the partition.
/// The partition excludes event bookings and host authorization.
Map<String, Object> compareCalendarAvailabilityCoverage({
  required Uint8List currentBytes,
  required Object? currentToolchain,
  required Uint8List candidateBytes,
  required Object? candidateToolchain,
  required Map<String, AvailabilityRuleHorizon> rules,
  required bool fallbackUnavailable,
}) {
  final current = _artifact(currentBytes, currentToolchain, 'Current');
  final candidate = _artifact(candidateBytes, candidateToolchain, 'Candidate');
  final identities = {
    'currentArtifact': {'iana': current.iana, 'sha256': current.digest},
    'candidateArtifact': {'iana': candidate.iana, 'sha256': candidate.digest},
    'profile': 2,
  };

  Map<String, Object> blocked(String reason, {String? rule}) => {
    ...identities,
    'outcome': 'blocked',
    'reason': reason,
    'blockedRule': ?rule,
  };

  if (rules.length > 64 ||
      rules.keys.any((id) => id.isEmpty || id.length > 128) ||
      rules.values.fold(0, (total, rule) => total + rule.openings.length) >
          64) {
    return blocked('sourceLimit');
  }

  final work = RecurrenceWorkBudget(maxWork: 200000);
  final before = <AvailabilityDefinition>[];
  final after = <AvailabilityDefinition>[];
  var beforeOpenings = 0;
  var afterOpenings = 0;
  for (final id in rules.keys.toList()..sort()) {
    final rule = rules[id]!;
    if (rule.priority < 0 ||
        rule.priority > 9 ||
        rule.closedKind == AvailabilityKind.free) {
      return blocked('invalidRulePolicy', rule: id);
    }
    final result = _projectAvailabilityHorizon(
      current,
      candidate,
      work,
      rule.openings,
      rule.envelopeBounds,
      priority: rule.priority,
      closedKind: rule.closedKind,
    );
    final oldRule = result.current;
    final newRule = result.candidate;
    if (oldRule == null || newRule == null) {
      return blocked('ruleProjectionBlocked', rule: id);
    }
    beforeOpenings += oldRule.openings.length;
    afterOpenings += newRule.openings.length;
    if (beforeOpenings > 5000 || afterOpenings > 5000) {
      return blocked('projectedOpeningLimit', rule: id);
    }
    before.add(oldRule);
    after.add(newRule);
  }

  final oldCoverage = _calendarAvailabilityPartition(
    before,
    fallbackUnavailable,
  );
  final newCoverage = _calendarAvailabilityPartition(
    after,
    fallbackUnavailable,
  );
  return {
    ...identities,
    'outcome': oldCoverage['digest'] == newCoverage['digest']
        ? 'unchanged'
        : 'changed',
    'current': oldCoverage,
    'candidate': newCoverage,
  };
}

Map<String, Object> _calendarAvailabilityPartition(
  List<AvailabilityDefinition> rules,
  bool fallbackUnavailable,
) {
  final intervals = composeAvailability(
    window: _availabilityProofWindow(),
    definitions: rules,
    fallbackUnavailable: fallbackUnavailable,
    maxDefinitions: 64,
    maxOpenings: 5000,
    // At most two endpoints per rule or opening plus the window endpoints.
    maxOutputIntervals: 10129,
  );
  return _coveragePartitionSummary(intervals);
}

Map<String, Object> _coveragePartitionSummary(
  List<AvailabilityInterval> intervals,
) {
  final rows = [
    for (final interval in intervals)
      [
        interval.window.start.toIso8601String(),
        interval.window.end.toIso8601String(),
        interval.kind.name,
      ],
  ];
  return {
    'intervals': rows.length,
    'digest': sha256.convert(utf8.encode(jsonEncode(rows))).toString(),
  };
}

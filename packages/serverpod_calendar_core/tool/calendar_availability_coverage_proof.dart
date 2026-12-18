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
  final identities = _calendarCoverageArtifactIdentity(current, candidate);
  final projected = _projectCalendarRules(
    current,
    candidate,
    RecurrenceWorkBudget(maxWork: 200000),
    rules,
  );
  if (projected.failure case final failure?) return {...identities, ...failure};
  return {
    ...identities,
    ..._compareCoveragePartitions(
      _calendarAvailabilityPartition(projected.before, fallbackUnavailable),
      _calendarAvailabilityPartition(projected.after, fallbackUnavailable),
    ),
  };
}

typedef _CoverageRules = ({
  List<AvailabilityDefinition> before,
  List<AvailabilityDefinition> after,
  Map<String, Object>? failure,
});

_CoverageRules _projectCalendarRules(
  _ReviewedArtifact current,
  _ReviewedArtifact candidate,
  RecurrenceWorkBudget work,
  Map<String, AvailabilityRuleHorizon> rules,
) {
  _CoverageRules blocked(String reason, {String? rule}) => (
    before: const [],
    after: const [],
    failure: {'outcome': 'blocked', 'reason': reason, 'blockedRule': ?rule},
  );

  if (rules.length > 64 ||
      rules.keys.any((id) => id.isEmpty || id.length > 128) ||
      rules.values.fold(0, (total, rule) => total + rule.openings.length) >
          64) {
    return blocked('sourceLimit');
  }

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
    final _AvailabilityHorizonProjection result;
    try {
      result = _projectAvailabilityHorizon(
        current,
        candidate,
        work,
        rule.openings,
        rule.envelopeBounds,
        priority: rule.priority,
        closedKind: rule.closedKind,
      );
    } on FormatException {
      return blocked('invalidRuleInputs', rule: id);
    } on ArgumentError {
      return blocked('invalidRuleInputs', rule: id);
    }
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

  return (before: before, after: after, failure: null);
}

List<AvailabilityInterval> _calendarAvailabilityPartition(
  List<AvailabilityDefinition> rules,
  bool fallbackUnavailable,
) {
  return composeAvailability(
    window: _availabilityProofWindow(),
    definitions: rules,
    fallbackUnavailable: fallbackUnavailable,
    maxDefinitions: 64,
    maxOpenings: 5000,
    // At most two endpoints per rule or opening plus the window endpoints.
    maxOutputIntervals: 10129,
  );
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

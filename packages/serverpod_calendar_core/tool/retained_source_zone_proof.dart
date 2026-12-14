part of 'compare_timezone_artifacts.dart';

/// Exact named-zone equivalence for retained source validation. Compare
/// daylight as well as offsets because retained calendar output uses both.
final class RetainedSourceZoneProof {
  RetainedSourceZoneProof({
    required Uint8List currentBytes,
    required Object? currentToolchain,
    required Uint8List candidateBytes,
    required Object? candidateToolchain,
  }) : _current = _artifact(currentBytes, currentToolchain, 'Current'),
       _candidate = _artifact(candidateBytes, candidateToolchain, 'Candidate');

  factory RetainedSourceZoneProof.files(List<String> paths) {
    if (paths.length != 4) {
      throw const FormatException(
        'Expected exactly two artifacts and manifests.',
      );
    }
    return RetainedSourceZoneProof(
      currentBytes: _read(paths[0], _maxArtifactBytes),
      currentToolchain: jsonDecode(
        utf8.decode(_read(paths[1], _maxManifestBytes)),
      ),
      candidateBytes: _read(paths[2], _maxArtifactBytes),
      candidateToolchain: jsonDecode(
        utf8.decode(_read(paths[3], _maxManifestBytes)),
      ),
    );
  }

  final _ReviewedArtifact _current;
  final _ReviewedArtifact _candidate;

  String get currentDigest => _current.digest;
  String get currentIana => _current.iana;
  String get candidateDigest => _candidate.digest;
  String get candidateIana => _candidate.iana;

  Map<String, Object> get artifactIdentity =>
      _calendarCoverageArtifactIdentity(_current, _candidate);

  /// Returns a blocker without disclosing exact source zone identities.
  String? blocker(List<String> zones) {
    var changed = false;
    for (final zone in _availabilityZoneKeys(zones)) {
      final current = _current.zones[zone];
      final candidate = _candidate.zones[zone];
      final findings = _availabilityZoneImpact(
        current,
        candidate,
        offsetChanged:
            current != null &&
            candidate != null &&
            !_sameSteps(current.offsets, candidate.offsets),
        daylightChanged:
            current != null &&
            candidate != null &&
            !_sameSteps(current.daylight, candidate.daylight),
      );
      if (findings.contains('currentMissing') ||
          findings.contains('candidateMissing')) {
        return 'sourceZoneMissing';
      }
      if (findings.contains('currentUnknown') ||
          findings.contains('candidateUnknown')) {
        return 'sourceZoneUnknown';
      }
      changed |= !findings.contains('unchanged');
    }
    return changed ? 'sourceZoneChanged' : null;
  }
}

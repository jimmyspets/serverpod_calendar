import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:serverpod_calendar_core/serverpod_calendar_core.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:serverpod_calendar_server/src/availability_import_baseline.dart';
import 'package:serverpod_calendar_server/src/event_protocol_values.dart';
import 'package:serverpod_calendar_server/src/task_source_values.dart';

import '../../../serverpod_calendar_core/tool/compare_timezone_artifacts.dart'
    show RetainedSourceZoneProof;

Future<void> main(List<String> args) async {
  final candidate = args.firstOrNull == '--candidate';
  if (candidate) args = args.skip(1).toList();
  if (args.length != 4) {
    stderr.writeln(
      'Usage: timezone_retained_import_source_proof.dart [--candidate] '
      'OLD.tzf OLD_TOOLCHAIN.json CANDIDATE.tzf CANDIDATE_TOOLCHAIN.json '
      '< PRIVATE_CAPTURE.json',
    );
    exitCode = 64;
    return;
  }
  try {
    final bytes = BytesBuilder(copy: false);
    await for (final chunk in stdin) {
      if (bytes.length + chunk.length > 8 * 1024 * 1024) {
        throw const FormatException(
          'Retained source input exceeds its byte limit.',
        );
      }
      bytes.add(chunk);
    }
    final proof = RetainedImportSourceProof(
      RetainedSourceZoneProof.files(args),
      candidate: candidate,
    );
    final result = proof.capture(jsonDecode(utf8.decode(bytes.takeBytes())));
    stdout.writeln(jsonEncode(result));
  } on FileSystemException {
    stderr.writeln('Could not read the reviewed timezone artifacts.');
    exitCode = 1;
  } on FormatException {
    stderr.writeln('Invalid retained source input or artifact pair.');
    exitCode = 1;
  } on ArgumentError {
    stderr.writeln('Invalid retained source input.');
    exitCode = 1;
  } on TypeError {
    stderr.writeln('Invalid retained source input.');
    exitCode = 1;
  }
}

final _uuidPattern = RegExp(r'^[0-9a-f]{8}-(?:[0-9a-f]{4}-){3}[0-9a-f]{12}$');

bool _isUuid(Object? value) =>
    value is String && _uuidPattern.firstMatch(value)?.end == value.length;

void requireCompiledCurrentArtifact(RetainedSourceZoneProof artifacts) =>
    _requireCompiledArtifact(
      artifacts.currentIana,
      artifacts.currentDigest,
      'Current artifact must match the proof tool build.',
    );

void requireCompiledCandidateArtifact(RetainedSourceZoneProof artifacts) =>
    _requireCompiledArtifact(
      artifacts.candidateIana,
      artifacts.candidateDigest,
      'Candidate artifact must match the proof tool build.',
    );

void _requireCompiledArtifact(String iana, String digest, String mismatch) {
  final version = NamedZoneResolver.dataVersion;
  final compiled = base64Decode(
    NamedZoneResolver.dataIdentityMaterial.substring(version.length + 1),
  );
  if (!version.startsWith('iana-$iana/') ||
      digest != sha256.convert(compiled).toString()) {
    throw FormatException(mismatch);
  }
}

/// Private maintenance evaluation of a captured event or availability data row.
/// The caller supplies authoritative rows from the frozen old database.
final class RetainedImportSourceProof {
  RetainedImportSourceProof(this._artifacts, {bool candidate = false})
    : _candidate = candidate {
    if (candidate) {
      requireCompiledCandidateArtifact(_artifacts);
    } else {
      requireCompiledCurrentArtifact(_artifacts);
    }
  }

  final RetainedSourceZoneProof _artifacts;
  final bool _candidate;

  /// Rebind owner-tool input to both reviewed artifacts before evaluating it.
  Map<String, Object> capture(Object? payload) {
    if (payload is! Map ||
        payload['snapshotJson'] is! String ||
        !_isUuid(payload['upgradeId'])) {
      throw const FormatException('Invalid retained source capture.');
    }
    const counters = [
      'generation',
      'scopeId',
      'scopeRevision',
      'preparationRevision',
    ];
    for (final key in counters) {
      final value = payload[key];
      if (value is! int || value < 1 || value > 9007199254740991) {
        throw const FormatException(
          'Invalid retained source capture revision.',
        );
      }
    }
    final encoded = payload['snapshotJson'] as String;
    if (encoded.length > 8 * 1024 * 1024 ||
        sha256.convert(utf8.encode(encoded)).toString() !=
            payload['inputDigest']) {
      throw const FormatException(
        'Retained source capture digest does not match.',
      );
    }
    final expected = _artifacts.artifactIdentity;
    bool sameArtifact(String key) {
      final actual = payload[key];
      final artifact = expected[key] as Map;
      return actual is Map &&
          actual.length == 2 &&
          actual['iana'] == artifact['iana'] &&
          actual['sha256'] == artifact['sha256'];
    }

    if (payload['profile'] != expected['profile'] ||
        !sameArtifact('currentArtifact') ||
        !sameArtifact('candidateArtifact')) {
      throw const FormatException(
        'Retained source capture artifacts do not match.',
      );
    }
    final source = jsonDecode(encoded);
    if (source is! Map ||
        !{'event', 'task', 'availability'}.contains(source['family']) ||
        !_isUuid(source['sourceId']) ||
        source['sourceRevision'] is! int) {
      throw const FormatException('Invalid captured source identity.');
    }
    final revision = source['sourceRevision'] as int;
    RangeError.checkValueInInterval(
      revision,
      1,
      9007199254740991,
      'sourceRevision',
    );
    Map<String, Object> invalidRow() => {
      ...expected,
      'family': source['family'] as String,
      'sourceId': source['sourceId'] as String,
      'sourceRevision': revision,
      'outcome': 'blocked',
      'reason': 'invalidRetainedSource',
    };

    Map<String, Object> result;
    try {
      result = _candidate ? _candidateSnapshot(source) : snapshot(source);
    } on FormatException {
      result = invalidRow();
    } on TypeError {
      result = invalidRow();
    } on ArgumentError {
      result = invalidRow();
    }
    if (result['sourceId'] != source['sourceId']) {
      throw const FormatException(
        'Captured source identity does not match the row.',
      );
    }

    return {
      'upgradeId': payload['upgradeId'] as String,
      for (final key in counters) key: payload[key] as int,
      'inputDigest': payload['inputDigest'] as String,
      if (_candidate) 'validatedArtifact': 'candidate',
      ...result,
    };
  }

  Map<String, Object> _candidateSnapshot(Map source) {
    final row = source['row'] as Map<String, dynamic>;
    final baseline = row['importBaseline'] as Map<String, dynamic>?;
    final target = switch (source['family']) {
      'event' => eventBaselineProfile,
      'task' => taskBaselineProfile,
      'availability' => availabilityBaselineProfile,
      _ => throw const FormatException('Unknown retained source family.'),
    };
    final oldProfile = target.replaceFirst(
      '/iana-${_artifacts.candidateIana}/',
      '/iana-${_artifacts.currentIana}/',
    );
    if (baseline == null || baseline['profile'] != oldProfile) {
      return {
        ..._artifacts.artifactIdentity,
        'family': source['family'] as String,
        'sourceId': source['sourceId'] as String,
        'sourceRevision': source['sourceRevision'] as int,
        'outcome': 'blocked',
        'reason': baseline == null
            ? 'baselineMissing'
            : 'baselineProfileMismatch',
      };
    }
    final result = snapshot({
      ...source,
      'row': {
        ...row,
        'importBaseline': {...baseline, 'profile': target},
      },
    });
    if (result['outcome'] != 'equivalent') return result;
    return {
      ...result,
      'baselineProfile': oldProfile,
      'candidateBaselineProfile': target,
    };
  }

  Map<String, Object> snapshot(Object? payload) {
    if (payload is! Map ||
        payload['row'] is! Map<String, dynamic> ||
        payload['sourceRevision'] is! int) {
      throw const FormatException('Invalid retained source snapshot.');
    }
    final row = payload['row'] as Map<String, dynamic>;
    final revision = payload['sourceRevision'] as int;
    return switch (payload['family']) {
      'event' => event(
        CalendarEventDataRecord.fromJson(row),
        sourceRevision: revision,
      ),
      'availability' => availability(
        CalendarAvailabilityDataRecord.fromJson(row),
        sourceRevision: revision,
      ),
      'task' when payload['hasOccurrenceOrHistory'] is bool => task(
        CalendarTaskDataRecord.fromJson(row),
        sourceRevision: revision,
        hasOccurrenceOrHistory: payload['hasOccurrenceOrHistory'] as bool,
      ),
      _ => throw const FormatException(
        'Invalid retained source family or dependencies.',
      ),
    };
  }

  Map<String, Object> event(
    CalendarEventDataRecord data, {
    required int sourceRevision,
  }) {
    final baseline = data.importBaseline;
    final protocol = data.protocolState;
    return _prove(
      family: 'event',
      id: data.eventId.toString(),
      revision: sourceRevision,
      profile: baseline?.profile,
      expectedProfile: eventBaselineProfile,
      canonical: baseline?.canonicalValue,
      maxBytes: eventBaselineMaxBytes,
      project: (zones) {
        if (protocol == null || data.futureContentRules?.isNotEmpty == true) {
          return 'unsupportedCurrentSource';
        }
        final work = RecurrenceWorkBudget(maxWork: 200000);
        validateEventImportBaseline(
          baseline!,
          data.protocolUid,
          sharedWorkBudget: work,
        );
        final current = eventImportBaseline(
          data.protocolUid,
          data.content,
          data.timingOverrides,
          protocol,
          sharedWorkBudget: work,
        );
        if (current.canonicalValue != baseline.canonicalValue ||
            current.sourceSequence != baseline.sourceSequence) {
          return 'currentSourceChanged';
        }
        zones.timing(data.content.timing);
        zones.recurrence(data.content.recurrence);
        zones.timings(data.content.periods);
        zones.edits(data.timingOverrides);
        zones.timings(
          protocol.overrides.map((override) => override.originalStart),
        );
        return null;
      },
    );
  }

  Map<String, Object> availability(
    CalendarAvailabilityDataRecord data, {
    required int sourceRevision,
  }) {
    final baseline = data.importBaseline;
    final protocol = data.protocolState;
    return _prove(
      family: 'availability',
      id: data.availabilityId.toString(),
      revision: sourceRevision,
      profile: baseline?.profile,
      expectedProfile: availabilityBaselineProfile,
      canonical: baseline?.canonicalValue,
      maxBytes: availabilityBaselineMaxBytes,
      project: (zones) {
        if (protocol == null) return 'unsupportedCurrentSource';
        validateAvailabilityImportBaseline(baseline!, data.protocolUid);
        final current = availabilityImportBaseline(
          data.protocolUid,
          data.content,
          data.timingOverrides,
          protocol,
        );
        if (current.canonicalValue != baseline.canonicalValue ||
            current.sourceSequence != baseline.sourceSequence) {
          return 'currentSourceChanged';
        }
        zones.timing(data.content.validFrom);
        zones.timing(data.content.validUntil);
        for (final opening in data.content.openings) {
          zones.timing(opening.timing);
          zones.recurrence(opening.recurrence);
          zones.timings(opening.periods);
        }
        for (final edit
            in data.timingOverrides ??
                const <CalendarAvailabilityOpeningEdits>[]) {
          zones.edits(edit.overrides);
        }
        for (final opening in protocol.openings) {
          for (final override
              in opening.overrides ??
                  const <CalendarAvailabilityOverrideProtocolState>[]) {
            zones.timing(override.originalStart);
          }
        }
        return null;
      },
    );
  }

  /// The caller checks occurrence and history rows in the captured task scope.
  Map<String, Object> task(
    CalendarTaskDataRecord data, {
    required int sourceRevision,
    required bool hasOccurrenceOrHistory,
  }) {
    final baseline = data.importBaseline;
    final source = data.sourceState;
    return _prove(
      family: 'task',
      id: data.taskId.toString(),
      revision: sourceRevision,
      profile: baseline?.profile,
      expectedProfile: taskBaselineProfile,
      canonical: baseline?.canonicalValue,
      maxBytes: taskBaselineMaxBytes,
      project: (zones) {
        if (source == null ||
            source.nativeMetadataOnly == true ||
            source.occurrences.isNotEmpty ||
            data.cancelledFrom != null ||
            data.hasRecordedProgress == true ||
            hasOccurrenceOrHistory) {
          return 'unsupportedCurrentSource';
        }
        validateTaskImportBaseline(baseline!, data.protocolUid);
        final validated = validateTaskSourceState(data.protocolUid, source);
        final master = validated.master;
        final current = taskImportBaseline(data.protocolUid, validated);
        if (current.canonicalValue != baseline.canonicalValue ||
            current.sourceSequence != baseline.sourceSequence ||
            master.content != data.content ||
            master.progress != data.progress ||
            master.version != data.protocolVersion) {
          return 'currentSourceChanged';
        }
        if (master.content.timing.zoneId case final key?) zones.keys.add(key);
        zones.recurrence(master.content.recurrence);
        return null;
      },
    );
  }

  Map<String, Object> _prove({
    required String family,
    required String id,
    required int revision,
    required String? profile,
    required String expectedProfile,
    required String? canonical,
    required int maxBytes,
    required String? Function(_RetainedZones) project,
  }) {
    RangeError.checkValueInInterval(
      revision,
      1,
      9007199254740991,
      'sourceRevision',
    );
    final identity = {
      ..._artifacts.artifactIdentity,
      'family': family,
      'sourceId': id,
      'sourceRevision': revision,
    };
    Map<String, Object> blocked(String reason) => {
      ...identity,
      'outcome': 'blocked',
      'reason': reason,
    };
    if (profile == null || canonical == null) return blocked('baselineMissing');
    if (profile != expectedProfile) return blocked('baselineProfileMismatch');
    if (canonical.length > maxBytes) return blocked('baselineLimit');
    final bytes = utf8.encode(canonical);
    if (bytes.length > maxBytes) return blocked('baselineLimit');

    final zones = _RetainedZones();
    final String? failure;
    try {
      failure = project(zones) ?? _artifacts.blocker(zones.keys.toList());
    } on RecurrenceLimitException {
      return blocked('baselineLimit');
    } on AvailabilityLimitException {
      return blocked('baselineLimit');
    } on ArgumentError {
      return blocked('invalidRetainedSource');
    } on StateError {
      return blocked('invalidRetainedSource');
    } on FormatException {
      return blocked('invalidRetainedSource');
    } on TypeError {
      return blocked('invalidRetainedSource');
    } on NoSuchMethodError {
      return blocked('invalidRetainedSource');
    } on StackOverflowError {
      return blocked('baselineLimit');
    } on ZoneCoverageException {
      return blocked('sourceZoneUnknown');
    }
    return {
      ...identity,
      'baselineProfile': profile,
      'baselineDigest': sha256.convert(bytes).toString(),
      'outcome': failure == null ? 'equivalent' : 'blocked',
      'reason': ?failure,
    };
  }
}

final class _RetainedZones {
  final keys = <String>{};

  void timing(CalendarEventTiming? value) {
    if (value?.zoneId case final key?) keys.add(key);
  }

  void timings(Iterable<CalendarEventTiming>? values) {
    if (values != null) values.forEach(timing);
  }

  void recurrence(CalendarEventRecurrence? value) {
    timings(value?.inclusions);
    timings(value?.exclusions);
  }

  void edits(CalendarEventTimingOverrides? value) {
    if (value == null) return;
    timing(value.cancelledFrom);
    for (final edit in value.singles) {
      timing(edit.originalStart);
      timing(edit.replacement);
    }
    for (final edit in value.future) {
      timing(edit.originalStart);
      timing(edit.replacement);
    }
  }
}

part of 'calendar_module.dart';

/// A process is admitted for one explicitly pinned database generation.
/// A new generation requires a new admission, even with the same artifact.
final class _TimezoneActivationGate {
  _TimezoneActivationGate(this.generation) : identity = _compiledIdentity {
    RangeError.checkValueInInterval(
      generation,
      1,
      CalendarService._maxRevision,
      'timezoneActivationGeneration',
    );
  }

  final int generation;
  final ({String iana, String digest, int profile}) identity;
  static final _compiledIdentity = _readCompiledIdentity();

  static ({String iana, String digest, int profile}) _readCompiledIdentity() {
    final version = NamedZoneResolver.dataVersion;
    final match = RegExp(
      r'^iana-([0-9]{4}[a-z]{1,3})/timezone-[^/]+/bounded-[^/]+/profile-([1-9][0-9]*)$',
    ).firstMatch(version);
    if (match == null) throw StateError('Invalid compiled timezone identity.');
    final material = NamedZoneResolver.dataIdentityMaterial;
    final bytes = base64Decode(material.substring(version.length + 1));
    return (
      iana: match[1]!,
      digest: sha256.convert(bytes).toString(),
      profile: int.parse(match[2]!),
    );
  }

  Future<CalendarTimezoneActivationRecord> _readLocked(
    Session session,
    Transaction transaction,
  ) async {
    final List<CalendarTimezoneActivationRecord> rows;
    try {
      rows = await CalendarTimezoneActivationRecord.db.find(
        session,
        limit: 2,
        transaction: transaction,
        lockMode: LockMode.forShare,
      );
    } on DatabaseException {
      // Roll back the caller's transaction without disclosing schema details.
      throw _failure(CalendarFailureCode.unavailable);
    }
    if (rows.length != 1) throw _failure(CalendarFailureCode.unavailable);
    return rows.single;
  }

  bool _matches(CalendarTimezoneActivationRecord active, String mode) =>
      active.id == 1 &&
      active.mode == mode &&
      active.generation == generation &&
      active.activeIanaRelease == identity.iana &&
      active.activeArtifactDigest == identity.digest &&
      active.activeCalculationProfile == identity.profile &&
      active.pendingUpgradeId == null &&
      active.candidateIanaRelease == null &&
      active.candidateArtifactDigest == null &&
      active.candidateCalculationProfile == null;

  Future<void> check(Session session, Transaction transaction) async {
    if (!_matches(await _readLocked(session, transaction), 'active')) {
      throw _failure(CalendarFailureCode.unavailable);
    }
  }

  Future<Map<String, Object?>> probeReopen(
    Session session, {
    required UuidValue upgradeId,
    required int preparationRevision,
    required String oldRelease,
    required String oldDigest,
  }) => session.db.transaction((tx) async {
    // The same admission row and predicate used by normal calendar access
    // must describe the compiled candidate with a closed maintenance gate.
    if (generation <= 1 ||
        !_matches(await _readLocked(session, tx), 'maintenance')) {
      throw _failure(CalendarFailureCode.unavailable);
    }
    try {
      final rows = await session.db.unsafeQuery(
        'SELECT public.serverpod_calendar_read_timezone_activation_receipt('
        'CAST(@upgrade AS uuid), @oldGeneration, @revision, @oldRelease, '
        '@oldDigest, @profile, @release, @digest, @profile)::text',
        transaction: tx,
        parameters: QueryParameters.named({
          'upgrade': upgradeId.toString(),
          'oldGeneration': generation - 1,
          'revision': preparationRevision,
          'oldRelease': oldRelease,
          'oldDigest': oldDigest,
          'profile': identity.profile,
          'release': identity.iana,
          'digest': identity.digest,
        }),
      );
      return jsonDecode(rows.single.single as String) as Map<String, Object?>;
    } on DatabaseException {
      throw _failure(CalendarFailureCode.unavailable);
    }
  });
}

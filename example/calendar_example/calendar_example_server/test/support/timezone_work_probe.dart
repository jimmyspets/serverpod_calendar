import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';

/// Test-only coordinated policy and maintenance for the two artifact probes.
final class TimezoneWorkProbe {
  TimezoneWorkProbe._(this.generation, this.spool);

  final int generation;
  final Directory spool;

  static TimezoneWorkProbe? forDatabase(Object? database) {
    final raw = Platform.environment['CALENDAR_TIMEZONE_WORK_GENERATION'];
    if (raw == null) return null;
    final generation = int.tryParse(raw);
    final path = Platform.environment['CALENDAR_TIMEZONE_WORK_SPOOL'];
    if (generation == null ||
        generation < 1 ||
        database is! String ||
        !RegExp(r'^calendar_tz_host_[0-9a-f]{32}$').hasMatch(database) ||
        database != Platform.environment['CALENDAR_TIMEZONE_WORK_DATABASE'] ||
        path == null) {
      throw StateError('Timezone work requires the owned synthetic database.');
    }
    return TimezoneWorkProbe._(generation, Directory(path));
  }

  static CalendarAuthorizationGuarantee guarantee(
    TimezoneWorkProbe? probe,
  ) => probe == null
      ? CalendarAuthorizationGuarantee.freshCheck
      : CalendarAuthorizationGuarantee.coordinated;

  Future<String?> lockPolicy(
    Session session,
    Transaction tx,
    String scope,
    String purpose, {
    String address = '',
    String route = '',
  }) async {
    final rows = await session.db.unsafeQuery(
      'SELECT revision FROM public.calendar_timezone_rehearsal_policy '
      'WHERE scope_key = @scope AND purpose = @purpose '
      'AND address = @address AND route = @route AND allowed FOR SHARE',
      parameters: QueryParameters.named({
        'scope': scope,
        'purpose': purpose,
        'address': address,
        'route': route,
      }),
      transaction: tx,
    );
    return rows.isEmpty
        ? null
        : sha256
              .convert(
                utf8.encode(
                  jsonEncode([
                    scope,
                    purpose,
                    address,
                    route,
                    rows.single.single,
                  ]),
                ),
              )
              .toString();
  }

  Future<String> _requirePolicy(
    Session session,
    Transaction tx,
    String scope,
    String purpose, {
    String address = '',
    String route = '',
  }) async =>
      await lockPolicy(
        session,
        tx,
        scope,
        purpose,
        address: address,
        route: route,
      ) ??
      (throw StateError('Synthetic coordinated authority denied.'));

  Future<Object?> command(
    Session session,
    Map<String, dynamic> input,
    void Function(String) useScope,
    void Function(Map<String, Object?>) paused,
  ) async {
    switch (input['command']) {
      case 'timezone-identity':
        return CalendarModule.compiledTimezoneMaintenanceIdentity();
      case 'timezone-probe':
        return CalendarModule.probeTimezoneReopen(
          session,
          upgradeId: UuidValue.fromString(input['upgrade'] as String),
          preparationRevision: input['generation'] as int,
          oldRelease: input['oldRelease'] as String,
          oldDigest: input['oldDigest'] as String,
        );
      case 'timezone-proof':
        return session.db.transaction((tx) async {
          final work = input['work'] as Map<String, dynamic>;
          useScope(work['scope'] as String);
          return _check(session, tx, input, work);
        });
      case 'timezone-activate':
        final receipt = await session.db.transaction((tx) async {
          final approvals = <String, Map<String, dynamic>>{};
          for (final work
              in (input['work'] as List).cast<Map<String, dynamic>>()) {
            useScope(work['scope'] as String);
            final approval = await _check(session, tx, input, work);
            final id = work['delivery'] as String;
            final family = work['family'] as String;
            switch (work['disposition']) {
              case 'keep':
                final value = {
                  'currentAuthorityDigest': approval,
                  'candidateAuthorityDigest': work['candidateAuthority'],
                };
                switch (family) {
                  case 'organizerAdd' || 'organizerCounterDecline':
                    final grouped = approvals.putIfAbsent(
                      'organizerFollowups',
                      () => {},
                    );
                    (grouped.putIfAbsent(family, () => <String, Object>{})
                            as Map)[id] =
                        value;
                  case 'attendeeResponse' || 'attendeeSuffixResponse':
                    final key = family == 'attendeeResponse'
                        ? 'attendeeResponses'
                        : 'attendeeSuffixResponses';
                    approvals.putIfAbsent(key, () => {})[id] = value;
                  case 'attendeeRefresh' || 'attendeeCounter':
                    final grouped = approvals.putIfAbsent(
                      'attendeeFollowups',
                      () => {},
                    );
                    (grouped.putIfAbsent(family, () => <String, Object>{})
                            as Map)[id] =
                        value;
                  default:
                    throw StateError('Unsupported synthetic keep fixture.');
                }
              case 'accepted' || 'retry' || 'withdraw':
                final grouped = approvals.putIfAbsent(
                  'followupTransport',
                  () => {},
                );
                (grouped.putIfAbsent(family, () => <String, Object>{})
                        as Map)[id] =
                    approval;
              case 'changed':
                final grouped = approvals.putIfAbsent(
                  'followupWithdrawals',
                  () => {},
                );
                (grouped.putIfAbsent(family, () => <String, Object>{})
                    as Map)[id] = {
                  'currentAuthorityDigest': approval,
                  'noHandoffAuditDigest': work['audit'],
                };
              default:
                throw StateError('Unsupported synthetic disposition.');
            }
          }
          final result = await session.db.unsafeQuery(
            'SELECT public.serverpod_calendar_activate_timezone_upgrade('
            'CAST(@upgrade AS uuid), @generation, @generation, '
            'CAST(@current AS jsonb), CAST(@candidate AS jsonb), CAST(@approvals AS jsonb))::text',
            parameters: QueryParameters.named({
              'upgrade': input['upgrade'],
              'generation': input['generation'],
              'current': jsonEncode(input['current']),
              'candidate': jsonEncode(input['candidateArtifact']),
              'approvals': jsonEncode(approvals),
            }),
            transaction: tx,
          );
          if (input['pause'] == 'timezone-before-commit') {
            paused({'phase': 'before-commit'});
            await Completer<void>().future;
          }
          return {
            'receipt': jsonDecode(result.single.single as String),
            'approvals': approvals,
          };
        });
        if (input['pause'] == 'timezone-after-commit') {
          paused({'phase': 'after-commit', ...receipt});
          await Completer<void>().future;
        }
        return receipt;
      default:
        throw StateError('Unknown timezone rehearsal command.');
    }
  }

  Future<String> _check(
    Session session,
    Transaction tx,
    Map<String, dynamic> input,
    Map<String, dynamic> work,
  ) async {
    final upgradeId = UuidValue.fromString(input['upgrade'] as String);
    final admittedGeneration = input['generation'] as int;
    final candidate = input['candidate'] == true;
    final family = work['family'] as String;
    final scope = work['scope'] as String;
    final scopeId = work['scopeId'] as int;
    final deliveryId = UuidValue.fromString(work['delivery'] as String);
    final disposition = work['disposition'] as String;
    final digest = work['inputDigest'] as String;
    final authority = await _requirePolicy(
      session,
      tx,
      scope,
      family,
      address: work['address'] as String,
      route: work['route'] as String,
    );
    const keys =
        'CAST(@upgrade AS uuid), @generation, @scope, @family, CAST(@delivery AS uuid)';
    final parameters = {
      'upgrade': upgradeId.toString(),
      'generation': admittedGeneration,
      'scope': scopeId,
      'family': family,
      'delivery': deliveryId.toString(),
    };
    if (disposition == 'retry' || disposition == 'withdraw') {
      await CalendarModule.checkTimezoneInterruptedFollowupSource(
        session,
        tx,
        upgradeId: upgradeId,
        admittedGeneration: admittedGeneration,
        scopeId: scopeId,
        deliveryId: deliveryId,
        family: family,
        candidate: candidate,
        retry: disposition == 'retry',
        reviewedDigest: digest,
        hostAuthorityDigest: authority,
      );
    } else if (disposition == 'changed' && candidate) {
      await CalendarModule.checkTimezoneFollowupWithdrawalCandidate(
        session,
        tx,
        upgradeId: upgradeId,
        admittedGeneration: admittedGeneration,
        scopeId: scopeId,
        deliveryId: deliveryId,
        family: family,
        reviewedDigest: digest,
      );
    } else if (disposition == 'keep' || disposition == 'changed') {
      final withdrawal = disposition == 'changed'
          ? work['audit'] as String
          : null;
      switch (family) {
        case 'attendeeResponse' || 'attendeeSuffixResponse':
          await CalendarModule.checkTimezoneAttendeeResponse(
            session,
            tx,
            upgradeId: upgradeId,
            admittedGeneration: admittedGeneration,
            scopeId: scopeId,
            deliveryId: deliveryId,
            candidate: candidate,
            finiteSuffix: family == 'attendeeSuffixResponse',
            reviewedDigest: digest,
            hostAuthorityDigest: authority,
            withdrawalAuditDigest: withdrawal,
          );
        case 'attendeeRefresh' || 'attendeeCounter':
          await CalendarModule.checkTimezoneAttendeeFollowup(
            session,
            tx,
            upgradeId: upgradeId,
            admittedGeneration: admittedGeneration,
            scopeId: scopeId,
            deliveryId: deliveryId,
            refresh: family == 'attendeeRefresh',
            candidate: candidate,
            reviewedDigest: digest,
            hostAuthorityDigest: authority,
            withdrawalAuditDigest: withdrawal,
          );
        case 'organizerAdd' || 'organizerCounterDecline':
          await CalendarModule.checkTimezoneOrganizerFollowup(
            session,
            tx,
            upgradeId: upgradeId,
            admittedGeneration: admittedGeneration,
            scopeId: scopeId,
            deliveryId: deliveryId,
            organizerAdd: family == 'organizerAdd',
            candidate: candidate,
            reviewedDigest: digest,
            hostAuthorityDigest: authority,
            withdrawalAuditDigest: withdrawal,
          );
        default:
          throw StateError('Unsupported synthetic source proof.');
      }
    }
    if (candidate || disposition == 'keep' || disposition == 'changed') {
      return authority;
    }
    final report = Map<String, dynamic>.from(work['report'] as Map)
      ..['currentAuthorityDigest'] = authority;
    final audit = work['audit'] as String;
    await session.db.unsafeQuery(
      'SELECT public.serverpod_calendar_stage_timezone_followup_transport('
      '$keys, CAST(@report AS jsonb), @audit)',
      parameters: QueryParameters.named({
        ...parameters,
        'report': jsonEncode(report),
        'audit': audit,
      }),
      transaction: tx,
    );
    return audit;
  }
}

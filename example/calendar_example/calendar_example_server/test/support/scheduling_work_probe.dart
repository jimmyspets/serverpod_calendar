import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_core/serverpod_calendar_core.dart'
    show TimedValue;
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:serverpod_calendar_server/src/event_protocol_values.dart';
import 'package:serverpod_calendar_server/src/event_wire_output.dart';
import 'package:serverpod_calendar_server/src/event_values.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';
import 'package:calendar_example_server/src/generated/serverpod.dart'
    as generated;
import 'package:calendar_example_server/src/scheduling_mime.dart';
import 'package:calendar_example_server/src/imip_mime_input.dart';
import 'package:calendar_example_server/src/imip_ingress.dart';
import 'package:calendar_example_server/src/synthetic_imip_input.dart';

import 'timezone_work_probe.dart';

final class _Host implements CalendarSchedulingHost {
  _Host([this.rehearsal]);
  final TimezoneWorkProbe? rehearsal;
  String scope = '', pause = '';

  @override
  CalendarAuthorizationGuarantee get guarantee =>
      TimezoneWorkProbe.guarantee(rehearsal);
  @override
  Future<CalendarSchedulingAuthority> resolve(
    Session s,
    CalendarHostContext a,
    CalendarEventPolicySnapshot e,
    List<String> p,
    Transaction t,
  ) async => CalendarSchedulingAuthority(
    organizerAddress: 'mailto:organizer@example.invalid',
    authorityRef: a.scopeKey,
    routes: p.map((r) => CalendarSchedulingRoute(r, r)),
  );

  @override
  Future<CalendarAuthorizationVerdict> authorizeMessage(
    Session s,
    CalendarSchedulingPolicyContext c,
    Transaction t,
    CalendarAuthorizationPhase phase,
  ) async {
    if (pause == 'before' &&
        phase == CalendarAuthorizationPhase.finalWrite &&
        (c.suffixMask != null ||
            {
              CalendarSchedulingPublicationKind.rangeCancel,
              CalendarSchedulingPublicationKind.rangeRestore,
              CalendarSchedulingPublicationKind.informationCancel,
              CalendarSchedulingPublicationKind.informationReopen,
              CalendarSchedulingPublicationKind.occurrenceAdd,
            }.contains(c.intent.publicationKind))) {
      stdout.writeln('SCHEDULING_SUBMITTED');
      await Completer<void>().future;
    }
    if (!c.scopeKey.startsWith('scheduling-work-probe:') ||
        c.authority.authorityRef != c.scopeKey) {
      return CalendarAuthorizationVerdict.deny;
    }
    final probe = rehearsal;
    if (probe != null) {
      final purpose =
          c.intent.publicationKind ==
              CalendarSchedulingPublicationKind.occurrenceAdd
          ? 'organizerAdd'
          : 'scheduling';
      for (final route
          in c.recipient == null ? c.authority.routes : [c.recipient!]) {
        if (await probe.lockPolicy(
              s,
              t,
              c.scopeKey,
              purpose,
              address: route.address,
              route: route.routeRef,
            ) ==
            null) {
          return CalendarAuthorizationVerdict.deny;
        }
      }
    }
    return CalendarAuthorizationVerdict.allow;
  }
}

final class _Policy implements CalendarHostPolicy {
  _Policy(this.host);
  final _Host host;
  @override
  CalendarAuthorizationGuarantee get guarantee => host.guarantee;
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw StateError('Unexpected synthetic policy operation');
  @override
  Future<CalendarHostContext> resolveContext(Session session) async =>
      CalendarHostContext(
        principalId: 'synthetic',
        scopeKey: host.scope,
        policyRevision: 'range-command-probe-v1',
      );
  @override
  Future<List<CalendarAuthorizationDecision>> authorizeBatch(
    Session s,
    CalendarHostContext c,
    List<CalendarAuthorizationRequest> requests,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    final probe = host.rehearsal;
    final allowed =
        probe == null ||
        await probe.lockPolicy(s, tx, c.scopeKey, 'scheduling') != null;
    return [
      for (final r in requests)
        CalendarAuthorizationDecision(
          key: r.key,
          verdict:
              allowed &&
                  c.scopeKey == host.scope &&
                  c.scopeKey.startsWith('scheduling-work-probe:')
              ? CalendarAuthorizationVerdict.allow
              : CalendarAuthorizationVerdict.deny,
          discloseMutationReceipt: true,
          disclosedGroups: CalendarFieldGroup.values,
          eventDisclosedGroups: CalendarEventFieldGroup.values,
        ),
    ];
  }
}

final class _Transport implements CalendarSchedulingTransport {
  _Transport({this.counter = false, this.organizerAdd = false, this.rehearsal});
  final TimezoneWorkProbe? rehearsal;
  final bool counter;
  final bool organizerAdd;
  String pause = '';
  @override
  Future<CalendarSchedulingTransportResult> submit(
    Session s,
    CalendarSchedulingSubmission v,
  ) async {
    final mime = composeSyntheticSchedulingMime(
      v,
      requireProtection: false,
      declineCounter: counter,
      organizerAdd: organizerAdd,
    );
    final decoded = parseHostImipMime(
      ascii.encode(mime),
      outerProtection: ImipProtection.none,
    ).source.body;
    final payloadDigest = sha256.convert(utf8.encode(v.payload)).toString();
    if (sha256.convert(decoded).toString() != payloadDigest) {
      throw StateError('Synthetic MIME changed authorized calendar bytes');
    }
    final marker = rehearsal == null
        ? 'SCHEDULING_SUBMITTED'
        : 'SCHEDULING_PAUSED ${jsonEncode({'key': v.deliveryKey.toString(), 'digest': payloadDigest})}';
    if (pause == 'before') {
      stdout.writeln(marker);
      await Completer<void>().future;
    }
    final file = rehearsal == null
        ? File(
            '../../../.local/scheduling-worker-${organizerAdd
                ? 'organizer-add-'
                : counter
                ? 'counter-'
                : ''}acceptance.jsonl',
          )
        : File('${rehearsal!.spool.path}/${v.deliveryKey}.jsonl');
    await file.writeAsString(
      '${jsonEncode({'key': v.deliveryKey.toString(), 'publication': v.publicationId.toString(), 'digest': payloadDigest, 'mimeDigest': sha256.convert(ascii.encode(mime)).toString(), 'decodedDigest': sha256.convert(decoded).toString()})}\n',
      mode: FileMode.append,
      flush: true,
    );
    if (pause == 'after') {
      stdout.writeln(marker);
      await Completer<void>().future;
    }
    return const CalendarSchedulingTransportResult(
      CalendarSchedulingTransportOutcome.accepted,
    );
  }
}

final class _CounterProbeHost implements CalendarEventCounterHost {
  _CounterProbeHost([this.rehearsal]);
  final TimezoneWorkProbe? rehearsal;
  String pause = '';
  @override
  CalendarAuthorizationGuarantee get guarantee =>
      TimezoneWorkProbe.guarantee(rehearsal);

  @override
  Future<String> resolveAttendee(
    Session s,
    CalendarEventCounterDelivery delivery,
    IcalendarSchedulingMessage proposal,
  ) async {
    if (!delivery.scopeKey.startsWith('scheduling-work-probe:') ||
        delivery.originReference != 'synthetic-verified-bob') {
      throw StateError('Foreign counter fixture');
    }
    return 'mailto:bob@example.invalid';
  }

  @override
  Future<CalendarAuthorizationVerdict> authorize(
    Session s,
    CalendarEventCounterContext context,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    if (phase == CalendarAuthorizationPhase.finalWrite &&
        pause == 'before' &&
        {
          CalendarEventCounterOperation.receive,
          CalendarEventCounterOperation.accept,
          CalendarEventCounterOperation.decline,
        }.contains(context.operation)) {
      stdout.writeln('SCHEDULING_SUBMITTED');
      await Completer<void>().future;
    }
    if (!context.scopeKey.startsWith('scheduling-work-probe:') ||
        context.originReference != 'synthetic-verified-bob' ||
        context.attendeeAddress != 'mailto:bob@example.invalid') {
      return CalendarAuthorizationVerdict.deny;
    }
    final probe = rehearsal;
    if (probe != null) {
      final route = context.authority?.routes
          .where((route) => route.address == context.attendeeAddress)
          .singleOrNull;
      if (await probe.lockPolicy(
            s,
            tx,
            context.scopeKey,
            route == null ? 'scheduling' : 'organizerCounterDecline',
            address: route?.address ?? '',
            route: route?.routeRef ?? '',
          ) ==
          null) {
        return CalendarAuthorizationVerdict.deny;
      }
    }
    return CalendarAuthorizationVerdict.allow;
  }
}

final class _ReplyHost implements CalendarSchedulingReplyBatchHost {
  String pause = '';
  @override
  CalendarAuthorizationGuarantee get guarantee =>
      CalendarAuthorizationGuarantee.freshCheck;
  @override
  Future<CalendarAuthorizationVerdict> authorizeReply(
    Session s,
    CalendarSchedulingReplyPolicyContext c,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    if (pause == 'before' && phase == CalendarAuthorizationPhase.finalWrite) {
      stdout.writeln('SCHEDULING_SUBMITTED');
      await Completer<void>().future;
    }
    return c.delivery.scopeKey.startsWith('scheduling-work-probe:') &&
            c.delivery.originReference == 'synthetic-verified-bob'
        ? CalendarAuthorizationVerdict.allow
        : CalendarAuthorizationVerdict.deny;
  }

  @override
  Future<CalendarAuthorizationVerdict> authorizeReplyBatch(
    Session s,
    CalendarSchedulingReplyBatchPolicyContext c,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    if (pause == 'before' && phase == CalendarAuthorizationPhase.finalWrite) {
      stdout.writeln('SCHEDULING_SUBMITTED');
      await Completer<void>().future;
    }
    return c.delivery.scopeKey.startsWith('scheduling-work-probe:') &&
            c.delivery.originReference == 'synthetic-verified-bob' &&
            c.attendeeAddress == 'mailto:bob@example.invalid'
        ? CalendarAuthorizationVerdict.allow
        : CalendarAuthorizationVerdict.deny;
  }
}

final class _RefreshProbeHost implements CalendarRefreshHost {
  _RefreshProbeHost([this.rehearsal]);
  final TimezoneWorkProbe? rehearsal;
  String pause = '';

  @override
  CalendarAuthorizationGuarantee get guarantee =>
      TimezoneWorkProbe.guarantee(rehearsal);

  Future<CalendarAuthorizationVerdict> _authorize(
    Session session,
    Transaction tx,
    String scope,
    String origin,
    String attendee,
    CalendarAuthorizationPhase phase, {
    String? route,
  }) async {
    if (!scope.startsWith('scheduling-work-probe:') ||
        origin != 'verified:$attendee' ||
        attendee != 'mailto:bob@example.invalid') {
      return CalendarAuthorizationVerdict.deny;
    }
    if (pause == 'before' && phase == CalendarAuthorizationPhase.finalWrite) {
      stdout.writeln('SCHEDULING_SUBMITTED');
      await Completer<void>().future;
    }
    final probe = rehearsal;
    if (probe != null &&
        await probe.lockPolicy(
              session,
              tx,
              scope,
              route == null ? 'scheduling' : 'organizerRefresh',
              address: route == null ? '' : attendee,
              route: route ?? '',
            ) ==
            null) {
      return CalendarAuthorizationVerdict.deny;
    }
    return CalendarAuthorizationVerdict.allow;
  }

  @override
  Future<CalendarAuthorizationVerdict> authorizeReceipt(
    Session session,
    CalendarRefreshDelivery delivery,
    CalendarEventPolicySnapshot event,
    String attendeeAddress,
    Transaction transaction,
    CalendarAuthorizationPhase phase,
  ) => _authorize(
    session,
    transaction,
    delivery.scopeKey,
    delivery.originReference,
    attendeeAddress,
    phase,
  );

  @override
  Future<CalendarAuthorizationVerdict> authorizeResend(
    Session session,
    CalendarSchedulingPolicyContext context,
    String originReference,
    Transaction transaction,
    CalendarAuthorizationPhase phase,
  ) => _authorize(
    session,
    transaction,
    context.scopeKey,
    originReference,
    context.recipient!.address,
    phase,
    route: context.recipient!.routeRef,
  );
}

/// Internal isolated-storage process fixture. No endpoint or real mail transport.
Future<void> main(List<String> args) async {
  final pod = generated.Serverpod([
    '--mode=test',
    '--server-id=scheduling-probe-${args.first}',
    '--apply-migrations',
  ]);
  final s = await pod.createSession(enableLogging: false);
  final database = (await s.db.unsafeQuery('SELECT current_database()'))
      .single
      .single;
  final rehearsal = TimezoneWorkProbe.forDatabase(database);
  if (rehearsal == null &&
      database != 'calendar_example_test' &&
      !(Platform.environment['CALENDAR_SCHEDULING_COUNTER_PROBE'] == 'true' &&
          database == Platform.environment['SERVERPOD_DATABASE_NAME'] &&
          RegExp(r'^calendar_example_test_[a-z0-9_]+$')
              .hasMatch(database.toString()))) {
    throw StateError('Synthetic test storage required');
  }
  final transport = _Transport(rehearsal: rehearsal);
  final replies = _ReplyHost();
  final refresh = _RefreshProbeHost(rehearsal);
  final counters = _CounterProbeHost(rehearsal);
  final declineTransport = _Transport(counter: true, rehearsal: rehearsal);
  final addTransport = _Transport(organizerAdd: true, rehearsal: rehearsal);
  final host = _Host(rehearsal);
  CalendarModule.install(
    pod,
    policy: _Policy(host),
    timezoneActivationGeneration: rehearsal?.generation,
    options: CalendarModuleOptions(
      requiredWriteGuarantee: host.guarantee,
      policyTimeout: Duration(seconds: 30),
    ),
    scheduling: CalendarSchedulingRuntime(
      host: host,
      transport: transport,
      addTransport: addTransport,
      replies: rehearsal == null
          ? CalendarSchedulingReplyRuntime(host: replies)
          : null,
      refresh: refresh,
      counters: CalendarEventCounterRuntime(
        host: counters,
        transport: declineTransport,
      ),
      options: CalendarSchedulingOptions(
        lease: const Duration(seconds: 6),
        transportTimeout: const Duration(seconds: 5),
        retryBase: const Duration(seconds: 1),
      ),
    ),
  );
  await pod.start();
  stdout.writeln('SCHEDULING_READY');
  try {
    await for (final line
        in stdin.transform(utf8.decoder).transform(const LineSplitter())) {
      final input = jsonDecode(line) as Map<String, dynamic>;
      Object? result;
      if (rehearsal != null &&
          (input['command'] as String).startsWith('timezone-')) {
        try {
          result = await rehearsal.command(
            s,
            input,
            (scope) => host.scope = scope,
            (phase) => stdout.writeln('SCHEDULING_PAUSED ${jsonEncode(phase)}'),
          );
        } catch (error) {
          result = {'error': error.toString()};
        }
        stdout.writeln('SCHEDULING_RESULT ${jsonEncode(result)}');
        continue;
      }
      switch (input['command']) {
        case 'organizer-add':
          final eventId = UuidValue.fromString(input['eventId'] as String);
          final meeting = await CalendarSchedulingMeetingRecord.db.findFirstRow(
            s,
            where: (row) => row.eventId.equals(eventId),
          );
          if (meeting == null ||
              !meeting.scopeKey.startsWith('scheduling-work-probe:')) {
            throw StateError('Foreign organizer ADD fixture');
          }
          host.scope = meeting.scopeKey;
          host.pause = input['pause'] as String? ?? '';
          s.updateAuthenticated(
            AuthenticationInfo('synthetic', {}, authId: 'organizer-add-probe'),
          );
          try {
            final service = CalendarModule.service(s);
            result = (await service.addOccurrenceAndNotify(
              CalendarOrganizerAddCommand(
                eventId: eventId,
                expectedRevision: 2,
                basisId: UuidValue.fromString(input['publicationId'] as String),
                generation: 1,
                commandId: UuidValue.fromString(input['key'] as String),
                original: CalendarEventTiming(
                  kind: CalendarEventTimeKind.utc,
                  start: CalendarEventCivil(
                    year: 2026,
                    month: 11,
                    day: 9,
                    hour: 9,
                  ),
                ),
              ),
            )).toJson();
            if (host.pause == 'after') {
              stdout.writeln('SCHEDULING_SUBMITTED');
              await Completer<void>().future;
            }
          } finally {
            host.pause = '';
            s.updateAuthenticated(null);
          }
        case 'inspect-organizer-add':
          final eventId = UuidValue.fromString(input['eventId'] as String);
          final meeting = await CalendarSchedulingMeetingRecord.db.findFirstRow(
            s,
            where: (row) => row.eventId.equals(eventId),
          );
          if (meeting == null ||
              !meeting.scopeKey.startsWith('scheduling-work-probe:')) {
            throw StateError('Foreign organizer ADD fixture');
          }
          final event = (await CalendarEventDataRecord.db.findFirstRow(
            s,
            where: (row) => row.eventId.equals(eventId),
          ))!;
          final addition = await CalendarOrganizerAddRecord.db.findFirstRow(
            s,
            where: (row) => row.meetingId.equals(meeting.id!),
          );
          final delivery = addition == null
              ? null
              : await CalendarOrganizerAddDeliveryRecord.db.findFirstRow(
                  s,
                  where: (row) => row.additionId.equals(addition.id!),
                );
          if (delivery != null && input['expireLease'] == true) {
            await s.db.unsafeQuery(
              'UPDATE serverpod_calendar_organizer_add_delivery '
              'SET "leaseUntil"=clock_timestamp()-interval \'1 hour\', '
              '"nextAttemptAt"=clock_timestamp()-interval \'1 hour\' WHERE id=CAST(@id AS uuid)',
              parameters: QueryParameters.named({'id': delivery.id.toString()}),
            );
          }
          result = {
            'addition': addition?.id.toString(),
            'key': delivery?.id.toString(),
            'state': delivery?.state.name,
            'attempts': delivery?.attemptCount,
            'originals': event.content.recurrence!.inclusions.length,
            'publication': meeting.latestPublicationId.toString(),
          };
        case 'counter':
          final eventId = UuidValue.fromString(input['eventId'] as String);
          final meeting = (await CalendarSchedulingMeetingRecord.db
              .findFirstRow(
                s,
                where: (row) => row.eventId.equals(eventId),
              ))!;
          if (!meeting.scopeKey.startsWith('scheduling-work-probe:')) {
            throw StateError('Foreign counter fixture');
          }
          final publication = (await CalendarSchedulingPublicationRecord.db
              .findById(
                s,
                UuidValue.fromString(input['publicationId'] as String),
              ))!;
          host.scope = meeting.scopeKey;
          counters.pause = input['pause'] as String? ?? '';
          s.updateAuthenticated(
            AuthenticationInfo('synthetic', {}, authId: 'counter-probe'),
          );
          try {
            if (input['proposalId'] case final String proposalId) {
              final id = UuidValue.fromString(proposalId);
              final proposal = (await CalendarCounterProposalRecord.db.findById(
                s,
                id,
              ))!;
              final receipt = await CalendarModule.service(s)
                  .decideEventCounter(
                    CalendarEventCounterDecision(
                      eventId: eventId,
                      proposalId: id,
                      publicationId: publication.id!,
                      generation: publication.generation,
                      expectedEventRevision: publication.eventRevision,
                      sourceDigest: proposal.sourceDigest,
                      commandId: UuidValue.fromString(input['key'] as String),
                      accept: input['accept'] == true,
                    ),
                  );
              result = receipt.toJson();
            } else {
              final original = input['original'] as String?;
              final version = original == null
                  ? publication.sequence
                  : parseIcalendarSchedulingMessage(
                              utf8.encode(publication.payload),
                            ).events
                            .singleWhere((event) => event.isOverride)
                            .sequence ??
                        0;
              final source = [
                'BEGIN:VCALENDAR',
                'VERSION:2.0',
                'PRODID:-//Counter probe//EN',
                'METHOD:COUNTER',
                'BEGIN:VEVENT',
                'UID:${publication.protocolUid}',
                'DTSTAMP:20260102T000000Z',
                'SEQUENCE:$version',
                if (original != null) 'RECURRENCE-ID:$original',
                'DTSTART:${input['point'] ?? '20261103T090000Z'}',
                if (original != null) 'DURATION:PT1H',
                'SUMMARY:Synthetic worker publication',
                'ORGANIZER:mailto:organizer@example.invalid',
                'END:VEVENT',
                'END:VCALENDAR',
                '',
              ].join('\r\n');
              final id = await receiveHostImipCounter(
                s,
                raw: composeSyntheticIngressMime(
                  utf8.encode(source),
                  method: IcalendarSchedulingMethod.counter,
                ),
                outerProtection: ImipProtection.none,
                scopeKey: meeting.scopeKey,
                eventId: eventId,
                namespace: 'counter-process-loss',
                deliveryKey: input['key'] as String,
                originReference: 'synthetic-verified-bob',
              );
              result = {'id': id.toString()};
            }
            if (counters.pause == 'after') {
              stdout.writeln('SCHEDULING_SUBMITTED');
              await Completer<void>().future;
            }
          } finally {
            s.updateAuthenticated(null);
            counters.pause = '';
          }
        case 'inspect-counter':
          final id = UuidValue.fromString(input['eventId'] as String);
          final meeting = (await CalendarSchedulingMeetingRecord.db
              .findFirstRow(
                s,
                where: (row) => row.eventId.equals(id),
              ))!;
          if (!meeting.scopeKey.startsWith('scheduling-work-probe:')) {
            throw StateError('Foreign counter fixture');
          }
          final rows = await CalendarCounterProposalRecord.db.find(
            s,
            where: (row) => row.meetingId.equals(meeting.id!),
          );
          final key = input['declineId'] as String?;
          final decline = key == null
              ? null
              : await CalendarCounterDeclineRecord.db.findById(
                  s,
                  UuidValue.fromString(key),
                );
          if (decline != null && decline.scopeKey != meeting.scopeKey) {
            throw StateError('Foreign decline fixture');
          }
          final attempts = decline == null
              ? <CalendarCounterAttemptRecord>[]
              : await CalendarCounterAttemptRecord.db.find(
                  s,
                  where: (row) => row.declineId.equals(decline.id!),
                  orderBy: (row) => row.attemptNumber,
                );
          if (decline != null && input['expireLease'] == true) {
            decline.leaseUntil = DateTime.utc(2000);
            await CalendarCounterDeclineRecord.db.updateRow(s, decline);
          }
          result = {
            'proposals': rows.length,
            'status': rows.map((row) => row.disposition.name).toList(),
            'instance':
                rows.singleOrNull?.originalStart != null &&
                (decline?.payload.contains('RECURRENCE-ID:20261103T090000Z') ??
                    false),
            'publication': meeting.latestPublicationId.toString(),
            'state': decline?.state.name,
            'attempts': attempts.map((row) => row.outcome).toList(),
          };
        case 'refresh':
          final eventId = UuidValue.fromString(input['eventId'] as String);
          final meeting = (await CalendarSchedulingMeetingRecord.db
              .findFirstRow(
                s,
                where: (row) => row.eventId.equals(eventId),
              ))!;
          if (!meeting.scopeKey.startsWith('scheduling-work-probe:')) {
            throw StateError('Foreign refresh fixture');
          }
          final publication = (await CalendarSchedulingPublicationRecord.db
              .findById(s, meeting.latestPublicationId!))!;
          refresh.pause = input['pause'] as String? ?? '';
          host.scope = meeting.scopeKey;
          s.updateAuthenticated(
            AuthenticationInfo('synthetic', {}, authId: 'refresh-probe'),
          );
          try {
            if (input['requestId'] case final String requestId) {
              final receipt = await CalendarModule.service(s)
                  .resendEventRefresh(
                    CalendarRefreshResendCommand(
                      eventId: eventId,
                      requestId: UuidValue.fromString(requestId),
                      commandId: UuidValue.fromString(input['key'] as String),
                      publicationId: publication.id!,
                      generation: publication.generation,
                    ),
                  );
              result = {
                'id': receipt.resendId.toString(),
                'unchanged': receipt.unchanged,
              };
            } else {
              final source = utf8.encode(
                [
                  'BEGIN:VCALENDAR',
                  'VERSION:2.0',
                  'PRODID:-//Synthetic REFRESH//EN',
                  'METHOD:REFRESH',
                  'BEGIN:VEVENT',
                  'UID:${encodeIcalendarText(publication.protocolUid)}',
                  'DTSTAMP:20261128T100000Z',
                  'ORGANIZER:${meeting.organizerAddress}',
                  'ATTENDEE:mailto:bob@example.invalid',
                  if (input['original'] case final String original)
                    'RECURRENCE-ID:$original',
                  'END:VEVENT',
                  'END:VCALENDAR',
                  '',
                ].join('\r\n'),
              );
              final requestId = await receiveHostImipRefresh(
                s,
                raw: composeSyntheticIngressMime(
                  source,
                  method: IcalendarSchedulingMethod.refresh,
                ),
                outerProtection: ImipProtection.none,
                scopeKey: meeting.scopeKey,
                eventId: eventId,
                namespace: 'refresh-probe',
                deliveryKey: input['key'] as String,
                originReference: 'verified:mailto:bob@example.invalid',
              );
              result = {
                'id': requestId.toString(),
                'count': await CalendarRefreshRequestRecord.db.count(
                  s,
                  where: (row) => row.meetingId.equals(meeting.id!),
                ),
              };
            }
            if (refresh.pause == 'after') {
              stdout.writeln('SCHEDULING_SUBMITTED');
              await Completer<void>().future;
            }
          } finally {
            refresh.pause = '';
            s.updateAuthenticated(null);
          }
        case 'inspect-refresh':
          final id = UuidValue.fromString(input['resendId'] as String);
          final row = (await CalendarRefreshResendRecord.db.findById(s, id))!;
          if (!row.scopeKey.startsWith('scheduling-work-probe:')) {
            throw StateError('Foreign refresh fixture');
          }
          if (input['expireLease'] == true) {
            row.leaseUntil = DateTime.utc(2000);
            await CalendarRefreshResendRecord.db.updateRow(s, row);
          }
          final attempts = await CalendarRefreshAttemptRecord.db.find(
            s,
            where: (entry) => entry.resendId.equals(id),
            orderBy: (entry) => entry.attemptNumber,
          );
          result = {
            'state': row.state.name,
            'attempts': attempts.map((attempt) => attempt.outcome).toList(),
            'instance':
                row.instancePayload?.contains(
                      'RECURRENCE-ID:20261103T090000Z',
                    ) ==
                    true &&
                row.instancePayloadDigest != null,
          };
        case 'information-command':
          final id = UuidValue.fromString(input['eventId'] as String);
          final meeting = (await CalendarSchedulingMeetingRecord.db
              .findFirstRow(s, where: (t) => t.eventId.equals(id)))!;
          host.scope = meeting.scopeKey;
          host.pause = input['pause'] as String? ?? '';
          s.updateAuthenticated(
            AuthenticationInfo(
              'synthetic',
              {},
              authId: 'information-command-probe',
            ),
          );
          try {
            final service = CalendarModule.service(s);
            final receipt = input['restore'] == true
                ? await service.reopenPublishedInformation(
                    CalendarSchedulingReopenRequest(
                      eventId: id,
                      expectedRevision: input['revision'] as int,
                      commandId: UuidValue.fromString(input['key'] as String),
                    ),
                  )
                : await service.cancelPublishedInformation(
                    CalendarSchedulingCancelRequest(
                      eventId: id,
                      expectedRevision: input['revision'] as int,
                      commandId: UuidValue.fromString(input['key'] as String),
                    ),
                  );
            if (host.pause == 'after') {
              stdout.writeln('SCHEDULING_SUBMITTED');
              await Completer<void>().future;
            }
            result = {
              'publicationId': receipt.publicationId.toString(),
              'unchanged': receipt.unchanged,
              'revision': receipt.eventRevision,
              'publications': await CalendarSchedulingPublicationRecord.db
                  .count(s, where: (t) => t.meetingId.equals(meeting.id!)),
            };
          } finally {
            host.pause = '';
            s.updateAuthenticated(null);
          }
          break;
        case 'range-command':
          final id = UuidValue.fromString(input['eventId'] as String);
          final meeting = (await CalendarSchedulingMeetingRecord.db
              .findFirstRow(s, where: (t) => t.eventId.equals(id)))!;
          host.scope = meeting.scopeKey;
          host.pause = input['pause'] as String? ?? '';
          s.updateAuthenticated(
            AuthenticationInfo('synthetic', {}, authId: 'range-command-probe'),
          );
          try {
            final point = CalendarEventTiming(
              kind: CalendarEventTimeKind.utc,
              start: CalendarEventCivil(year: 2026, month: 11, day: 4, hour: 9),
            );
            final service = CalendarModule.service(s);
            final commandId = UuidValue.fromString(input['key'] as String);
            final revision = input['revision'] as int;
            final receipt = switch (input['wholeAction']) {
              'cancel' => await service.cancelAndNotify(
                CalendarSchedulingCancelRequest(
                  eventId: id,
                  expectedRevision: revision,
                  commandId: commandId,
                ),
              ),
              'reopen' => await service.reopenPublishedAndNotify(
                CalendarSchedulingReopenRequest(
                  eventId: id,
                  expectedRevision: revision,
                  commandId: commandId,
                ),
              ),
              _ =>
                input['restore'] == true
                    ? await service.restoreFutureAndNotify(
                        CalendarSchedulingFutureRestoreRequest(
                          eventId: id,
                          expectedRevision: revision,
                          commandId: commandId,
                          originalStart: point,
                        ),
                      )
                    : await service.cancelFutureAndNotify(
                        CalendarSchedulingFutureCancelRequest(
                          eventId: id,
                          expectedRevision: revision,
                          commandId: commandId,
                          originalStart: point,
                        ),
                      ),
            };
            if (host.pause == 'after') {
              stdout.writeln('SCHEDULING_SUBMITTED');
              await Completer<void>().future;
            }
            result = {
              'publicationId': receipt.publicationId.toString(),
              'unchanged': receipt.unchanged,
              'revision': receipt.eventRevision,
              'publications': await CalendarSchedulingPublicationRecord.db
                  .count(s, where: (t) => t.meetingId.equals(meeting.id!)),
            };
          } on CalendarException catch (error) {
            if (input['allowConflict'] != true) rethrow;
            result = {'error': error.code.name};
          } finally {
            host.pause = '';
            s.updateAuthenticated(null);
          }
          break;
        case 'reply':
          replies.pause = input['pause'] as String? ?? '';
          final eventId = UuidValue.fromString(input['eventId'] as String);
          final meeting = (await CalendarSchedulingMeetingRecord.db
              .findFirstRow(s, where: (t) => t.eventId.equals(eventId)))!;
          if (!meeting.scopeKey.startsWith('scheduling-work-probe:')) {
            throw StateError('Foreign reply fixture');
          }
          final publication = (await CalendarSchedulingPublicationRecord.db
              .findById(s, meeting.latestPublicationId!))!;
          if (input['batch'] == true) {
            final batch = projectIcalendarOccurrenceReplyBatch(
              request: parseIcalendarSchedulingMessage(
                utf8.encode(publication.payload),
              ),
              firstOriginal: TimedValue.utc(DateTime.utc(2026, 11, 3, 9)),
              lastOriginal: TimedValue.utc(DateTime.utc(2026, 11, 5, 9)),
              attendee: 'mailto:bob@example.invalid',
              choice: IcalendarOccurrenceReplyChoice.accepted,
              stamp: DateTime.utc(2026, 10, 27, 12),
            );
            late final CalendarSchedulingReplyBatchReceipt receipt;
            try {
              receipt = await receiveHostImipReplyBatch(
                s,
                scopeKey: meeting.scopeKey,
                eventId: eventId,
                namespace: 'process-loss-fixture',
                deliveryKey: input['key'] as String,
                originReference: 'synthetic-verified-bob',
                outerProtection: ImipProtection.none,
                raw: composeSyntheticIngressMime(
                  batch.bytes,
                  method: IcalendarSchedulingMethod.reply,
                ),
              );
            } on CalendarException catch (error) {
              if (input['allowConflict'] != true) rethrow;
              result = {'error': error.code.name};
              break;
            }
            if (replies.pause == 'after') {
              stdout.writeln('SCHEDULING_SUBMITTED');
              await Completer<void>().future;
            }
            result = {
              'receiptId': receipt.receiptId.toString(),
              'unchanged': receipt.unchanged,
              'outcome':
                  receipt.targets.every(
                    (r) => r.outcome == CalendarSchedulingReplyOutcome.applied,
                  )
                  ? 'applied'
                  : 'unexpected',
              'instance': true,
              'sources': await CalendarSchedulingReplySourceRecord.db.count(
                s,
                where: (t) => t.meetingId.equals(meeting.id!),
              ),
              'responses': await CalendarSchedulingAttendeeResponseRecord.db
                  .count(
                    s,
                    where: (t) => t.meetingId.equals(meeting.id!),
                  ),
              'receipts': await CalendarSchedulingReplyBatchRecord.db.count(
                s,
                where: (t) => t.meetingId.equals(meeting.id!),
              ),
            };
            break;
          }
          final body = [
            'BEGIN:VCALENDAR',
            'VERSION:2.0',
            'PRODID:-//Synthetic reply//EN',
            'METHOD:REPLY',
            'BEGIN:VEVENT',
            'UID:${publication.protocolUid}',
            'DTSTAMP:20261027T120000Z',
            'SEQUENCE:${publication.sequence}',
            if (input['instance'] == true) 'RECURRENCE-ID:20261103T090000Z',
            'ORGANIZER:${meeting.organizerAddress}',
            'ATTENDEE;PARTSTAT=ACCEPTED:mailto:bob@example.invalid',
            'END:VEVENT',
            'END:VCALENDAR',
            '',
          ].join('\r\n');
          final receipt = await receiveHostImipReply(
            s,
            scopeKey: meeting.scopeKey,
            eventId: eventId,
            namespace: 'process-loss-fixture',
            deliveryKey: input['key'] as String,
            originReference: 'synthetic-verified-bob',
            outerProtection: ImipProtection.none,
            raw: composeSyntheticIngressMime(
              utf8.encode(body),
              method: IcalendarSchedulingMethod.reply,
            ),
          );
          if (replies.pause == 'after') {
            stdout.writeln('SCHEDULING_SUBMITTED');
            await Completer<void>().future;
          }
          result = {
            'receiptId': receipt.receiptId.toString(),
            'sourceId': receipt.sourceId.toString(),
            'unchanged': receipt.unchanged,
            'outcome': receipt.outcome.name,
            'instance':
                (await CalendarSchedulingReplySourceRecord.db.findById(
                  s,
                  receipt.sourceId,
                ))!.originalStart !=
                null,
            'sources': await CalendarSchedulingReplySourceRecord.db.count(
              s,
              where: (t) => t.meetingId.equals(meeting.id!),
            ),
            'receipts': await CalendarSchedulingReplyReceiptRecord.db.count(
              s,
              where: (t) => t.meetingId.equals(meeting.id!),
            ),
            'responses': await CalendarSchedulingAttendeeResponseRecord.db
                .count(s, where: (t) => t.meetingId.equals(meeting.id!)),
          };
        case 'seed':
          result = (input['method'] as String? ?? '').startsWith('INFORMATION')
              ? await _informationSeed(
                  s,
                  host,
                  input['method'] as String,
                  occurrences: input['occurrences'] == true,
                )
              : await _seed(
                  s,
                  input['method'] as String? ?? 'REQUEST',
                  exceptionalRange: input['exceptionalRange'] == true,
                  plainRecurring: input['plainRecurring'] == true,
                  nativeInstanceCounter: input['nativeInstanceCounter'] == true,
                );
        case 'work':
          final pause = input['pause'] as String? ?? '';
          final counter = input['counter'] == true;
          final add = input['organizerAdd'] == true;
          transport.pause = counter || add ? '' : pause;
          declineTransport.pause = counter ? pause : '';
          addTransport.pause = add ? pause : '';
          try {
            await CalendarModule.runSchedulingMaintenance(s);
            result = true;
          } on CalendarException catch (error) {
            if (rehearsal == null) rethrow;
            result = {'error': error.code.name};
          }
        case 'inspect':
          final publication = UuidValue.fromString(
            input['publicationId'] as String,
          );
          final delivery = (await CalendarSchedulingDeliveryRecord.db.find(
            s,
            where: (t) => t.publicationId.equals(publication),
          )).single;
          final attempts = await CalendarSchedulingAttemptRecord.db.find(
            s,
            where: (t) => t.deliveryId.equals(delivery.id!),
            orderBy: (t) => t.attemptNumber,
          );
          result = {
            'state': delivery.state.name,
            'key': delivery.deliveryKey.toString(),
            'attempts': attempts.map((a) => a.outcome).toList(),
          };
        case 'cleanup':
          final eventId = UuidValue.fromString(input['eventId'] as String);
          final meeting = await CalendarSchedulingMeetingRecord.db.findFirstRow(
            s,
            where: (t) => t.eventId.equals(eventId),
          );
          if (meeting == null ||
              !meeting.scopeKey.startsWith('scheduling-work-probe:')) {
            throw StateError('Foreign fixture');
          }
          for (final addition in await CalendarOrganizerAddRecord.db.find(
            s,
            where: (row) => row.meetingId.equals(meeting.id!),
          )) {
            for (final delivery
                in await CalendarOrganizerAddDeliveryRecord.db.find(
                  s,
                  where: (row) => row.additionId.equals(addition.id!),
                )) {
              await CalendarOrganizerAddAttemptRecord.db.deleteWhere(
                s,
                where: (row) => row.deliveryId.equals(delivery.id!),
              );
              await CalendarOrganizerAddDeliveryRecord.db.deleteRow(
                s,
                delivery,
              );
            }
            await CalendarOrganizerAddRecord.db.deleteRow(s, addition);
          }
          for (final proposal in await CalendarCounterProposalRecord.db.find(
            s,
            where: (row) => row.meetingId.equals(meeting.id!),
          )) {
            final declineId = proposal.declineId;
            if (declineId != null) {
              await CalendarCounterAttemptRecord.db.deleteWhere(
                s,
                where: (row) => row.declineId.equals(declineId),
              );
              await CalendarCounterDeclineRecord.db.deleteWhere(
                s,
                where: (row) => row.id.equals(declineId),
              );
            }
            await CalendarCounterIngressRecord.db.deleteWhere(
              s,
              where: (row) => row.proposalId.equals(proposal.id!),
            );
            await CalendarCounterProposalRecord.db.deleteRow(s, proposal);
          }
          for (final resend in await CalendarRefreshResendRecord.db.find(
            s,
            where: (row) => row.meetingId.equals(meeting.id!),
          )) {
            await CalendarRefreshAttemptRecord.db.deleteWhere(
              s,
              where: (row) => row.resendId.equals(resend.id!),
            );
            await CalendarRefreshResendRecord.db.deleteRow(s, resend);
          }
          await CalendarRefreshRequestRecord.db.deleteWhere(
            s,
            where: (row) => row.meetingId.equals(meeting.id!),
          );
          await CalendarSchedulingAttendeeResponseRecord.db.deleteWhere(
            s,
            where: (t) => t.meetingId.equals(meeting.id!),
          );
          await CalendarSchedulingReplyReceiptRecord.db.deleteWhere(
            s,
            where: (t) => t.meetingId.equals(meeting.id!),
          );
          await CalendarSchedulingReplySourceRecord.db.deleteWhere(
            s,
            where: (t) => t.meetingId.equals(meeting.id!),
          );
          await CalendarSchedulingReplyBatchRecord.db.deleteWhere(
            s,
            where: (t) => t.meetingId.equals(meeting.id!),
          );
          for (final p in await CalendarSchedulingPublicationRecord.db.find(
            s,
            where: (t) => t.meetingId.equals(meeting.id!),
          )) {
            for (final d in await CalendarSchedulingDeliveryRecord.db.find(
              s,
              where: (t) => t.publicationId.equals(p.id!),
            )) {
              await CalendarSchedulingAttemptRecord.db.deleteWhere(
                s,
                where: (t) => t.deliveryId.equals(d.id!),
              );
              await CalendarSchedulingDeliveryRecord.db.deleteRow(s, d);
            }
            await CalendarSchedulingPublicationRecord.db.deleteRow(s, p);
          }
          await CalendarSchedulingMeetingRecord.db.deleteRow(s, meeting);
          await CalendarEventDataRecord.db.deleteWhere(
            s,
            where: (t) => t.eventId.equals(eventId),
          );
          await CalendarEventRecord.db.deleteWhere(
            s,
            where: (t) => t.id.equals(eventId),
          );
          await CalendarDataRecord.db.deleteWhere(
            s,
            where: (t) => t.calendarId.equals(meeting.calendarId),
          );
          await CalendarIdentityRecord.db.deleteWhere(
            s,
            where: (t) => t.id.equals(meeting.calendarId),
          );
          await CalendarScopeRecord.db.deleteWhere(
            s,
            where: (t) => t.scopeKey.equals(meeting.scopeKey),
          );
          result = true;
        default:
          throw StateError('Unknown fixture command');
      }
      stdout.writeln('SCHEDULING_RESULT ${jsonEncode(result)}');
    }
  } finally {
    await s.close();
    await pod.shutdown(exitProcess: false);
  }
}

Future<Map<String, String>> _seed(
  Session s,
  String method, {
  bool exceptionalRange = false,
  bool plainRecurring = false,
  bool nativeInstanceCounter = false,
}) => s.db.transaction((tx) async {
  final instanceReply = method == 'INSTANCE_REPLY';
  final recurringReply = method == 'RECURRING_REPLY' || instanceReply;
  final replyMode = method == 'REPLY' || recurringReply;
  if (replyMode) method = 'REQUEST';
  final rangeCancel = method == 'RANGE_CANCEL';
  final rangeRestore = method == 'RANGE_RESTORE';
  if (rangeCancel || rangeRestore) method = 'REQUEST';
  final maskedRestore = method == 'MASKRESTORE';
  final reopening = method == 'REOPEN';
  final projectedMode = reopening || maskedRestore;
  final restoring = method == 'RESTORE' || maskedRestore;
  final instance = method == 'INSTANCE' || restoring || reopening;
  if (instance) method = 'REQUEST';
  if (!{'REQUEST', 'CANCEL'}.contains(method)) {
    throw StateError('Unsupported fixture method');
  }
  final now =
      ((await s.db.unsafeQuery(
                'SELECT clock_timestamp()',
                transaction: tx,
              )).single.single
              as DateTime)
          .toUtc();
  final scope = 'scheduling-work-probe:${Uuid().v4obj()}';
  final calendar = await CalendarIdentityRecord.db.insertRow(
    s,
    CalendarIdentityRecord(scopeKey: scope, revision: 1),
    transaction: tx,
  );
  await CalendarDataRecord.db.insertRow(
    s,
    CalendarDataRecord(
      calendarId: calendar.id!,
      displayName: 'Synthetic worker fixture',
      availabilityZoneId: 'Etc/UTC',
      noRuleFallback: CalendarNoRuleFallback.free,
      createdAt: now,
      updatedAt: now,
    ),
    transaction: tx,
  );
  final event = await CalendarEventRecord.db.insertRow(
    s,
    CalendarEventRecord(calendarId: calendar.id!, revision: 2),
    transaction: tx,
  );
  final content = CalendarEventContent(
    summary: 'Synthetic worker publication',
    recurrence: replyMode && !recurringReply
        ? null
        : CalendarEventRecurrence(
            rule: CalendarEventRule(
              frequency: CalendarEventFrequency.daily,
              count: 4,
              byDay: [],
              byMonthDay: [],
              byYearDay: [],
              byWeekNo: [],
              byMonth: [],
              byHour: [],
              byMinute: [],
              bySetPosition: [],
            ),
            inclusions: [],
            exclusions: [],
          ),
    status: method == 'CANCEL'
        ? CalendarEventStatus.cancelled
        : CalendarEventStatus.confirmed,
    timing: CalendarEventTiming(
      kind: CalendarEventTimeKind.utc,
      start: CalendarEventCivil(year: 2026, month: 11, day: 2, hour: 9),
    ),
  );
  final uid = Uuid().v4obj().toString(),
      recipient = 'mailto:bob@example.invalid';
  final originals =
      !plainRecurring && method == 'REQUEST' && (!replyMode || recurringReply)
      ? [
          EventSchedulingOriginal(
            content.timing.copyWith(
              start: CalendarEventCivil(
                year: 2026,
                month: 11,
                day: exceptionalRange ? 4 : 3,
                hour: 9,
              ),
            ),
            false,
          ),
        ]
      : <EventSchedulingOriginal>[];
  final state = eventProtocolBaseline(content, null, now, now).copyWith(
    sourceMetadata: CalendarEventSourceMetadata(
      categoryGroups: [],
      comments: [],
      contacts: [],
      organizer: CalendarEventSourceParticipant(
        address: 'mailto:organizer@example.invalid',
        parameters: {},
      ),
      attendees: [
        CalendarEventSourceParticipant(address: recipient, parameters: {}),
      ],
    ),
  );
  final edits = nativeInstanceCounter
      ? changeEventOverrides(
          content,
          null,
          CalendarEventOccurrenceChange(
            eventId: event.id!,
            expectedRevision: 2,
            originalStart: originals.single.originalStart,
            action: CalendarEventOccurrenceAction.replaceSingleTiming,
            replacement: originals.single.originalStart.copyWith(
              start: originals.single.originalStart.start.copyWith(hour: 10),
            ),
          ),
        )
      : method == 'REQUEST'
      ? eventSchedulingProjection(content, null, originals).$1
      : null;
  final projectedState = nativeInstanceCounter
      ? advanceEventProtocol(state, content, null, content, edits, now)
      : state.copyWith(
          overrides: [
            for (final original in originals)
              CalendarEventOverrideProtocolState(
                originalStart: original.originalStart,
                version: CalendarEventProtocolVersion(
                  sequence: 0,
                  stamp: state.version.stamp,
                ),
                summaryPresent: true,
                descriptionPresent: true,
                locationPresent: true,
                statusPresent: true,
                transparencyPresent: true,
              ),
          ],
        );
  final snapshot = CalendarEventPolicySnapshot(
    event.id!,
    calendar.id!,
    2,
    content,
    uid,
    now,
    origin: CalendarEventOrigin.native,
    timingOverrides: edits,
    protocolState: projectedState,
  );
  final source = parseIcalendarSyntax(eventExportBytes([snapshot]))
      .components
      .single;
  final payload = utf8.decode(
    serializeIcalendarSchedulingMessage(
      method == 'REQUEST'
          ? projectIcalendarRequestFields(
              parseIcalendarEventCalendar(eventExportBytes([snapshot])),
            )
          : validateIcalendarSchedulingMessage(
              IcalendarSyntaxDocument([
                IcalendarSyntaxComponent('VCALENDAR', [
                  ...source.entries,
                  IcalendarSyntaxProperty('METHOD', method),
                ]),
              ]),
            ),
    ),
  );
  final message = parseIcalendarSchedulingMessage(utf8.encode(payload));
  Map<String, dynamic> component(IcalendarSchedulingEvent e) {
    final rid = e.source.entries
        .whereType<IcalendarSyntaxProperty>()
        .where((p) => p.canonicalName == 'RECURRENCE-ID')
        .firstOrNull;
    return {
      'key': rid == null
          ? 'master'
          : jsonEncode([
              rid.value,
              rid.parameters
                  .where((p) => p.canonicalName != 'RANGE')
                  .map((p) => [p.canonicalName, p.values])
                  .toList(),
            ]),
      'future': e.isThisAndFuture,
      'projection': utf8.decode(
        serializeIcalendarSyntax(
          IcalendarSyntaxDocument([
            IcalendarSyntaxComponent(
              'VEVENT',
              e.source.entries.where(
                (p) =>
                    p is! IcalendarSyntaxProperty ||
                    !{'SEQUENCE', 'DTSTAMP'}.contains(p.canonicalName),
              ),
            ),
          ]),
        ),
      ),
      'sequence': e.sequence ?? 0,
      'stamp': e.stamp.toIso8601String(),
    };
  }

  final components = message.events.map(component).toList();
  final checkpoint = {
    'eventId': event.id.toString(),
    'calendarId': calendar.id.toString(),
    'revision': 2,
    'protocolUid': uid,
    'updatedAt': now.toIso8601String(),
    'content': content.toJson(),
    'state': (nativeInstanceCounter ? projectedState : state).toJson(),
    'overrides': nativeInstanceCounter ? edits?.toJson() : null,
  };
  await CalendarEventDataRecord.db.insertRow(
    s,
    CalendarEventDataRecord(
      eventId: event.id!,
      calendarId: calendar.id!,
      origin: CalendarEventOrigin.native,
      protocolUid: uid,
      uidDigest: eventUidDigest(uid),
      protocolState: nativeInstanceCounter ? projectedState : state,
      timingOverrides: nativeInstanceCounter ? edits : null,
      content: content,
      createdAt: now,
      updatedAt: now,
    ),
    transaction: tx,
  );
  final meeting = await CalendarSchedulingMeetingRecord.db.insertRow(
    s,
    CalendarSchedulingMeetingRecord(
      scopeKey: scope,
      calendarId: calendar.id!,
      eventId: event.id!,
      organizerAddress: 'mailto:organizer@example.invalid',
      authorityRef: scope,
      revision: 1,
      generation: 1,
      createdAt: now,
      updatedAt: now,
    ),
    transaction: tx,
  );
  final p = await CalendarSchedulingPublicationRecord.db.insertRow(
    s,
    CalendarSchedulingPublicationRecord(
      scopeKey: scope,
      meetingId: meeting.id!,
      generation: 1,
      method: method,
      protocolUid: uid,
      sequence: state.version.sequence!,
      stamp: state.version.stamp,
      snapshot: method == 'REQUEST'
          ? jsonEncode({
              'version': 3,
              if (instanceReply || nativeInstanceCounter)
                'instanceVersionProfile': 1,
              'canonical': checkpoint,
              'outgoing': checkpoint,
              'ledger': components,
              'projectionOriginals': nativeInstanceCounter
                  ? []
                  : originals.map((v) => v.toJson()).toList(),
            })
          : jsonEncode({
              'eventId': event.id.toString(),
              'calendarId': calendar.id.toString(),
              'revision': 2,
              'protocolUid': uid,
              'updatedAt': now.toIso8601String(),
              'content': content.toJson(),
              'state': state.toJson(),
            }),
      projection: method == 'REQUEST'
          ? jsonEncode({'version': 3, 'components': components})
          : jsonEncode([
              content.toJson(),
              state.sourceMetadata!.toJson(),
              state.statusPresent,
              state.transparencyPresent,
            ]),
      payload: payload,
      payloadDigest: sha256.convert(utf8.encode(payload)).toString(),
      recipients: [recipient],
      commandId: Uuid().v4obj(),
      actorId: 'synthetic',
      requestDigest: 'synthetic',
      expectedRevision: 1,
      eventRevision: 2,
      createdAt: now,
      expiresAt: now.add(const Duration(days: 1)),
      outcome: 'pending',
    ),
    transaction: tx,
  );

  if (instance) {
    final point = CalendarEventTiming(
      kind: CalendarEventTimeKind.utc,
      start: CalendarEventCivil(year: 2026, month: 11, day: 4, hour: 9),
    );
    final edits = restoring
        ? null
        : changeEventOverrides(
            content,
            null,
            CalendarEventOccurrenceChange(
              eventId: event.id!,
              expectedRevision: 2,
              originalStart: point,
              action: CalendarEventOccurrenceAction.cancelSingle,
            ),
          );
    final nextState = advanceEventProtocol(
      state,
      content,
      null,
      content,
      edits,
      now,
    );
    final data = (await CalendarEventDataRecord.db.findFirstRow(
      s,
      where: (t) => t.eventId.equals(event.id!),
      transaction: tx,
    ))!;
    data.timingOverrides = edits;
    data.protocolState = nextState;
    await CalendarEventDataRecord.db.updateRow(s, data, transaction: tx);
    final basis = {
      'snapshot': p.snapshot,
      'projection': p.projection,
      'payload': p.payload,
      'method': p.method,
      'sequence': p.sequence,
      'stamp': p.stamp.toIso8601String(),
    };
    final writer = EventComponentWriter();
    var payload = utf8.decode(
      serializeIcalendarSchedulingMessage(
        validateIcalendarSchedulingMessage(
          IcalendarSyntaxDocument([
            IcalendarSyntaxComponent('VCALENDAR', [
              IcalendarSyntaxProperty('VERSION', '2.0'),
              IcalendarSyntaxProperty(
                'PRODID',
                '-//Serverpod Calendar//Instance cancellation//EN',
              ),
              IcalendarSyntaxProperty('METHOD', 'CANCEL'),
              IcalendarSyntaxComponent('VEVENT', [
                for (final prop
                    in message.events.first.source.entries
                        .whereType<IcalendarSyntaxProperty>())
                  if ({
                    'UID',
                    'ORGANIZER',
                    'ATTENDEE',
                  }.contains(prop.canonicalName))
                    prop,
                writer.time('RECURRENCE-ID', point),
                IcalendarSyntaxProperty('SEQUENCE', '1'),
                IcalendarSyntaxProperty(
                  'DTSTAMP',
                  writer.utc(state.version.stamp),
                ),
                IcalendarSyntaxProperty('STATUS', 'CANCELLED'),
              ]),
            ]),
          ]),
        ),
      ),
    );

    IcalendarSchedulingMessage? restoredSource;
    if (restoring) {
      final projectedOriginals = [
        ...originals,
        EventSchedulingOriginal(point, false),
      ];
      final projection = eventSchedulingProjection(
        content,
        null,
        projectedOriginals,
      ).$1;
      final projected = CalendarEventPolicySnapshot(
        event.id!,
        calendar.id!,
        2,
        content,
        uid,
        now,
        origin: CalendarEventOrigin.native,
        timingOverrides: projection,
        protocolState: state.copyWith(
          overrides: [
            for (final original in projectedOriginals)
              CalendarEventOverrideProtocolState(
                originalStart: original.originalStart,
                version: CalendarEventProtocolVersion(
                  sequence: 0,
                  stamp: state.version.stamp,
                ),
                summaryPresent: true,
                descriptionPresent: true,
                locationPresent: true,
                statusPresent: true,
                transparencyPresent: true,
              ),
          ],
        ),
      );
      final full = projectIcalendarRequestFields(
        parseIcalendarEventCalendar(eventExportBytes([projected])),
      );
      restoredSource = full;
      final target = full.events
          .singleWhere((e) => e.originalTime?.civil.date.day == 4)
          .source;
      payload = utf8.decode(
        serializeIcalendarSchedulingMessage(
          validateIcalendarSchedulingMessage(
            IcalendarSyntaxDocument([
              IcalendarSyntaxComponent('VCALENDAR', [
                ...full.source.components.single.entries
                    .whereType<IcalendarSyntaxProperty>(),
                IcalendarSyntaxComponent('VEVENT', [
                  ...target.entries.where(
                    (e) =>
                        e is! IcalendarSyntaxProperty ||
                        !{'SEQUENCE', 'DTSTAMP'}.contains(e.canonicalName),
                  ),
                  IcalendarSyntaxProperty(
                    'SEQUENCE',
                    maskedRestore ? '4' : '2',
                  ),
                  IcalendarSyntaxProperty(
                    'DTSTAMP',
                    writer.utc(state.version.stamp),
                  ),
                ]),
              ]),
            ]),
          ),
        ),
      );
    }
    final part = component(
      parseIcalendarSchedulingMessage(utf8.encode(payload)).events.single,
    );
    p.snapshot = jsonEncode({
      'version': restoring ? 5 : 4,
      'kind': restoring ? 'occurrenceRestore' : 'occurrenceCancel',
      'canonical': {
        ...checkpoint,
        'state': nextState.toJson(),
        'overrides': edits?.toJson(),
      },
      'basis': basis,
      'masterMessage': null,
      'target': point.toJson(),
      'nativeMatch': true,
      if (restoring)
        'individuals': [
          {
            'point': point.toJson(),
            'version': part,
            'restored': true,
            'active': part,
          },
        ]
      else
        'cancelled': [
          {'point': point.toJson(), 'version': part},
        ],
    });
    p.projection = jsonEncode({
      'version': restoring ? 5 : 4,
      'kind': restoring ? 'occurrenceRestore' : 'occurrenceCancel',
      'target': point.toJson(),
      'components': [part],
    });
    p.payload = payload;
    p.payloadDigest = sha256.convert(utf8.encode(payload)).toString();
    p.method = restoring ? 'REQUEST' : 'CANCEL';
    p.sequence = restoring ? (maskedRestore ? 4 : 2) : 1;
    if (projectedMode) {
      final proof = {
        'snapshot': p.snapshot,
        'projection': p.projection,
        'payload': p.payload,
        'method': p.method,
        'sequence': p.sequence,
        'stamp': p.stamp.toIso8601String(),
      };
      final source = maskedRestore ? restoredSource! : message;
      final unmaskedLedger = [
        for (final e in source.events)
          {
            ...component(e),
            'sequence': e.isOverride && e.originalTime!.civil.date.day == 4
                ? 4
                : 3,
          },
      ];
      final fullPayload = utf8.decode(
        serializeIcalendarSchedulingMessage(
          validateIcalendarSchedulingMessage(
            IcalendarSyntaxDocument([
              IcalendarSyntaxComponent('VCALENDAR', [
                ...source.source.components.single.entries
                    .whereType<IcalendarSyntaxProperty>(),
                for (var i = 0; i < source.events.length; i++)
                  IcalendarSyntaxComponent('VEVENT', [
                    ...source.events[i].source.entries.where(
                      (e) =>
                          e is! IcalendarSyntaxProperty ||
                          !{'SEQUENCE', 'DTSTAMP'}.contains(e.canonicalName),
                    ),
                    if (reopening && !source.events[i].isOverride)
                      writer.time('EXDATE', point),
                    IcalendarSyntaxProperty(
                      'SEQUENCE',
                      '${unmaskedLedger[i]['sequence']}',
                    ),
                    IcalendarSyntaxProperty(
                      'DTSTAMP',
                      writer.utc(state.version.stamp),
                    ),
                  ]),
              ]),
            ]),
          ),
        ),
      );
      final kind = reopening ? 'seriesReopen' : 'occurrenceRestoreWithMaster';
      p.snapshot = jsonEncode({
        'version': 6,
        'kind': kind,
        'canonical': (jsonDecode(p.snapshot) as Map)['canonical'],
        'state': proof,
        'ledger': unmaskedLedger,
        'masks': [if (reopening) point.toJson()],
        'fullPayload': fullPayload,
        'floor': [2, p.stamp.toIso8601String()],
        'target': reopening ? null : point.toJson(),
        'nativeMatch': reopening ? null : true,
        'masterMessage': null,
      });
      final fullMessage = parseIcalendarSchedulingMessage(
        utf8.encode(fullPayload),
      );
      p.projection = jsonEncode({
        'version': 6,
        'kind': kind,
        'target': reopening ? null : point.toJson(),
        'components': fullMessage.events.map(component).toList(),
      });
      p.payload = fullPayload;
      p.payloadDigest = sha256.convert(utf8.encode(fullPayload)).toString();
      p.method = 'REQUEST';
      p.sequence = 3;
    }
    await CalendarSchedulingPublicationRecord.db.updateRow(
      s,
      p,
      transaction: tx,
    );
  }
  if (rangeCancel || rangeRestore) {
    final point = CalendarEventTiming(
      kind: CalendarEventTimeKind.utc,
      start: CalendarEventCivil(year: 2026, month: 11, day: 4, hour: 9),
    );
    Map<String, dynamic> facts = jsonDecode(p.snapshot) as Map<String, dynamic>;
    if (rangeRestore) {
      final projected = eventSchedulingRangeRestoration(
        content,
        null,
        [],
        point,
      );
      final protocol = state.copyWith(
        version: state.version.copyWith(sequence: 1),
        overrides: [
          CalendarEventOverrideProtocolState(
            originalStart: point,
            isThisAndFuture: true,
            version: state.version.copyWith(sequence: 2),
            summaryPresent: true,
            descriptionPresent: true,
            locationPresent: true,
            statusPresent: true,
            transparencyPresent: true,
          ),
        ],
      );
      final source = CalendarEventPolicySnapshot(
        event.id!,
        calendar.id!,
        2,
        content,
        uid,
        now,
        origin: CalendarEventOrigin.native,
        timingOverrides: projected.$1,
        protocolState: protocol,
      );
      final calendarTree = parseIcalendarSyntax(eventExportBytes([source]));
      final restored = projectIcalendarRequestFields(
        validateIcalendarEventCalendar(calendarTree),
      );
      p.payload = utf8.decode(serializeIcalendarSchedulingMessage(restored));
      p.payloadDigest = sha256.convert(utf8.encode(p.payload)).toString();
      p.sequence = 1;
      final ledger = restored.events.map(component).toList();
      final outgoing = {
        ...checkpoint,
        'state': protocol.toJson(),
        'overrides': projected.$1.toJson(),
      };
      facts = {
        'version': 3,
        'canonical': checkpoint,
        'outgoing': outgoing,
        'ledger': ledger,
        'projectionOriginals': projected.$2.map((v) => v.toJson()).toList(),
      };
      p.projection = jsonEncode({'version': 3, 'components': ledger});
    }
    final current = {
      'projection': p.projection,
      'payload': p.payload,
      'method': p.method,
      'sequence': p.sequence,
      'stamp': p.stamp.toIso8601String(),
    };
    final kind = rangeCancel ? 'rangeCancel' : 'rangeRestore';
    if (rangeCancel) {
      final cancelled = projectPublishedRangeCancellation(
        basis: message.source,
        originalStart: point,
        sequence: 1,
        stamp: state.version.stamp,
      );
      p.payload = utf8.decode(
        serializeIcalendarSchedulingMessage(cancelled.message),
      );
      p.payloadDigest = sha256.convert(utf8.encode(p.payload)).toString();
      p.method = 'CANCEL';
      p.sequence = 1;
      p.projection = jsonEncode({
        'version': 7,
        'kind': kind,
        'target': point.toJson(),
        'components': cancelled.message.events.map(component).toList(),
      });
    }
    facts.remove('version');
    p.snapshot = jsonEncode({
      'version': 7,
      'kind': kind,
      'currentVersion': 3,
      'facts': facts,
      'currentMessage': current,
      'canonical': checkpoint,
      'comparison': checkpoint,
      'range': {
        'anchor': point.toJson(),
        'active': rangeCancel,
        'sequence': 1,
        'stamp': p.stamp.toIso8601String(),
        'installedRevision': null,
        'installedKey': null,
      },
    });
    await CalendarSchedulingPublicationRecord.db.updateRow(
      s,
      p,
      transaction: tx,
    );
  }
  meeting.latestPublicationId = p.id;
  await CalendarSchedulingMeetingRecord.db.updateRow(
    s,
    meeting,
    transaction: tx,
  );
  await CalendarSchedulingDeliveryRecord.db.insertRow(
    s,
    CalendarSchedulingDeliveryRecord(
      scopeKey: scope,
      publicationId: p.id!,
      recipientAddress: recipient,
      routeRef: recipient,
      nextAttemptAt: now,
    ),
    transaction: tx,
  );
  return {'eventId': event.id.toString(), 'publicationId': p.id.toString()};
});

Future<Map<String, String>> _informationSeed(
  Session s,
  _Host host,
  String method, {
  bool occurrences = false,
}) async {
  host.scope = 'scheduling-work-probe:${Uuid().v4obj()}';
  s.updateAuthenticated(
    AuthenticationInfo('synthetic', {}, authId: 'information-probe'),
  );
  try {
    final service = CalendarModule.service(s);
    final calendar = (await service.create(
      CalendarCreateRequest(
        displayName: 'Synthetic information worker',
        availabilityZoneId: 'Etc/UTC',
        noRuleFallback: CalendarNoRuleFallback.free,
      ),
    ))!;
    final content = CalendarEventContent(
      summary: 'Information worker fixture',
      recurrence: occurrences
          ? CalendarEventRecurrence(
              rule: CalendarEventRule(
                frequency: CalendarEventFrequency.daily,
                count: 5,
                byDay: [],
                byMonthDay: [],
                byYearDay: [],
                byWeekNo: [],
                byMonth: [],
                byHour: [],
                byMinute: [],
                bySetPosition: [],
              ),
              inclusions: [],
              exclusions: [],
            )
          : null,
      timing: CalendarEventTiming(
        kind: CalendarEventTimeKind.utc,
        start: CalendarEventCivil(year: 2027, month: 1, day: 2, hour: 9),
      ),
    );
    final event = (await service.createEvent(
      CalendarEventCreateRequest(
        calendarId: calendar.calendarId,
        content: content,
      ),
    ))!;
    var revision = 1;
    CalendarEventTiming point(int day) => CalendarEventTiming(
      kind: CalendarEventTimeKind.utc,
      start: CalendarEventCivil(year: 2027, month: 1, day: day, hour: 9),
    );
    if (occurrences) {
      for (final future in [false, true]) {
        await service.changeOccurrence(
          CalendarEventOccurrenceChange(
            eventId: event.eventId,
            expectedRevision: revision++,
            originalStart: point(future ? 4 : 3),
            action: future
                ? CalendarEventOccurrenceAction.replaceFutureTiming
                : CalendarEventOccurrenceAction.replaceSingleTiming,
            replacement: point(future ? 5 : 4),
          ),
        );
      }
    }
    var receipt = await service.saveAndPublishInformation(
      CalendarSchedulingSaveRequest(
        eventId: event.eventId,
        expectedRevision: revision++,
        commandId: Uuid().v4obj(),
        content: content,
        recipients: ['mailto:guest@example.invalid'],
      ),
    );
    if (occurrences) {
      for (final future in [false, true]) {
        await service.changeOccurrence(
          CalendarEventOccurrenceChange(
            eventId: event.eventId,
            expectedRevision: revision++,
            originalStart: point(future ? 4 : 3),
            action: future
                ? CalendarEventOccurrenceAction.clearFutureTiming
                : CalendarEventOccurrenceAction.clearSingleTiming,
          ),
        );
      }
      receipt = await service.saveAndPublishInformation(
        CalendarSchedulingSaveRequest(
          eventId: event.eventId,
          expectedRevision: revision++,
          commandId: Uuid().v4obj(),
          content: content,
          recipients: ['mailto:guest@example.invalid'],
        ),
      );
      final saved = (await CalendarSchedulingPublicationRecord.db.findById(
        s,
        receipt.publicationId,
      ))!;
      final message = parseIcalendarSchedulingMessage(
        utf8.encode(saved.payload),
      );
      if (message.events.length != 3 ||
          message.events.where((e) => e.isOverride).length != 2) {
        throw StateError('Retained information reset packet was incomplete');
      }
    }
    if (method != 'INFORMATION') {
      receipt = await service.cancelPublishedInformation(
        CalendarSchedulingCancelRequest(
          eventId: event.eventId,
          expectedRevision: revision++,
          commandId: Uuid().v4obj(),
        ),
      );
    }
    if (method == 'INFORMATION_REOPEN') {
      receipt = await service.reopenPublishedInformation(
        CalendarSchedulingReopenRequest(
          eventId: event.eventId,
          expectedRevision: revision++,
          commandId: Uuid().v4obj(),
        ),
      );
    }
    return {
      'eventId': event.eventId.toString(),
      'publicationId': receipt.publicationId.toString(),
      'revision': revision.toString(),
    };
  } finally {
    s.updateAuthenticated(null);
  }
}

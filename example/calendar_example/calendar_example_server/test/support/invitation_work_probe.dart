import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_server/serverpod_calendar_server.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';
import 'package:calendar_example_server/src/generated/serverpod.dart'
    as generated;

import 'package:calendar_example_server/src/imip_ingress.dart';
import 'package:calendar_example_server/src/invitation_response_mime.dart';
import 'package:calendar_example_server/src/synthetic_imip_input.dart';
import 'package:crypto/crypto.dart';

import 'timezone_work_probe.dart';

File _responseFile(String scope, String suffix) => File(
  '../../../.local/invitation-response-probe-${scope.split(':').last}.$suffix',
);

final class _ResponseHost implements CalendarInvitationResponseHost {
  _ResponseHost(this.host);
  final _Host host;
  @override
  CalendarAuthorizationGuarantee get guarantee => host.guarantee;
  @override
  Future<CalendarInvitationResponseAuthority> resolve(
    Session s,
    CalendarInvitationResponsePolicyContext c,
    Transaction tx,
  ) async => CalendarInvitationResponseAuthority(
    attendeeAddress: host.recipient.calendarAddress,
    authorityRef: 'verified-probe',
    organizer: CalendarSchedulingRoute(
      c.invitation.organizer,
      'verified-probe-route',
    ),
  );
  @override
  Future<CalendarAuthorizationVerdict> authorize(
    Session s,
    CalendarInvitationResponsePolicyContext c,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    if (!host.acceptsRecipient(c.recipient) ||
        (host.rehearsal == null &&
            await _responseFile(host.scope, 'revoked').exists())) {
      return CalendarAuthorizationVerdict.deny;
    }
    if ({
          CalendarInvitationResponseOperation.dispatch,
          CalendarInvitationResponseOperation.dispatchOccurrence,
          CalendarInvitationResponseOperation.dispatchBundleMaster,
          CalendarInvitationResponseOperation.dispatchBundleOccurrence,
          CalendarInvitationResponseOperation.dispatchRecurringOccurrence,
          CalendarInvitationResponseOperation.dispatchOccurrenceSuffix,
        }.contains(c.operation) &&
        c.actor != null) {
      throw StateError('Fabricated dispatch actor');
    }
    if (host.pause == 'bundle-response-before' &&
        {
          CalendarInvitationResponseOperation.sendBundleMaster,
          CalendarInvitationResponseOperation.sendBundleOccurrence,
          CalendarInvitationResponseOperation.sendRecurringOccurrence,
        }.contains(c.operation) &&
        phase == CalendarAuthorizationPhase.finalWrite) {
      stdout.writeln('INVITATION_PAUSED ${jsonEncode(c.receipt!.toJson())}');
      await Completer<void>().future;
    }
    if (host.pause == 'suffix-commit-before' &&
        c.operation ==
            CalendarInvitationResponseOperation.sendOccurrenceSuffix &&
        phase == CalendarAuthorizationPhase.finalWrite) {
      stdout.writeln(
        'INVITATION_PAUSED ${jsonEncode(c.suffixReceipt!.toJson())}',
      );
      await Completer<void>().future;
    }
    return host.authorizeRehearsal(
      s,
      tx,
      c.recipient.scopeKey,
      c.operation ==
                  CalendarInvitationResponseOperation
                      .dispatchOccurrenceSuffix ||
              c.operation ==
                  CalendarInvitationResponseOperation.sendOccurrenceSuffix
          ? 'attendeeSuffixResponse'
          : 'attendeeResponse',
      c.authority?.organizer,
    );
  }
}

final class _RefreshHost implements CalendarAttendeeRefreshHost {
  _RefreshHost(this.host);

  final _Host host;

  @override
  CalendarAuthorizationGuarantee get guarantee => host.guarantee;

  @override
  Future<CalendarInvitationResponseAuthority> resolve(
    Session session,
    CalendarAttendeeRefreshContext c,
    Transaction tx,
  ) async => CalendarInvitationResponseAuthority(
    attendeeAddress: host.recipient.calendarAddress,
    authorityRef: 'verified-probe',
    organizer: CalendarSchedulingRoute(
      c.invitation.organizer,
      'verified-probe-route',
    ),
  );

  @override
  Future<CalendarAuthorizationVerdict> authorize(
    Session session,
    CalendarAttendeeRefreshContext c,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    if (!host.acceptsRecipient(c.recipient) ||
        (host.rehearsal == null &&
            await _responseFile(host.scope, 'revoked').exists())) {
      return CalendarAuthorizationVerdict.deny;
    }
    if (c.operation == CalendarAttendeeRefreshOperation.send &&
        phase == CalendarAuthorizationPhase.finalWrite &&
        host.pause == 'refresh-commit-before') {
      stdout.writeln(
        'INVITATION_PAUSED ${jsonEncode({'digest': c.payloadDigest})}',
      );
      await Completer<void>().future;
    }
    return host.authorizeRehearsal(
      session,
      tx,
      c.recipient.scopeKey,
      'attendeeRefresh',
      c.authority?.organizer,
    );
  }
}

final class _AttendeeCounterHost implements CalendarAttendeeCounterHost {
  _AttendeeCounterHost(this.host);
  final _Host host;

  @override
  CalendarAuthorizationGuarantee get guarantee => host.guarantee;

  @override
  Future<CalendarInvitationResponseAuthority> resolve(
    Session session,
    CalendarAttendeeCounterContext c,
    Transaction tx,
  ) async => CalendarInvitationResponseAuthority(
    attendeeAddress: c.recipient.calendarAddress,
    authorityRef: 'verified-probe',
    organizer: CalendarSchedulingRoute(
      c.invitation.organizer,
      'verified-probe-route',
    ),
  );

  @override
  Future<CalendarAttendeeDeclineProof> correlateDecline(
    Session session,
    CalendarAttendeeDeclineDelivery delivery,
    IcalendarSchedulingMessage decline,
  ) async => CalendarAttendeeDeclineProof(
    recipient: host.recipient,
    proposalId: UuidValue.fromString(delivery.originReference),
    organizerAddress: 'mailto:organizer@example.invalid',
    authorityRef: 'verified-probe',
    originRouteRef: 'verified-decline-route',
    correlationRef: 'fixture:${delivery.originReference}',
  );

  @override
  Future<CalendarAuthorizationVerdict> authorize(
    Session session,
    CalendarAttendeeCounterContext c,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    if (!host.acceptsRecipient(c.recipient)) {
      return CalendarAuthorizationVerdict.deny;
    }
    if (phase == CalendarAuthorizationPhase.finalWrite &&
        ((c.operation == CalendarAttendeeCounterOperation.send &&
                host.pause == 'counter-commit-before') ||
            (c.operation == CalendarAttendeeCounterOperation.receiveDecline &&
                host.pause == 'attendee-decline-before'))) {
      stdout.writeln(
        'INVITATION_PAUSED ${jsonEncode({'digest': c.payloadDigest})}',
      );
      await Completer<void>().future;
    }
    return host.authorizeRehearsal(
      session,
      tx,
      c.recipient.scopeKey,
      'attendeeCounter',
      c.authority?.organizer,
    );
  }
}

final class _ResponseTransport implements CalendarInvitationResponseTransport {
  _ResponseTransport(this.host, {this.refresh = false, this.counter = false});
  final _Host host;
  final bool refresh;
  final bool counter;
  @override
  Future<CalendarSchedulingTransportResult> submit(
    Session s,
    CalendarInvitationResponseSubmission input,
  ) async {
    final mime = composeSyntheticInvitationResponseMime(
      input,
      requireProtection: false,
      refresh: refresh,
      counter: counter,
    );
    final evidence = {
      'mimeDigest': sha256.convert(utf8.encode(mime)).toString(),
      'key': input.deliveryKey.toString(),
      'digest': sha256.convert(utf8.encode(input.payload)).toString(),
    };
    if (host.pause == 'response-before') {
      stdout.writeln('INVITATION_PAUSED ${jsonEncode(evidence)}');
      await Completer<void>().future;
    }
    final spool = host.rehearsal?.spool;
    final file = spool == null
        ? _responseFile(input.scopeKey, 'jsonl')
        : File('${spool.path}/${input.deliveryKey}.jsonl');
    await file.writeAsString(
      '${jsonEncode(evidence)}\n',
      mode: FileMode.append,
      flush: true,
    );
    if (host.pause == 'response-after') {
      stdout.writeln('INVITATION_PAUSED ${jsonEncode(evidence)}');
      await Completer<void>().future;
    }
    return const CalendarSchedulingTransportResult(
      CalendarSchedulingTransportOutcome.accepted,
    );
  }
}

final class _AdditionHost implements CalendarInvitationAddHost {
  _AdditionHost(this.host);
  final _Host host;

  @override
  CalendarAuthorizationGuarantee get guarantee => host.guarantee;

  @override
  Future<CalendarInvitationAddTarget> resolveDelivery(
    Session session,
    CalendarInvitationDelivery delivery,
    IcalendarSchedulingMessage message,
  ) async {
    const prefix = 'verified-add:';
    if (!delivery.namespace.startsWith(prefix) ||
        delivery.originReference != 'verified-probe' ||
        message.uid != 'invitation:${host.scope.split(':').last}') {
      throw StateError('Foreign ADD fixture');
    }
    return CalendarInvitationAddTarget(
      host.recipient,
      UuidValue.fromString(delivery.namespace.substring(prefix.length)),
    );
  }

  @override
  Future<CalendarAuthorizationVerdict> authorize(
    Session session,
    CalendarInvitationAddContext context,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    if (!host.acceptsRecipient(context.recipient) ||
        context.originReference != 'verified-probe') {
      return CalendarAuthorizationVerdict.deny;
    }
    if (phase == CalendarAuthorizationPhase.finalWrite &&
        (context.operation == CalendarInvitationAddOperation.receive &&
                host.pause == 'add-receive-before' ||
            context.operation == CalendarInvitationAddOperation.apply &&
                host.pause == 'add-apply-before')) {
      stdout.writeln('INVITATION_PAUSED {}');
      await Completer<void>().future;
    }
    return host.authorizeRehearsal(
      session,
      tx,
      context.recipient.scopeKey,
      'invitation',
      null,
    );
  }
}

final class _Host implements CalendarInvitationHost {
  _Host(this.rehearsal);
  final TimezoneWorkProbe? rehearsal;
  String scope = '', pause = '';
  @override
  CalendarAuthorizationGuarantee get guarantee =>
      TimezoneWorkProbe.guarantee(rehearsal);
  CalendarInvitationRecipient get recipient => _recipient(scope);
  CalendarInvitationRecipient _recipient(String scopeKey) =>
      CalendarInvitationRecipient(
        scopeKey: scopeKey,
        key: 'recipient',
        calendarAddress: 'mailto:recipient@example.invalid',
      );
  bool acceptsRecipient(CalendarInvitationRecipient candidate) =>
      candidate.same(
        rehearsal == null ? recipient : _recipient(candidate.scopeKey),
      ) &&
      candidate.scopeKey.startsWith('invitation-probe:');

  Future<CalendarAuthorizationVerdict> authorizeRehearsal(
    Session session,
    Transaction tx,
    String scopeKey,
    String purpose,
    CalendarSchedulingRoute? route,
  ) async {
    final probe = rehearsal;
    if (probe == null) return CalendarAuthorizationVerdict.allow;
    final decision = await probe.lockPolicy(
      session,
      tx,
      scopeKey,
      route == null ? 'invitation' : purpose,
      address: route?.address ?? '',
      route: route?.routeRef ?? '',
    );
    return decision == null
        ? CalendarAuthorizationVerdict.deny
        : CalendarAuthorizationVerdict.allow;
  }

  @override
  Future<CalendarInvitationRecipient> resolveDelivery(
    Session s,
    CalendarInvitationDelivery d,
    IcalendarSchedulingMessage m,
  ) async {
    if (!scope.startsWith('invitation-probe:') ||
        d.originReference != 'verified-probe' ||
        m.events.any(
          (part) =>
              part.participants.organizer?.address !=
              'mailto:organizer@example.invalid',
        )) {
      throw StateError('Foreign fixture');
    }
    return recipient;
  }

  @override
  Future<CalendarInvitationRecipient> resolveCurrent(
    Session s,
    CalendarHostContext actor,
    Transaction tx,
  ) async => recipient;
  @override
  Future<CalendarAuthorizationVerdict> authorize(
    Session s,
    CalendarInvitationPolicyContext c,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    if (!acceptsRecipient(c.recipient)) {
      return CalendarAuthorizationVerdict.deny;
    }
    if (c.operation == CalendarInvitationOperation.receiveOccurrence &&
            c.link?.bundledRequest == true ||
        pause == 'deny-detached-ingress' &&
            c.operation ==
                CalendarInvitationOperation.receiveDetachedBundleRequest ||
        pause == 'revoke-detached-apply' &&
            c.operation ==
                CalendarInvitationOperation.applyDetachedBundleUpdate &&
            phase == CalendarAuthorizationPhase.finalWrite) {
      return CalendarAuthorizationVerdict.deny;
    }
    if (pause == 'before' &&
        c.operation == CalendarInvitationOperation.receive &&
        phase == CalendarAuthorizationPhase.finalWrite) {
      stdout.writeln('INVITATION_PAUSED ${jsonEncode(c.receipt!.toJson())}');
      await Completer<void>().future;
    }
    if (pause == 'adopt-before' &&
        c.operation == CalendarInvitationOperation.adopt &&
        phase == CalendarAuthorizationPhase.finalWrite) {
      stdout.writeln('INVITATION_PAUSED ${jsonEncode(c.link!.toJson())}');
      await Completer<void>().future;
    }
    if (pause == 'bundle-before' &&
        {
          CalendarInvitationOperation.applyBundleUpdate,
          CalendarInvitationOperation.applyDetachedBundleUpdate,
          CalendarInvitationOperation.applyBundleCancellation,
          CalendarInvitationOperation.reopenBundle,
        }.contains(c.operation) &&
        phase == CalendarAuthorizationPhase.finalWrite) {
      stdout.writeln(
        'INVITATION_PAUSED ${jsonEncode(c.applicationReceipt!.toJson())}',
      );
      await Completer<void>().future;
    }
    if (pause == 'apply-before' &&
        c.operation == CalendarInvitationOperation.apply &&
        phase == CalendarAuthorizationPhase.finalWrite) {
      stdout.writeln(
        'INVITATION_PAUSED ${jsonEncode(c.applicationReceipt!.toJson())}',
      );
      await Completer<void>().future;
    }
    if (pause == 'occurrence-before' &&
        {
          CalendarInvitationOperation.applyOccurrenceUpdate,
          CalendarInvitationOperation.applyOccurrenceCancellation,
          CalendarInvitationOperation.applyRangeUpdate,
          CalendarInvitationOperation.applyRangeCancellation,
          CalendarInvitationOperation.applyRangeRestoration,
        }.contains(c.operation) &&
        phase == CalendarAuthorizationPhase.finalWrite) {
      stdout.writeln(
        'INVITATION_PAUSED ${jsonEncode(c.occurrenceReceipt!.toJson())}',
      );
      await Completer<void>().future;
    }
    if (pause == 'cancel-apply-before' &&
        c.operation == CalendarInvitationOperation.applyCancellation &&
        phase == CalendarAuthorizationPhase.finalWrite) {
      stdout.writeln(
        'INVITATION_PAUSED ${jsonEncode(c.applicationReceipt!.toJson())}',
      );
      await Completer<void>().future;
    }
    return authorizeRehearsal(s, tx, c.recipient.scopeKey, 'invitation', null);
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
  Future<List<CalendarAuthorizationDecision>> authorizeBatch(
    Session s,
    CalendarHostContext c,
    List<CalendarAuthorizationRequest> requests,
    Transaction tx,
    CalendarAuthorizationPhase phase,
  ) async {
    if (host.pause == 'native-before' &&
        phase == CalendarAuthorizationPhase.finalWrite &&
        requests.any(
          (r) =>
              r.occurrenceChange?.action ==
                  CalendarEventOccurrenceAction.cancelFuture ||
              r.occurrenceChange?.action ==
                  CalendarEventOccurrenceAction.restoreFuture,
        )) {
      stdout.writeln('INVITATION_PAUSED {}');
      await Completer<void>().future;
    }
    final verdict = c.scopeKey == host.scope
        ? await host.authorizeRehearsal(s, tx, c.scopeKey, 'invitation', null)
        : CalendarAuthorizationVerdict.deny;
    return [
      for (final r in requests)
        CalendarAuthorizationDecision(
          key: r.key,
          verdict: verdict,
          discloseMutationReceipt: true,
          disclosedGroups: CalendarFieldGroup.values,
          eventDisclosedGroups: CalendarEventFieldGroup.values,
        ),
    ];
  }

  @override
  Future<CalendarHostContext> resolveContext(Session s) async =>
      CalendarHostContext(
        principalId: 'recipient',
        scopeKey: host.scope,
        policyRevision: 'synthetic-probe-v1',
      );
}

Future<void> main(List<String> args) async {
  final pod = generated.Serverpod([
    '--mode=test',
    '--server-id=invitation-probe-${args.first}',
    '--apply-migrations',
  ]);
  final session = await pod.createSession(enableLogging: false);
  final database = (await session.db.unsafeQuery('SELECT current_database()'))
      .single
      .single;
  final rehearsal = TimezoneWorkProbe.forDatabase(database);
  if (rehearsal == null &&
      !{
        'calendar_example_test',
        'calendar_example_test_attendee_counter',
        'calendar_example_test_recurring_refresh',
        'calendar_example_test_single_refresh',
        'calendar_example_test_single_counter',
        'calendar_example_test_suffix_response',
        'calendar_example_test_detached_bundle',
      }.contains(database)) {
    throw StateError('Synthetic test storage required');
  }
  final host = _Host(rehearsal);
  CalendarModule.install(
    pod,
    policy: _Policy(host),
    timezoneActivationGeneration: rehearsal?.generation,
    options: CalendarModuleOptions(
      requiredWriteGuarantee: host.guarantee,
      policyTimeout: Duration(seconds: 30),
    ),
    invitations: CalendarInvitationRuntime(
      host: host,
      addHost: _AdditionHost(host),
      attendeeRefresh: CalendarAttendeeRefreshRuntime(
        host: _RefreshHost(host),
        transport: _ResponseTransport(host, refresh: true),
      ),
      attendeeCounter: CalendarAttendeeCounterRuntime(
        host: _AttendeeCounterHost(host),
        transport: _ResponseTransport(host, counter: true),
      ),
      responses: CalendarInvitationResponseRuntime(
        options: CalendarInvitationResponseOptions(
          recurringOccurrences: CalendarRecurringResponseOptions(
            enabled:
                Platform
                    .environment['CALENDAR_INVITATION_PROBE_RECURRING_RESPONSES'] ==
                'true',
          ),
        ),
        host: _ResponseHost(host),
        transport: _ResponseTransport(host),
      ),
    ),
  );
  await pod.start();
  stdout.writeln('INVITATION_READY');
  try {
    await for (final line
        in stdin.transform(utf8.decoder).transform(const LineSplitter())) {
      final input = jsonDecode(line) as Map<String, dynamic>;
      final caseId = UuidValue.fromString(input['caseId'] as String).toString();
      host.scope = 'invitation-probe:$caseId';
      host.pause = input['pause'] as String? ?? '';
      Object? result;
      try {
        if (rehearsal != null &&
            (input['command'] as String).startsWith('timezone-')) {
          try {
            result = await rehearsal.command(
              session,
              input,
              (scope) => host.scope = scope,
              (phase) => stdout.writeln(
                'INVITATION_PAUSED ${jsonEncode(phase)}',
              ),
            );
          } catch (error) {
            result = {'error': error.toString()};
          }
          stdout.writeln('INVITATION_RESULT ${jsonEncode(result)}');
          continue;
        }
        switch (input['command']) {
          case 'native-seed':
            session.updateAuthenticated(
              AuthenticationInfo('recipient', {}, authId: 'invitation-probe'),
            );
            try {
              final service = CalendarModule.service(session);
              final parent = (await service.create(
                CalendarCreateRequest(
                  displayName: 'Synthetic native future',
                  availabilityZoneId: 'UTC',
                  noRuleFallback: CalendarNoRuleFallback.free,
                ),
              ))!;
              result = (await service.createEvent(
                CalendarEventCreateRequest(
                  calendarId: parent.calendarId,
                  content: CalendarEventContent(
                    timing: CalendarEventTiming(
                      kind: CalendarEventTimeKind.utc,
                      start: CalendarEventCivil(
                        year: 2026,
                        month: 1,
                        day: 1,
                        hour: 9,
                      ),
                      duration: CalendarEventDuration(hours: 1),
                    ),
                    recurrence: CalendarEventRecurrence(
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
                    ),
                  ),
                ),
              ))!.toJson();
            } finally {
              session.updateAuthenticated(null);
            }
          case 'native-change':
            session.updateAuthenticated(
              AuthenticationInfo('recipient', {}, authId: 'invitation-probe'),
            );
            try {
              final receipt = await CalendarModule.service(session)
                  .changeOccurrence(
                    CalendarEventOccurrenceChange.fromJson(
                      input['request'] as Map<String, dynamic>,
                    ),
                  );
              if (host.pause == 'native-after') {
                stdout.writeln('INVITATION_PAUSED {}');
                await Completer<void>().future;
              }
              result = receipt!.toJson();
            } finally {
              session.updateAuthenticated(null);
            }
          case 'native-inspect':
            final id = UuidValue.fromString(input['eventId'] as String);
            final row = (await CalendarEventRecord.db.findById(session, id))!;
            final calendar = (await CalendarIdentityRecord.db.findById(
              session,
              row.calendarId,
            ))!;
            if (calendar.scopeKey != host.scope) {
              throw StateError('Wrong synthetic scope');
            }
            final data = (await CalendarEventDataRecord.db.findFirstRow(
              session,
              where: (t) => t.eventId.equals(id),
            ))!;
            result = {
              'revision': row.revision,
              'cutoff': data.timingOverrides?.cancelledFrom?.start.day,
            };
          case 'suffix-freeze':
          case 'suffix-send':
            session.updateAuthenticated(
              AuthenticationInfo('recipient', {}, authId: 'invitation-probe'),
            );
            try {
              final service = CalendarModule.service(session);
              if (input['command'] == 'suffix-freeze') {
                CalendarEventTiming original(int day) => CalendarEventTiming(
                  kind: CalendarEventTimeKind.utc,
                  start: CalendarEventCivil(
                    year: 2030,
                    month: 1,
                    day: day,
                    hour: 9,
                  ),
                );
                final first = original(3), last = original(5);
                final preview = await service.occurrenceSuffixResponse(
                  UuidValue.fromString(input['entryId'] as String),
                  first,
                  last,
                );
                result = CalendarInvitationSuffixResponseRequest(
                  commandId: const Uuid().v4obj(),
                  invitationId: preview.invitationId,
                  expectedInvitationRevision: preview.invitationRevision,
                  sourceId: preview.sourceId,
                  evidenceId: preview.evidenceId,
                  evidenceRevision: preview.evidenceRevision,
                  evidenceDigest: preview.evidenceDigest,
                  firstOriginal: first,
                  lastOriginal: last,
                  expectedRevisions: preview.targets
                      .map((t) => t.current.revision)
                      .toList(),
                  choice: CalendarInvitationResponseChoice.tentative,
                ).toJson();
              } else {
                final receipt = await service.sendOccurrenceSuffixResponse(
                  CalendarInvitationSuffixResponseRequest.fromJson(
                    input['request'] as Map<String, dynamic>,
                  ),
                );
                result = receipt.toJson();
                if (host.pause == 'suffix-commit-after') {
                  stdout.writeln('INVITATION_PAUSED ${jsonEncode(result)}');
                  await Completer<void>().future;
                }
              }
            } finally {
              session.updateAuthenticated(null);
            }
          case 'response':
          case 'bundle-response':
          case 'bundle-occurrence-response':
          case 'recurring-response':
          case 'recurring-response-freeze':
            session.updateAuthenticated(
              AuthenticationInfo('recipient', {}, authId: 'invitation-probe'),
            );
            try {
              final service = CalendarModule.service(session);
              final request = CalendarInvitationResponseRequest.fromJson(
                input['request'] as Map<String, dynamic>,
              );
              if (input['command'] == 'recurring-response-freeze') {
                final point = input['originalStart'] == null
                    ? CalendarEventTiming(
                        kind: CalendarEventTimeKind.utc,
                        start: CalendarEventCivil(
                          year: 2030,
                          month: 1,
                          day: 1,
                          hour: 9,
                        ),
                      )
                    : CalendarEventTiming.fromJson(
                        input['originalStart'] as Map<String, dynamic>,
                      );
                final opened = input['openedId'] == null
                    ? request.invitationId
                    : UuidValue.fromString(input['openedId'] as String);
                final view = await service.recurringOccurrenceResponse(
                  opened,
                  point,
                );
                result = CalendarInvitationRecurringOccurrenceResponseRequest(
                  request: request,
                  openedInvitationId: opened,
                  originalStart: point,
                  selectionHeadId: view.selectionHeadId,
                  expectedSelectionRevision: view.selectionRevision,
                  selectionEvidenceId: view.selectionEvidenceId!,
                  selectionDigest: view.selectionDigest!,
                ).toJson();
                break;
              }
              final receipt = input['command'] == 'recurring-response'
                  ? await service.sendRecurringOccurrenceResponse(
                      CalendarInvitationRecurringOccurrenceResponseRequest.fromJson(
                        input['selectionRequest'] as Map<String, dynamic>,
                      ),
                    )
                  : input['command'] == 'bundle-occurrence-response'
                  ? await service.sendInvitationBundleOccurrenceResponse(
                      CalendarInvitationBundleOccurrenceResponseRequest(
                        request: request,
                        originalStart: input['originalStart'] == null
                            ? CalendarEventTiming(
                                kind: CalendarEventTimeKind.utc,
                                start: CalendarEventCivil(
                                  year: 2030,
                                  month: 1,
                                  day: 1,
                                  hour: 9,
                                ),
                              )
                            : CalendarEventTiming.fromJson(
                                input['originalStart'] as Map<String, dynamic>,
                              ),
                      ),
                    )
                  : input['command'] == 'bundle-response'
                  ? await service.sendInvitationBundleResponse(request)
                  : await service.sendInvitationResponse(request);
              if (host.pause == 'bundle-response-after') {
                stdout.writeln(
                  'INVITATION_PAUSED ${jsonEncode(receipt.toJson())}',
                );
                await Completer<void>().future;
              }
              result = receipt.toJson();
            } finally {
              session.updateAuthenticated(null);
            }
          case 'attendee-refresh':
            session.updateAuthenticated(
              AuthenticationInfo('recipient', {}, authId: 'invitation-probe'),
            );
            try {
              result =
                  (await CalendarModule.service(session).requestAttendeeRefresh(
                    CalendarAttendeeRefreshCommand.fromJson(
                      input['request'] as Map<String, dynamic>,
                    ),
                  )).toJson();
              if (host.pause == 'refresh-commit-after') {
                stdout.writeln('INVITATION_PAUSED ${jsonEncode(result)}');
                await Completer<void>().future;
              }
            } finally {
              session.updateAuthenticated(null);
            }
          case 'attendee-counter':
            session.updateAuthenticated(
              AuthenticationInfo('recipient', {}, authId: 'invitation-probe'),
            );
            try {
              result =
                  (await CalendarModule.service(session).proposeAttendeeCounter(
                    CalendarAttendeeCounterCommand.fromJson(
                      input['request'] as Map<String, dynamic>,
                    ),
                  )).toJson();
              if (host.pause == 'counter-commit-after') {
                stdout.writeln('INVITATION_PAUSED ${jsonEncode(result)}');
                await Completer<void>().future;
              }
            } finally {
              session.updateAuthenticated(null);
            }
          case 'attendee-decline':
            final body = [
              'BEGIN:VCALENDAR',
              'VERSION:2.0',
              'PRODID:-//Synthetic decline probe//EN',
              'METHOD:DECLINECOUNTER',
              'BEGIN:VEVENT',
              'UID:invitation:$caseId',
              'DTSTAMP:20260101T000000Z',
              'SEQUENCE:${input['instance'] == true ? 2 : 0}',
              if (input['instance'] == true) 'RECURRENCE-ID:20300103T090000Z',
              'ORGANIZER:mailto:organizer@example.invalid',
              'ATTENDEE:${host.recipient.calendarAddress}',
              'END:VEVENT',
              'END:VCALENDAR',
              '',
            ].join('\r\n');
            final proposalId = input['proposalId'] as String;
            result = (await CalendarModule.receiveAttendeeDecline(
              session,
              CalendarAttendeeDeclineDelivery(
                ingressKey: 'fixture-decline',
                originReference: proposalId,
                bytes: Uint8List.fromList(utf8.encode(body)),
              ),
            )).toString();
            if (host.pause == 'attendee-decline-after') {
              stdout.writeln('INVITATION_PAUSED ${jsonEncode({'id': result})}');
              await Completer<void>().future;
            }
          case 'counter-expire-lease':
            await session.db.unsafeQuery(
              'UPDATE serverpod_calendar_attendee_counter '
              'SET "nextAttemptAt" = clock_timestamp() - interval \'1 hour\', '
              '"leaseUntil" = clock_timestamp() - interval \'1 hour\' '
              'WHERE "scopeKey" = @scope AND "terminalAt" IS NULL',
              parameters: QueryParameters.named({'scope': host.scope}),
            );
            result = true;
          case 'response-work':
            await CalendarModule.runInvitationResponseMaintenance(session);
            result = true;
          case 'refresh-expire-lease':
            await session.db.unsafeQuery(
              'UPDATE serverpod_calendar_attendee_refresh '
              'SET "nextAttemptAt" = clock_timestamp() - interval \'1 hour\', '
              '"leaseUntil" = clock_timestamp() - interval \'1 hour\' '
              'WHERE "scopeKey" = @scope AND "terminalAt" IS NULL',
              parameters: QueryParameters.named({'scope': host.scope}),
            );
            result = true;
          case 'response-expire-lease':
            final rows = await CalendarInvitationResponseRecord.db.find(
              session,
              where: (t) => t.scopeKey.equals(host.scope),
            );
            for (final row in rows.where((r) => r.terminalAt == null)) {
              row.nextAttemptAt = DateTime.utc(2020);
              row.leaseUntil = DateTime.utc(2020);
              await CalendarInvitationResponseRecord.db.updateRow(session, row);
            }
            result = true;
          case 'suffix-expire-lease':
            await session.db.unsafeQuery(
              '''UPDATE calendar_inv_suffix_response SET
              "nextAttemptAt" = clock_timestamp() - interval '1 hour',
              "leaseUntil" = clock_timestamp() - interval '1 hour'
              WHERE "scopeKey" = @scope AND "terminalAt" IS NULL''',
              parameters: QueryParameters.named({'scope': host.scope}),
            );
            result = true;
          case 'response-revoke':
            await _responseFile(
              host.scope,
              'revoked',
            ).writeAsString('Synthetic test revocation');
            result = true;
          case 'receive':
            const zoneId = 'Test/Activation';
            final named = rehearsal != null && input['named'] == true;
            final recurring = rehearsal != null
                ? input['recurring'] == true
                : Platform.environment['CALENDAR_INVITATION_PROBE_RECURRING'] ==
                      'true';
            final zone = named
                ? utf8
                      .decode(
                        serializeIcalendarSyntax(
                          IcalendarSyntaxDocument([
                            createIcalendarTimeZone(zoneId),
                          ]),
                        ),
                      )
                      .trimRight()
                : null;
            final body = [
              'BEGIN:VCALENDAR',
              'VERSION:2.0',
              'PRODID:-//Synthetic probe//EN',
              input['cancel'] == true ? 'METHOD:CANCEL' : 'METHOD:REQUEST',
              ?zone,
              if (input['bundleDetached'] != true) ...[
                'BEGIN:VEVENT',
                'UID:invitation:$caseId',
                'DTSTAMP:20260101T000000Z',
                if (input['sequence'] != null) 'SEQUENCE:${input['sequence']}',
                if (input['instance'] == true)
                  'RECURRENCE-ID${input['range'] == true ? ';RANGE=THISANDFUTURE' : ''}:${input['original'] ?? '20300103T090000Z'}',
                if (input['cancel'] == true) 'STATUS:CANCELLED',
                if (input['cancel'] != true)
                  if (named)
                    'DTSTART;TZID=$zoneId:20300103T090000'
                  else
                    'DTSTART:${input['restore'] == true ? '20300103T090000Z' : '20300101T090000Z'}',
                if (input['restore'] == true) 'DTEND:20300103T100000Z',
                if (input['cancel'] != true &&
                    input['instance'] != true &&
                    recurring) ...[
                  'DTEND:20300101T100000Z',
                  'RRULE:FREQ=DAILY;COUNT=3',
                  'EXDATE:20300102T090000Z',
                  'RDATE;VALUE=PERIOD:20300105T090000Z/PT2H',
                ],
                if (input['cancel'] != true)
                  'SUMMARY:${encodeIcalendarText(input['summary'] as String? ?? 'Review')}',
                'ORGANIZER:mailto:organizer@example.invalid',
                'ATTENDEE:mailto:recipient@example.invalid',
                'END:VEVENT',
              ],
              if (input['bundle'] == true)
                for (final future in [
                  false,
                  if (input['bundleDetached'] != true) true,
                ]) ...[
                  'BEGIN:VEVENT',
                  'UID:invitation:$caseId',
                  'DTSTAMP:20260102T000000Z',
                  if (future)
                    'SEQUENCE:12'
                  else if (input['bundleChild'] != null)
                    'SEQUENCE:${input['bundleChild']}',
                  'RECURRENCE-ID${future && input['bundleSingles'] != true ? ';RANGE=THISANDFUTURE' : ''}:2030010${future ? '5' : '3'}T090000Z',
                  'DTSTART:2030010${future ? '5' : '3'}T110000Z',
                  'DTEND:2030010${future ? '5' : '3'}T120000Z',
                  'SUMMARY:${!future && input['bundleChild'] != null ? 'Synthetic exception ${input['bundleChild']}' : 'Synthetic exception'}',
                  'ORGANIZER:mailto:organizer@example.invalid',
                  'ATTENDEE:mailto:recipient@example.invalid',
                  'END:VEVENT',
                ],
              'END:VCALENDAR',
              '',
            ].join('\r\n');
            final receipt = await receiveHostImipInvitation(
              session,
              namespace: 'process-loss',
              deliveryKey: input['key'] as String,
              originReference: 'verified-probe',
              outerProtection: ImipProtection.none,
              raw: composeSyntheticIngressMime(
                utf8.encode(body),
                method: input['cancel'] == true
                    ? IcalendarSchedulingMethod.cancel
                    : IcalendarSchedulingMethod.request,
              ),
            );
            if (host.pause == 'after') {
              stdout.writeln(
                'INVITATION_PAUSED ${jsonEncode(receipt.toJson())}',
              );
              await Completer<void>().future;
            }
            result = receipt.toJson();
          case 'add-receive':
            final body = [
              'BEGIN:VCALENDAR',
              'VERSION:2.0',
              'PRODID:-//ADD probe//EN',
              'METHOD:ADD',
              'BEGIN:VEVENT',
              'UID:invitation:$caseId',
              'DTSTAMP:20260102T000000Z',
              'SEQUENCE:1',
              'DTSTART:20300107T090000Z',
              'DTEND:20300107T100000Z',
              'SUMMARY:Review',
              'ORGANIZER:mailto:organizer@example.invalid',
              'END:VEVENT',
              'END:VCALENDAR',
              '',
            ].join('\r\n');
            final receipt = await receiveHostImipInvitationAdd(
              session,
              raw: composeSyntheticIngressMime(
                utf8.encode(body),
                method: IcalendarSchedulingMethod.add,
              ),
              outerProtection: ImipProtection.none,
              namespace: 'verified-add:${input['linkId']}',
              deliveryKey: 'add',
              originReference: 'verified-probe',
            );
            result = receipt.toJson();
            if (host.pause == 'add-receive-after') {
              stdout.writeln('INVITATION_PAUSED ${jsonEncode(result)}');
              await Completer<void>().future;
            }
          case 'add-review':
          case 'add-apply':
            session.updateAuthenticated(
              AuthenticationInfo('recipient', {}, authId: 'invitation-probe'),
            );
            try {
              final service = CalendarModule.service(session);
              result = input['command'] == 'add-review'
                  ? (await service.invitationAdds(null)).single.toJson()
                  : (await service.applyInvitationAdd(
                      CalendarInvitationAddCommand.fromJson(
                        input['request'] as Map<String, dynamic>,
                      ),
                    )).toJson();
              if (host.pause == 'add-apply-after') {
                stdout.writeln('INVITATION_PAUSED ${jsonEncode(result)}');
                await Completer<void>().future;
              }
            } finally {
              session.updateAuthenticated(null);
            }
          case 'calendar':
            session.updateAuthenticated(
              AuthenticationInfo('recipient', {}, authId: 'invitation-probe'),
            );
            try {
              result = (await CalendarModule.service(session).create(
                CalendarCreateRequest(
                  displayName: 'Synthetic adoption',
                  availabilityZoneId: 'UTC',
                  noRuleFallback: CalendarNoRuleFallback.free,
                ),
              ))!.calendarId.toString();
            } finally {
              session.updateAuthenticated(null);
            }
          case 'adopt':
            session.updateAuthenticated(
              AuthenticationInfo('recipient', {}, authId: 'invitation-probe'),
            );
            try {
              final receipt = await CalendarModule.service(session)
                  .adoptInvitation(
                    CalendarInvitationAdoptionRequest.fromJson(
                      input['request'] as Map<String, dynamic>,
                    ),
                  );
              if (host.pause == 'adopt-after') {
                stdout.writeln(
                  'INVITATION_PAUSED ${jsonEncode(receipt.toJson())}',
                );
                await Completer<void>().future;
              }
              result = receipt.toJson();
            } finally {
              session.updateAuthenticated(null);
            }
          case 'bundle-view':
            session.updateAuthenticated(
              AuthenticationInfo('recipient', {}, authId: 'invitation-probe'),
            );
            try {
              result =
                  (await CalendarModule.service(session)
                          .invitationBundleApplication(
                            UuidValue.fromString(input['entryId'] as String),
                          ))
                      .toJson();
            } finally {
              session.updateAuthenticated(null);
            }
          case 'bundle-apply':
            session.updateAuthenticated(
              AuthenticationInfo('recipient', {}, authId: 'invitation-probe'),
            );
            try {
              final service = CalendarModule.service(session);
              final request = CalendarInvitationApplyRequest.fromJson(
                input['request'] as Map<String, dynamic>,
              );
              final receipt = await switch (input['mode']) {
                'cancel' => service.applyInvitationBundleCancellation(request),
                'reopen' => service.applyInvitationBundleReopening(request),
                'detached' => service.applyInvitationDetachedBundleUpdate(
                  request,
                  CalendarEventTiming.fromJson(
                    input['original'] as Map<String, dynamic>,
                  ),
                ),
                _ => service.applyInvitationBundleUpdate(request),
              };
              if (host.pause == 'bundle-after') {
                stdout.writeln(
                  'INVITATION_PAUSED ${jsonEncode(receipt.toJson())}',
                );
                await Completer<void>().future;
              }
              result = receipt.toJson();
            } finally {
              session.updateAuthenticated(null);
            }
          case 'bundle-expire-source':
            final id = UuidValue.fromString(input['sourceId'] as String);
            final source = (await CalendarInvitationSourceRecord.db.findById(
              session,
              id,
            ))!;
            final entry = (await CalendarInvitationRecord.db.findById(
              session,
              source.entryId,
            ))!;
            if (entry.scopeKey != host.scope ||
                entry.dismissedAt == null ||
                source.inactiveAt == null) {
              throw StateError('Expected an inactive synthetic bundle source');
            }
            source.inactiveAt = DateTime.now().toUtc().subtract(
              const Duration(days: 31),
            );
            await CalendarInvitationSourceRecord.db.updateRow(session, source);
            final receipts = await CalendarInvitationReceiptRecord.db.find(
              session,
              where: (t) =>
                  t.scopeKey.equals(host.scope) & t.sourceId.equals(id),
            );
            for (final receipt in receipts) {
              const age = Duration(days: 31);
              receipt.receivedAt = receipt.receivedAt.subtract(age);
              receipt.expiresAt = receipt.expiresAt.subtract(age);
            }
            await CalendarInvitationReceiptRecord.db.update(session, receipts);
            session.updateAuthenticated(
              AuthenticationInfo('recipient', {}, authId: 'invitation-probe'),
            );
            try {
              await CalendarModule.service(session).listInvitations();
            } finally {
              session.updateAuthenticated(null);
            }
            result =
                await CalendarInvitationSourceRecord.db.findById(session, id) ==
                null;
          case 'bundle-change-target':
            final row = (await CalendarInvitationApplicationRecord.db
                .findFirstRow(
                  session,
                  where: (t) =>
                      t.scopeKey.equals(host.scope) &
                      t.kind.equals(
                        CalendarInvitationSourceKind.detachedBundleRequest,
                      ),
                ))!;
            row.targetOriginal = CalendarEventTiming.fromJson(
              input['original'] as Map<String, dynamic>,
            );
            await CalendarInvitationApplicationRecord.db.updateRow(
              session,
              row,
            );
            result = true;
          case 'occurrence-view':
            session.updateAuthenticated(
              AuthenticationInfo('recipient', {}, authId: 'invitation-probe'),
            );
            try {
              result =
                  (await (input['restore'] == true
                          ? CalendarModule.service(session)
                                .invitationRangeRestorationApplication
                          : input['range'] == true
                          ? CalendarModule.service(session)
                                .invitationRangeApplication
                          : CalendarModule.service(session)
                                .invitationOccurrenceApplication)(
                        UuidValue.fromString(input['entryId'] as String),
                      ))
                      .toJson();
            } finally {
              session.updateAuthenticated(null);
            }
          case 'occurrence-apply':
            session.updateAuthenticated(
              AuthenticationInfo('recipient', {}, authId: 'invitation-probe'),
            );
            try {
              final service = CalendarModule.service(session);
              final request = CalendarInvitationOccurrenceApplyRequest.fromJson(
                input['request'] as Map<String, dynamic>,
              );
              final receipt = input['restore'] == true
                  ? await service.applyInvitationRangeRestoration(request)
                  : input['range'] == true
                  ? input['cancel'] == true
                        ? await service.applyInvitationRangeCancellation(
                            request,
                          )
                        : await service.applyInvitationRangeUpdate(request)
                  : input['cancel'] == true
                  ? await service.applyInvitationOccurrenceCancellation(request)
                  : await service.applyInvitationOccurrenceUpdate(request);
              if (host.pause == 'occurrence-after') {
                stdout.writeln(
                  'INVITATION_PAUSED ${jsonEncode(receipt.toJson())}',
                );
                await Completer<void>().future;
              }
              result = receipt.toJson();
            } finally {
              session.updateAuthenticated(null);
            }
          case 'application':
            session.updateAuthenticated(
              AuthenticationInfo('recipient', {}, authId: 'invitation-probe'),
            );
            try {
              result =
                  (await CalendarModule.service(session).invitationApplication(
                    UuidValue.fromString(input['entryId'] as String),
                  )).toJson();
            } finally {
              session.updateAuthenticated(null);
            }
          case 'apply':
            session.updateAuthenticated(
              AuthenticationInfo('recipient', {}, authId: 'invitation-probe'),
            );
            try {
              final service = CalendarModule.service(session);
              final request = CalendarInvitationApplyRequest.fromJson(
                input['request'] as Map<String, dynamic>,
              );
              final receipt = input['cancel'] == true
                  ? await service.applyInvitationCancellation(request)
                  : await service.applyInvitationUpdate(request);
              if (host.pause == 'apply-after' ||
                  host.pause == 'cancel-apply-after') {
                stdout.writeln(
                  'INVITATION_PAUSED ${jsonEncode(receipt.toJson())}',
                );
                await Completer<void>().future;
              }
              result = receipt.toJson();
            } finally {
              session.updateAuthenticated(null);
            }
          case 'inspect':
            final entries = await CalendarInvitationRecord.db.find(
              session,
              where: (t) => t.scopeKey.equals(host.scope),
            );
            final sources = entries.isEmpty
                ? <CalendarInvitationSourceRecord>[]
                : await CalendarInvitationSourceRecord.db.find(
                    session,
                    where: (t) =>
                        t.entryId.inSet(entries.map((e) => e.id!).toSet()),
                  );
            final calendars = await CalendarIdentityRecord.db.find(
              session,
              where: (t) => t.scopeKey.equals(host.scope),
            );
            final eventRows = calendars.isEmpty
                ? <CalendarEventDataRecord>[]
                : await CalendarEventDataRecord.db.find(
                    session,
                    where: (t) =>
                        t.calendarId.inSet(calendars.map((c) => c.id!).toSet()),
                  );
            final application = await CalendarInvitationApplicationRecord.db
                .findFirstRow(
                  session,
                  where: (t) => t.scopeKey.equals(host.scope),
                );
            final selectionHeads =
                await CalendarInvitationResponseSelectionHeadRecord.db.find(
                  session,
                  where: (t) => t.scopeKey.equals(host.scope),
                );
            final selectionEvidence = selectionHeads.isEmpty
                ? <CalendarInvitationResponseSelectionEvidenceRecord>[]
                : await CalendarInvitationResponseSelectionEvidenceRecord.db
                      .find(
                        session,
                        where: (t) => t.headId.inSet(
                          selectionHeads.map((h) => h.id!).toSet(),
                        ),
                      );
            result = {
              'addNotices': await CalendarInvitationAddRecord.db.count(
                session,
                where: (t) => t.scopeKey.equals(host.scope),
              ),
              'addReceipts': await CalendarInvitationAddIngressRecord.db.count(
                session,
                where: (t) => t.scopeKey.equals(host.scope),
              ),
              'addedOriginals': await CalendarInvitationAddedOriginalRecord.db
                  .count(
                    session,
                    where: (t) => t.scopeKey.equals(host.scope),
                  ),
              'addDay': eventRows.firstOrNull?.content.recurrence?.inclusions
                  .where((r) => r.start.day == 7)
                  .length,
              'refreshDeliveries': [
                for (final row in await CalendarAttendeeRefreshRecord.db.find(
                  session,
                  where: (t) => t.scopeKey.equals(host.scope),
                ))
                  {
                    'id': row.id.toString(),
                    'state': row.state.name,
                    'attempts': row.attemptCount,
                    'digest': row.payloadDigest,
                  },
              ],
              'counterDeliveries': [
                for (final row in await CalendarAttendeeCounterRecord.db.find(
                  session,
                  where: (t) => t.scopeKey.equals(host.scope),
                ))
                  {
                    'id': row.id.toString(),
                    'state': row.state.name,
                    'attempts': row.attemptCount,
                    'digest': row.payloadDigest,
                    'declined': row.declinedAt != null,
                  },
              ],
              'selectionHeads': selectionHeads.length,
              'selectionEvidence': selectionEvidence.length,
              'selectionPins': selectionEvidence.isEmpty
                  ? 0
                  : await CalendarInvitationResponseSelectionSourcePinRecord.db
                        .count(
                          session,
                          where: (t) => t.evidenceId.inSet(
                            selectionEvidence.map((e) => e.id!).toSet(),
                          ),
                        ),
              'responses': [
                for (final r in await CalendarInvitationResponseRecord.db.find(
                  session,
                  where: (t) => t.scopeKey.equals(host.scope),
                ))
                  {
                    'id': r.id.toString(),
                    'state': r.state.name,
                    'attempts': r.attemptCount,
                    'digest': r.payloadDigest,
                    'targetKey': r.targetKey,
                    'original': r.responseOriginalStart?.start.day,
                    'sourceSequence': r.sourceSequence,
                  },
              ],
              'suffixResponses': [
                for (final row
                    in await CalendarInvitationSuffixResponseRecord.db.find(
                      session,
                      where: (t) => t.scopeKey.equals(host.scope),
                    ))
                  {
                    'id': row.id.toString(),
                    'state': row.state.name,
                    'attempts': row.attemptCount,
                    'targets': row.receipt.targets.length,
                  },
              ],
              'suffixStates': await CalendarInvitationResponseStateRecord.db
                  .count(
                    session,
                    where: (t) => t.scopeKey.equals(host.scope),
                  ),
              'occurrenceApplications':
                  await CalendarInvitationOccurrenceApplicationRecord.db.count(
                    session,
                    where: (t) => t.scopeKey.equals(host.scope),
                  ),
              'acceptedKind': application?.kind.name,
              'eventStatus': eventRows.firstOrNull?.content.status.name,
              'bundleVersions': eventRows.firstOrNull?.protocolState?.overrides
                  .map((v) => v.version.sequence)
                  .toList(),
              'singleCount':
                  eventRows.firstOrNull?.timingOverrides?.singles.length,
              'futureCount':
                  eventRows.firstOrNull?.timingOverrides?.future.length,
              'bundledLinks': await CalendarInvitationLinkRecord.db.count(
                session,
                where: (t) =>
                    t.scopeKey.equals(host.scope) &
                    t.bundledRequest.equals(true),
              ),
              'cutoff': eventRows.firstOrNull?.timingOverrides?.cancelledFrom
                  ?.toJson(),
              'checkpointVersion':
                  await CalendarInvitationOccurrenceApplicationRecord.db
                      .findFirstRow(
                        session,
                        where: (t) => t.scopeKey.equals(host.scope),
                      )
                      .then(
                        (v) => v == null
                            ? null
                            : (jsonDecode(v.stateJson) as Map)['version'],
                      ),
              'events': await session.db
                  .unsafeQuery(
                    'SELECT e.id FROM serverpod_calendar_event e JOIN serverpod_calendar_identity c ON c.id=e."calendarId" WHERE c."scopeKey"=@scope',
                    parameters: QueryParameters.named({'scope': host.scope}),
                  )
                  .then((r) => r.length),
              'links': await CalendarInvitationLinkRecord.db.count(
                session,
                where: (t) => t.scopeKey.equals(host.scope),
              ),
              'applications': await CalendarInvitationApplicationRecord.db
                  .count(session, where: (t) => t.scopeKey.equals(host.scope)),
              'occurrenceRevision':
                  (await CalendarInvitationOccurrenceApplicationRecord.db
                          .findFirstRow(
                            session,
                            where: (t) => t.scopeKey.equals(host.scope),
                          ))
                      ?.revision,
              'eventRevision': await session.db
                  .unsafeQuery(
                    'SELECT e.revision FROM serverpod_calendar_event e JOIN serverpod_calendar_identity c ON c.id=e."calendarId" WHERE c."scopeKey"=@scope',
                    parameters: QueryParameters.named({'scope': host.scope}),
                  )
                  .then((r) => r.firstOrNull?.first),
              'kind': entries.firstOrNull?.kind.name,
              'targets': [
                for (final e in entries)
                  {
                    'id': e.id.toString(),
                    'target': e.targetKey,
                    'original': e.originalStart?.toJson(),
                    'revision': e.revision,
                    'kind': e.kind.name,
                  },
              ],
              'entries': entries.length,
              'sources': sources.length,
              'receipts': await CalendarInvitationReceiptRecord.db.count(
                session,
                where: (t) => t.scopeKey.equals(host.scope),
              ),
              'revision': entries.firstOrNull?.revision,
              'dismissed': entries.firstOrNull?.dismissedAt != null,
            };
          case 'dismiss':
            // Explicit test-only native identity; trusted ingress stays unauthenticated.
            session.updateAuthenticated(
              AuthenticationInfo('recipient', {}, authId: 'invitation-probe'),
            );
            try {
              await CalendarModule.service(session).dismissInvitation(
                UuidValue.fromString(input['entryId'] as String),
                input['revision'] as int,
              );
            } finally {
              session.updateAuthenticated(null);
            }
            result = true;
          case 'cleanup':
            await CalendarInvitationAddIngressRecord.db.deleteWhere(
              session,
              where: (t) => t.scopeKey.equals(host.scope),
            );
            await CalendarInvitationAddedOriginalRecord.db.deleteWhere(
              session,
              where: (t) => t.scopeKey.equals(host.scope),
            );
            await CalendarInvitationAddRecord.db.deleteWhere(
              session,
              where: (t) => t.scopeKey.equals(host.scope),
            );
            final refreshRows = await CalendarAttendeeRefreshRecord.db.find(
              session,
              where: (t) => t.scopeKey.equals(host.scope),
            );
            if (refreshRows.isNotEmpty) {
              await CalendarAttendeeRefreshAttemptRecord.db.deleteWhere(
                session,
                where: (t) =>
                    t.deliveryId.inSet(refreshRows.map((r) => r.id!).toSet()),
              );
              await CalendarAttendeeRefreshRecord.db.delete(
                session,
                refreshRows,
              );
            }
            final counterRows = await CalendarAttendeeCounterRecord.db.find(
              session,
              where: (t) => t.scopeKey.equals(host.scope),
            );
            if (counterRows.isNotEmpty) {
              final ids = counterRows.map((r) => r.id!).toSet();
              await CalendarAttendeeCounterDeclineRecord.db.deleteWhere(
                session,
                where: (row) => row.proposalId.inSet(ids),
              );
              await CalendarAttendeeCounterAttemptRecord.db.deleteWhere(
                session,
                where: (row) => row.deliveryId.inSet(ids),
              );
              await CalendarAttendeeCounterRecord.db.delete(
                session,
                counterRows,
              );
            }
            final responseRows = await CalendarInvitationResponseRecord.db.find(
              session,
              where: (t) => t.scopeKey.equals(host.scope),
            );
            if (responseRows.isNotEmpty) {
              await CalendarInvitationResponseAttemptRecord.db.deleteWhere(
                session,
                where: (t) =>
                    t.responseId.inSet(responseRows.map((r) => r.id!).toSet()),
              );
              await CalendarInvitationResponseRecord.db.delete(
                session,
                responseRows,
              );
            }
            final grouped = await CalendarInvitationSuffixResponseRecord.db
                .find(
                  session,
                  where: (t) => t.scopeKey.equals(host.scope),
                );
            if (grouped.isNotEmpty) {
              await CalendarInvitationSuffixAttemptRecord.db.deleteWhere(
                session,
                where: (t) =>
                    t.responseId.inSet(grouped.map((r) => r.id!).toSet()),
              );
              await CalendarInvitationSuffixResponseRecord.db.delete(
                session,
                grouped,
              );
            }
            final heads = await CalendarInvitationResponseSelectionHeadRecord.db
                .find(session, where: (t) => t.scopeKey.equals(host.scope));
            if (heads.isNotEmpty) {
              final evidence =
                  await CalendarInvitationResponseSelectionEvidenceRecord.db
                      .find(
                        session,
                        where: (t) =>
                            t.headId.inSet(heads.map((h) => h.id!).toSet()),
                      );
              if (evidence.isNotEmpty) {
                await CalendarInvitationResponseSelectionSourcePinRecord.db
                    .deleteWhere(
                      session,
                      where: (t) => t.evidenceId.inSet(
                        evidence.map((e) => e.id!).toSet(),
                      ),
                    );
                await CalendarInvitationResponseSelectionEvidenceRecord.db
                    .delete(session, evidence);
              }
              await CalendarInvitationResponseSelectionHeadRecord.db.delete(
                session,
                heads,
              );
            }
            await CalendarInvitationResponseStateRecord.db.deleteWhere(
              session,
              where: (t) => t.scopeKey.equals(host.scope),
            );
            await CalendarInvitationOccurrenceApplicationRecord.db.deleteWhere(
              session,
              where: (t) => t.scopeKey.equals(host.scope),
            );
            await CalendarInvitationApplicationRecord.db.deleteWhere(
              session,
              where: (t) => t.scopeKey.equals(host.scope),
            );
            await CalendarInvitationLinkRecord.db.deleteWhere(
              session,
              where: (t) => t.scopeKey.equals(host.scope),
            );
            final calendars = await CalendarIdentityRecord.db.find(
              session,
              where: (t) => t.scopeKey.equals(host.scope),
            );
            for (final c in calendars) {
              await CalendarEventDataRecord.db.deleteWhere(
                session,
                where: (t) => t.calendarId.equals(c.id!),
              );
              await CalendarEventRecord.db.deleteWhere(
                session,
                where: (t) => t.calendarId.equals(c.id!),
              );
              await CalendarDataRecord.db.deleteWhere(
                session,
                where: (t) => t.calendarId.equals(c.id!),
              );
              await CalendarIdentityRecord.db.deleteRow(session, c);
            }
            final entries = await CalendarInvitationRecord.db.find(
              session,
              where: (t) => t.scopeKey.equals(host.scope),
            );
            await CalendarInvitationReceiptRecord.db.deleteWhere(
              session,
              where: (t) => t.scopeKey.equals(host.scope),
            );
            if (entries.isNotEmpty) {
              await CalendarInvitationSourceRecord.db.deleteWhere(
                session,
                where: (t) =>
                    t.entryId.inSet(entries.map((e) => e.id!).toSet()),
              );
              await CalendarInvitationRecord.db.delete(session, entries);
            }
            await CalendarScopeRecord.db.deleteWhere(
              session,
              where: (t) => t.scopeKey.equals(host.scope),
            );
            result = true;
          default:
            throw StateError('Unknown fixture command');
        }
      } on CalendarException catch (e) {
        result = {'error': e.code.name};
      }
      stdout.writeln('INVITATION_RESULT ${jsonEncode(result)}');
    }
  } finally {
    await session.close();
    await pod.shutdown();
  }
}

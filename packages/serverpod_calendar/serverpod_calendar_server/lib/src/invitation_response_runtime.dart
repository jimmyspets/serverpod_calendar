import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';

import 'calendar_authorization.dart';
import 'generated/protocol.dart';
import 'invitation_runtime.dart';
import 'scheduling_runtime.dart';

enum CalendarInvitationResponseOperation {
  read,
  send,
  dispatch,
  sendOccurrence,
  dispatchOccurrence,
  readBundleMaster,
  sendBundleMaster,
  dispatchBundleMaster,
  readBundleOccurrence,
  sendBundleOccurrence,
  dispatchBundleOccurrence,
  maintainRecurringResponseEvidence,
  readRecurringOccurrence,
  sendRecurringOccurrence,
  dispatchRecurringOccurrence,
  readOccurrenceSuffix,
  sendOccurrenceSuffix,
  dispatchOccurrenceSuffix,
}

final class CalendarInvitationResponseAuthority {
  const CalendarInvitationResponseAuthority({
    required this.attendeeAddress,
    required this.authorityRef,
    required this.organizer,
  });
  final String attendeeAddress, authorityRef;
  final CalendarSchedulingRoute organizer;
}

/// Immutable actual invitation/source and independent personal response state.
/// Background dispatch has no actor; the host must revalidate the real recipient.
final class CalendarInvitationResponsePolicyContext {
  const CalendarInvitationResponsePolicyContext({
    required this.operation,
    required this.recipient,
    required this.invitation,
    required this.currentState,
    this.actor,
    this.sourceId,
    this.sourceRevision,
    this.sourceDigest,
    this.sourceMessage,
    this.proposedState,
    this.request,
    this.receipt,
    this.outgoingMessage,
    this.payloadDigest,
    this.authority,
    this.isRetry = false,
    this.responseOriginalStart,
    this.responseComponentVersion,
    this.recurringSelection,
    this.proposedRecurringSelection,
    this.recurringOpenedInvitation,
    this.occurrenceBasis,
    this.occurrenceBasisUnavailable = false,
    this.suffixPreview,
    this.suffixRequest,
    this.suffixReceipt,
  });
  final CalendarInvitationResponseOperation operation;
  final CalendarInvitationRecipient recipient;
  final CalendarHostContext? actor;
  final CalendarInvitationView invitation;
  final CalendarInvitationResponseView currentState;
  final UuidValue? sourceId;
  final int? sourceRevision;
  final String? sourceDigest;
  final IcalendarSchedulingMessage? sourceMessage, outgoingMessage;
  final CalendarInvitationResponseView? proposedState;
  final CalendarInvitationResponseRequest? request;
  final CalendarInvitationResponseReceipt? receipt;
  final String? payloadDigest;
  final CalendarInvitationResponseAuthority? authority;
  final bool isRetry;
  final CalendarEventTiming? responseOriginalStart;
  final CalendarInvitationBundleComponentVersion? responseComponentVersion;
  final CalendarRecurringResponseEvidence? recurringSelection,
      proposedRecurringSelection;
  final CalendarInvitationView? recurringOpenedInvitation;
  final CalendarInvitationOccurrenceBasis? occurrenceBasis;
  final bool occurrenceBasisUnavailable;
  final CalendarInvitationSuffixResponsePreview? suffixPreview;
  final CalendarInvitationSuffixResponseRequest? suffixRequest;
  final CalendarInvitationSuffixResponseReceipt? suffixReceipt;

  CalendarInvitationResponsePolicyContext withOccurrence({
    required CalendarInvitationOccurrenceBasis? basis,
    required bool unavailable,
    required CalendarInvitationResponseView state,
    CalendarInvitationResponseOperation? operation,
    CalendarInvitationBundleComponentVersion? responseComponentVersion,
  }) => CalendarInvitationResponsePolicyContext(
    operation: operation ?? this.operation,
    recipient: recipient,
    invitation: invitation,
    currentState: state,
    actor: actor,
    sourceId: sourceId,
    sourceRevision: sourceRevision,
    sourceDigest: sourceDigest,
    sourceMessage: sourceMessage,
    proposedState: proposedState,
    request: request?.copyWith(),
    receipt: receipt?.copyWith(),
    outgoingMessage: outgoingMessage,
    payloadDigest: payloadDigest,
    authority: authority,
    isRetry: isRetry,
    responseOriginalStart: responseOriginalStart,
    responseComponentVersion: responseComponentVersion,
    recurringSelection: recurringSelection,
    proposedRecurringSelection: proposedRecurringSelection,
    recurringOpenedInvitation: recurringOpenedInvitation,
    occurrenceBasis: basis,
    occurrenceBasisUnavailable: unavailable,
    suffixPreview: suffixPreview?.copyWith(),
    suffixRequest: suffixRequest?.copyWith(),
    suffixReceipt: suffixReceipt?.copyWith(),
  );
}

abstract interface class CalendarInvitationResponseHost {
  CalendarAuthorizationGuarantee get guarantee;

  /// Resolve a verified attendee and approved organizer route, independently of
  /// source claims. Called only for a new explicit command, never to retarget work.
  Future<CalendarInvitationResponseAuthority> resolve(
    Session session,
    CalendarInvitationResponsePolicyContext context,
    Transaction transaction,
  );

  /// Includes current raw-source/read/send rights, identity and route on dispatch.
  /// The worker supplies no fabricated login or actor. Denial withdraws work;
  /// unavailable policy remains bounded retryable work.
  Future<CalendarAuthorizationVerdict> authorize(
    Session session,
    CalendarInvitationResponsePolicyContext context,
    Transaction transaction,
    CalendarAuthorizationPhase phase,
  );
}

final class CalendarInvitationResponseSubmission {
  const CalendarInvitationResponseSubmission({
    required this.deliveryKey,
    required this.scopeKey,
    required this.attendeeAddress,
    required this.organizer,
    required this.payload,
    this.isOccurrenceSuffix = false,
  });
  final UuidValue deliveryKey;
  final String scopeKey, attendeeAddress, payload;
  final CalendarSchedulingRoute organizer;
  final bool isOccurrenceSuffix;
}

abstract interface class CalendarInvitationResponseTransport {
  Future<CalendarSchedulingTransportResult> submit(
    Session session,
    CalendarInvitationResponseSubmission submission,
  );
}

final class CalendarInvitationResponseOptions {
  CalendarInvitationResponseOptions({
    CalendarRecurringResponseOptions? recurringOccurrences,
    this.maxStatesPerRecipient = 128,
    this.maxStatesPerScope = 4096,
    this.maxResponsesPerState = 32,
    this.maxResponsesPerRecipient = 512,
    this.maxResponsesPerScope = 4096,
    this.maxPendingPerRecipient = 16,
    this.maxPayloadBytes = 32768,
    this.maxRecipientPayloadBytes = 8388608,
    this.maxScopePayloadBytes = 67108864,
    this.maxAttempts = 8,
    this.batchSize = 100,
    this.lease = const Duration(seconds: 120),
    this.transportTimeout = const Duration(seconds: 30),
    this.retryBase = const Duration(seconds: 30),
    this.expiry = const Duration(days: 7),
    this.retention = const Duration(days: 30),
  }) : recurringOccurrences =
           recurringOccurrences ?? CalendarRecurringResponseOptions() {
    for (final (value, cap) in [
      (maxStatesPerRecipient, 128),
      (maxStatesPerScope, 4096),
      (maxResponsesPerState, 32),
      (maxResponsesPerRecipient, 512),
      (maxResponsesPerScope, 4096),
      (maxPendingPerRecipient, 16),
      (maxPayloadBytes, 32768),
      (maxRecipientPayloadBytes, 8388608),
      (maxScopePayloadBytes, 67108864),
      (maxAttempts, 32),
      (batchSize, 100),
    ]) {
      if (value < 1 || value > cap) {
        throw ArgumentError('Invalid response limit');
      }
    }
    if (transportTimeout < const Duration(seconds: 1) ||
        transportTimeout > const Duration(seconds: 30) ||
        lease <= transportTimeout ||
        lease > const Duration(hours: 1) ||
        retryBase < const Duration(seconds: 1) ||
        retryBase > const Duration(hours: 1) ||
        expiry < const Duration(seconds: 1) ||
        expiry > const Duration(days: 30) ||
        retention <= Duration.zero ||
        retention > const Duration(days: 365)) {
      throw ArgumentError('Invalid response worker configuration');
    }
  }
  final CalendarRecurringResponseOptions recurringOccurrences;
  final int maxStatesPerRecipient,
      maxStatesPerScope,
      maxResponsesPerState,
      maxResponsesPerRecipient,
      maxResponsesPerScope,
      maxPendingPerRecipient,
      maxPayloadBytes,
      maxRecipientPayloadBytes,
      maxScopePayloadBytes,
      maxAttempts,
      batchSize;
  final Duration lease, transportTimeout, retryBase, expiry, retention;
}

final class CalendarInvitationResponseRuntime {
  CalendarInvitationResponseRuntime({
    required this.host,
    required this.transport,
    CalendarInvitationResponseOptions? options,
  }) : options = options ?? CalendarInvitationResponseOptions();
  final CalendarInvitationResponseHost host;
  final CalendarInvitationResponseTransport transport;
  final CalendarInvitationResponseOptions options;
}

/// Explicitly opt in only for new, fully captured ordinary recurring histories.
final class CalendarRecurringResponseOptions {
  CalendarRecurringResponseOptions({
    this.enabled = false,
    this.maxHeadsPerRecipient = 128,
    this.maxHeadsPerScope = 4096,
    this.maxVersionsPerHead = 64,
    this.maxHistorySlots = 64,
    this.maxPinsPerRecipient = 16384,
    this.maxPinsPerScope = 262144,
    this.maxEvidenceBytesPerHead = 4194304,
    this.maxEvidenceBytesPerRecipient = 16777216,
    this.maxEvidenceBytesPerScope = 67108864,
  }) {
    for (final (value, cap) in [
      (maxHeadsPerRecipient, 128),
      (maxHeadsPerScope, 4096),
      (maxVersionsPerHead, 64),
      (maxHistorySlots, 64),
      (maxPinsPerRecipient, 16384),
      (maxPinsPerScope, 262144),
      (maxEvidenceBytesPerHead, 4194304),
      (maxEvidenceBytesPerRecipient, 16777216),
      (maxEvidenceBytesPerScope, 67108864),
    ]) {
      if (value < 1 || value > cap) {
        throw ArgumentError('Invalid selection limit');
      }
    }
  }
  final bool enabled;
  final int maxHeadsPerRecipient,
      maxHeadsPerScope,
      maxVersionsPerHead,
      maxHistorySlots,
      maxPinsPerRecipient,
      maxPinsPerScope,
      maxEvidenceBytesPerHead,
      maxEvidenceBytesPerRecipient,
      maxEvidenceBytesPerScope;
}

/// Immutable actual source closure for trusted policy; no database row is exposed.
final class CalendarRecurringResponseEvidence {
  CalendarRecurringResponseEvidence({
    required this.headId,
    required this.evidenceId,
    required this.revision,
    required this.digest,
    required this.snapshotJson,
    required Map<String, IcalendarSchedulingMessage> packets,
  }) : packets = Map.unmodifiable(packets);
  final UuidValue headId, evidenceId;
  final int revision;
  final String digest, snapshotJson;
  final Map<String, IcalendarSchedulingMessage> packets;
}

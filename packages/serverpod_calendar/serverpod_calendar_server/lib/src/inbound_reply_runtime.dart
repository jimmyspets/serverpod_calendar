import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_calendar_icalendar/serverpod_calendar_icalendar.dart';

import 'calendar_authorization.dart';
import 'generated/protocol.dart';

/// A server-only invocation, not a generated RPC or proof of sender identity.
/// The installed host must verify originReference for this actual binding and
/// exact attendee. Evidence and delivery keys are never copied into source data.
final class CalendarSchedulingReplyDelivery {
  CalendarSchedulingReplyDelivery({
    required this.scopeKey,
    required this.eventId,
    required this.namespace,
    required this.deliveryKey,
    required this.originReference,
    required Uint8List bytes,
  }) : bytes = _copy(bytes);
  static Uint8List _copy(Uint8List input) {
    if (input.length > 524288) {
      throw ArgumentError('Reply source exceeds limit');
    }
    return Uint8List.fromList(input).asUnmodifiableView();
  }

  final String scopeKey, namespace, deliveryKey, originReference;
  final UuidValue eventId;
  final Uint8List bytes;
}

/// Complete immutable context; sender claims are data until the host approves.
final class CalendarSchedulingReplyPolicyContext {
  const CalendarSchedulingReplyPolicyContext({
    required this.delivery,
    required this.calendar,
    required this.currentEvent,
    required this.publishedEvent,
    required this.publishedSequence,
    required this.publishedCancelled,
    required this.publishedMessage,
    required this.publishedMaster,
    required this.latestPublicationKind,
    required this.message,
    required this.normalizedSource,
    required this.sourceDigest,
    this.originalStart,
    this.publishedTarget,
    this.effectiveOccurrence,
    this.currentResponse,
    this.proposedOutcome,
    this.sourceId,
    this.receiptId,
    this.isRetry = false,
  });
  final CalendarSchedulingReplyDelivery delivery;
  final CalendarPolicySnapshot calendar;
  final CalendarEventPolicySnapshot currentEvent, publishedEvent;
  final int? publishedSequence;
  final bool? publishedCancelled;
  final IcalendarSchedulingMessage publishedMessage;
  final IcalendarSchedulingEvent publishedMaster;
  final CalendarSchedulingPublicationKind latestPublicationKind;
  final CalendarEventTiming? originalStart;
  final IcalendarSchedulingEvent? publishedTarget;
  final CalendarEventContent? effectiveOccurrence;
  final IcalendarSchedulingMessage message;
  final String normalizedSource, sourceDigest;

  /// Absent only before origin approval/history lookup; later checks carry an
  /// actual current or unknown descriptor, including retained receipt retries.
  final CalendarSchedulingAttendeeResponseView? currentResponse;
  final CalendarSchedulingReplyOutcome? proposedOutcome;
  final UuidValue? sourceId, receiptId;
  final bool isRetry;
}

abstract interface class CalendarSchedulingReplyHost {
  CalendarAuthorizationGuarantee get guarantee;

  /// Verify actual origin/role for the exact stored roster address. The source
  /// ATTENDEE, SMTP headers or an authenticated display address are insufficient.
  /// A final check occurs inside the transaction after proposed writes, so a
  /// denial or unavailable result rolls back source, receipt and response.
  Future<CalendarAuthorizationVerdict> authorizeReply(
    Session session,
    CalendarSchedulingReplyPolicyContext context,
    Transaction transaction,
    CalendarAuthorizationPhase phase,
  );
}

/// Batch ingress is opt-in. The first call must verify origin and the complete
/// packet using the claimed originals and actual organizer binding. Later
/// calls also carry each verified publication target. Current response
/// state and proposed writes are disclosed only after those targets are approved.
abstract interface class CalendarSchedulingReplyBatchHost
    implements CalendarSchedulingReplyHost {
  Future<CalendarAuthorizationVerdict> authorizeReplyBatch(
    Session session,
    CalendarSchedulingReplyBatchPolicyContext context,
    Transaction transaction,
    CalendarAuthorizationPhase phase,
  );
}

final class CalendarSchedulingReplyBatchTarget {
  const CalendarSchedulingReplyBatchTarget({
    required this.incoming,
    this.published,
    this.currentResponse,
    this.proposedResponse,
  });

  final IcalendarSchedulingEvent incoming;
  final IcalendarSchedulingEvent? published;
  final CalendarSchedulingAttendeeResponseView? currentResponse,
      proposedResponse;
}

final class CalendarSchedulingReplyBatchPolicyContext {
  CalendarSchedulingReplyBatchPolicyContext({
    required this.delivery,
    required this.calendar,
    required this.currentEvent,
    required this.organizerAddress,
    required this.attendeeAddress,
    required this.message,
    required this.sourceDigest,
    required Iterable<CalendarSchedulingReplyBatchTarget> targets,
    this.publishedMessage,
    this.publicationId,
    this.isRetry = false,
  }) : targets = List.unmodifiable(targets);

  final CalendarSchedulingReplyDelivery delivery;
  final CalendarPolicySnapshot calendar;
  final CalendarEventPolicySnapshot currentEvent;
  final String organizerAddress, attendeeAddress, sourceDigest;
  final IcalendarSchedulingMessage message;
  final List<CalendarSchedulingReplyBatchTarget> targets;
  final IcalendarSchedulingMessage? publishedMessage;
  final UuidValue? publicationId;
  final bool isRetry;
}

final class CalendarSchedulingReplyBatchTargetReceipt {
  const CalendarSchedulingReplyBatchTargetReceipt({
    required this.sourceId,
    required this.originalStart,
    required this.sequence,
    required this.revision,
    required this.outcome,
  });

  final UuidValue sourceId;
  final CalendarEventTiming originalStart;
  final int? sequence;
  final int revision;
  final CalendarSchedulingReplyOutcome outcome;
}

final class CalendarSchedulingReplyBatchReceipt {
  CalendarSchedulingReplyBatchReceipt({
    required this.receiptId,
    required this.sourceStamp,
    required this.unchanged,
    required Iterable<CalendarSchedulingReplyBatchTargetReceipt> targets,
  }) : targets = List.unmodifiable(targets);

  final UuidValue receiptId;
  final DateTime sourceStamp;
  final bool unchanged;
  final List<CalendarSchedulingReplyBatchTargetReceipt> targets;
}

final class CalendarSchedulingReplyOptions {
  CalendarSchedulingReplyOptions({
    this.maxSourceBytes = 524288,
    this.maxSourcesPerBinding = 256,
    this.maxReceiptsPerBinding = 1024,
    this.maxSourcesPerScope = 4096,
    this.maxReceiptsPerScope = 8192,
    this.cleanupBatch = 100,
    this.retention = const Duration(days: 30),
  }) {
    RangeError.checkValueInInterval(maxSourceBytes, 1024, 524288);
    // Public metadata lists remain bounded without a new cursor contract.
    RangeError.checkValueInInterval(maxSourcesPerBinding, 1, 256);
    RangeError.checkValueInInterval(maxReceiptsPerBinding, 1, 1024);
    RangeError.checkValueInInterval(
      maxSourcesPerScope,
      maxSourcesPerBinding,
      100000,
    );
    RangeError.checkValueInInterval(
      maxReceiptsPerScope,
      maxReceiptsPerBinding,
      100000,
    );
    RangeError.checkValueInInterval(cleanupBatch, 1, 1000);
    if (retention < const Duration(seconds: 1) ||
        retention > const Duration(days: 365)) {
      throw ArgumentError('Invalid reply retention');
    }
  }
  final int maxSourceBytes,
      maxSourcesPerBinding,
      maxReceiptsPerBinding,
      maxSourcesPerScope,
      maxReceiptsPerScope,
      cleanupBatch;
  final Duration retention;
}

final class CalendarSchedulingReplyRuntime {
  CalendarSchedulingReplyRuntime({
    required this.host,
    CalendarSchedulingReplyOptions? options,
  }) : options = options ?? CalendarSchedulingReplyOptions();
  final CalendarSchedulingReplyHost host;
  final CalendarSchedulingReplyOptions options;
}

/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_calendar_client/src/protocol/protocol.dart'
    as _ie4a1wrz;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:serverpod_serialization/serverpod_serialization.dart' as _iss;

import 'calendar_event_counter_disposition.dart' as _imuicpsh;
import 'calendar_event_timing.dart' as _ieswiaty;
import 'calendar_scheduling_delivery_state.dart' as _it5jr5tm;

@_isc.immutable
abstract class CalendarEventCounterView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const CalendarEventCounterView._({
    required this.proposalId,
    required this.eventId,
    required this.publicationId,
    required this.publicationGeneration,
    required this.eventRevision,
    required this.publishedSequence,
    this.sourceSequence,
    required this.sourceStamp,
    required this.sourceDigest,
    required this.attendee,
    this.originalStart,
    required this.timing,
    required this.comments,
    required this.disposition,
    this.declineState,
    required this.canAccept,
    required this.canDecline,
    required this.receivedAt,
  });

  const factory CalendarEventCounterView({
    required _isc.UuidValue proposalId,
    required _isc.UuidValue eventId,
    required _isc.UuidValue publicationId,
    required int publicationGeneration,
    required int eventRevision,
    required int publishedSequence,
    int? sourceSequence,
    required DateTime sourceStamp,
    required String sourceDigest,
    required String attendee,
    _ieswiaty.CalendarEventTiming? originalStart,
    required _ieswiaty.CalendarEventTiming timing,
    required List<String> comments,
    required _imuicpsh.CalendarEventCounterDisposition disposition,
    _it5jr5tm.CalendarSchedulingDeliveryState? declineState,
    required bool canAccept,
    required bool canDecline,
    required DateTime receivedAt,
  }) = _CalendarEventCounterViewImpl;

  factory CalendarEventCounterView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarEventCounterView(
      proposalId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['proposalId'],
      ),
      eventId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      publicationId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['publicationId'],
      ),
      publicationGeneration: jsonSerialization['publicationGeneration'] as int,
      eventRevision: jsonSerialization['eventRevision'] as int,
      publishedSequence: jsonSerialization['publishedSequence'] as int,
      sourceSequence: jsonSerialization['sourceSequence'] as int?,
      sourceStamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['sourceStamp'],
      ),
      sourceDigest: jsonSerialization['sourceDigest'] as String,
      attendee: jsonSerialization['attendee'] as String,
      originalStart: jsonSerialization['originalStart'] == null
          ? null
          : _ie4a1wrz.Protocol().deserialize<_ieswiaty.CalendarEventTiming>(
              jsonSerialization['originalStart'],
            ),
      timing: _ie4a1wrz.Protocol().deserialize<_ieswiaty.CalendarEventTiming>(
        jsonSerialization['timing'],
      ),
      comments: _ie4a1wrz.Protocol().deserialize<List<String>>(
        jsonSerialization['comments'],
      ),
      disposition: _imuicpsh.CalendarEventCounterDisposition.fromJson(
        (jsonSerialization['disposition'] as String),
      ),
      declineState: jsonSerialization['declineState'] == null
          ? null
          : _it5jr5tm.CalendarSchedulingDeliveryState.fromJson(
              (jsonSerialization['declineState'] as String),
            ),
      canAccept: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['canAccept'],
      ),
      canDecline: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['canDecline'],
      ),
      receivedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['receivedAt'],
      ),
    );
  }

  final _isc.UuidValue proposalId;

  final _isc.UuidValue eventId;

  final _isc.UuidValue publicationId;

  final int publicationGeneration;

  final int eventRevision;

  final int publishedSequence;

  final int? sourceSequence;

  final DateTime sourceStamp;

  final String sourceDigest;

  final String attendee;

  final _ieswiaty.CalendarEventTiming? originalStart;

  final _ieswiaty.CalendarEventTiming timing;

  final List<String> comments;

  final _imuicpsh.CalendarEventCounterDisposition disposition;

  final _it5jr5tm.CalendarSchedulingDeliveryState? declineState;

  final bool canAccept;

  final bool canDecline;

  final DateTime receivedAt;

  /// Returns a shallow copy of this [CalendarEventCounterView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarEventCounterView copyWith({
    _isc.UuidValue? proposalId,
    _isc.UuidValue? eventId,
    _isc.UuidValue? publicationId,
    int? publicationGeneration,
    int? eventRevision,
    int? publishedSequence,
    int? sourceSequence,
    DateTime? sourceStamp,
    String? sourceDigest,
    String? attendee,
    _ieswiaty.CalendarEventTiming? originalStart =
        const _UndefinedCalendarEventCounterView$originalStart(),
    _ieswiaty.CalendarEventTiming? timing,
    List<String>? comments,
    _imuicpsh.CalendarEventCounterDisposition? disposition,
    _it5jr5tm.CalendarSchedulingDeliveryState? declineState,
    bool? canAccept,
    bool? canDecline,
    DateTime? receivedAt,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarEventCounterView &&
            (identical(
                  other.proposalId,
                  proposalId,
                ) ||
                other.proposalId == proposalId) &&
            (identical(
                  other.eventId,
                  eventId,
                ) ||
                other.eventId == eventId) &&
            (identical(
                  other.publicationId,
                  publicationId,
                ) ||
                other.publicationId == publicationId) &&
            (identical(
                  other.publicationGeneration,
                  publicationGeneration,
                ) ||
                other.publicationGeneration == publicationGeneration) &&
            (identical(
                  other.eventRevision,
                  eventRevision,
                ) ||
                other.eventRevision == eventRevision) &&
            (identical(
                  other.publishedSequence,
                  publishedSequence,
                ) ||
                other.publishedSequence == publishedSequence) &&
            (identical(
                  other.sourceSequence,
                  sourceSequence,
                ) ||
                other.sourceSequence == sourceSequence) &&
            (identical(
                  other.sourceStamp,
                  sourceStamp,
                ) ||
                other.sourceStamp == sourceStamp) &&
            (identical(
                  other.sourceDigest,
                  sourceDigest,
                ) ||
                other.sourceDigest == sourceDigest) &&
            (identical(
                  other.attendee,
                  attendee,
                ) ||
                other.attendee == attendee) &&
            (identical(
                  other.originalStart,
                  originalStart,
                ) ||
                other.originalStart == originalStart) &&
            (identical(
                  other.timing,
                  timing,
                ) ||
                other.timing == timing) &&
            const _iss.DeepCollectionEquality().equals(
              other.comments,
              comments,
            ) &&
            (identical(
                  other.disposition,
                  disposition,
                ) ||
                other.disposition == disposition) &&
            (identical(
                  other.declineState,
                  declineState,
                ) ||
                other.declineState == declineState) &&
            (identical(
                  other.canAccept,
                  canAccept,
                ) ||
                other.canAccept == canAccept) &&
            (identical(
                  other.canDecline,
                  canDecline,
                ) ||
                other.canDecline == canDecline) &&
            (identical(
                  other.receivedAt,
                  receivedAt,
                ) ||
                other.receivedAt == receivedAt);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      proposalId,
      eventId,
      publicationId,
      publicationGeneration,
      eventRevision,
      publishedSequence,
      sourceSequence,
      sourceStamp,
      sourceDigest,
      attendee,
      originalStart,
      timing,
      const _iss.DeepCollectionEquality().hash(comments),
      disposition,
      declineState,
      canAccept,
      canDecline,
      receivedAt,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarEventCounterView',
      'proposalId': proposalId.toJson(),
      'eventId': eventId.toJson(),
      'publicationId': publicationId.toJson(),
      'publicationGeneration': publicationGeneration,
      'eventRevision': eventRevision,
      'publishedSequence': publishedSequence,
      if (sourceSequence != null) 'sourceSequence': sourceSequence,
      'sourceStamp': sourceStamp.toJson(),
      'sourceDigest': sourceDigest,
      'attendee': attendee,
      if (originalStart != null) 'originalStart': originalStart?.toJson(),
      'timing': timing.toJson(),
      'comments': comments.toJson(),
      'disposition': disposition.toJson(),
      if (declineState != null) 'declineState': declineState?.toJson(),
      'canAccept': canAccept,
      'canDecline': canDecline,
      'receivedAt': receivedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarEventCounterView',
      'proposalId': proposalId.toJson(),
      'eventId': eventId.toJson(),
      'publicationId': publicationId.toJson(),
      'publicationGeneration': publicationGeneration,
      'eventRevision': eventRevision,
      'publishedSequence': publishedSequence,
      if (sourceSequence != null) 'sourceSequence': sourceSequence,
      'sourceStamp': sourceStamp.toJson(),
      'sourceDigest': sourceDigest,
      'attendee': attendee,
      if (originalStart != null)
        'originalStart': originalStart?.toJsonForProtocol(),
      'timing': timing.toJsonForProtocol(),
      'comments': comments.toJson(),
      'disposition': disposition.toJson(),
      if (declineState != null) 'declineState': declineState?.toJson(),
      'canAccept': canAccept,
      'canDecline': canDecline,
      'receivedAt': receivedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedCalendarEventCounterView$originalStart
    extends _isc.UndefinedSentinel
    implements _ieswiaty.CalendarEventTiming {
  const _UndefinedCalendarEventCounterView$originalStart();
}

class _CalendarEventCounterViewImpl extends CalendarEventCounterView {
  const _CalendarEventCounterViewImpl({
    required _isc.UuidValue proposalId,
    required _isc.UuidValue eventId,
    required _isc.UuidValue publicationId,
    required int publicationGeneration,
    required int eventRevision,
    required int publishedSequence,
    int? sourceSequence,
    required DateTime sourceStamp,
    required String sourceDigest,
    required String attendee,
    _ieswiaty.CalendarEventTiming? originalStart,
    required _ieswiaty.CalendarEventTiming timing,
    required List<String> comments,
    required _imuicpsh.CalendarEventCounterDisposition disposition,
    _it5jr5tm.CalendarSchedulingDeliveryState? declineState,
    required bool canAccept,
    required bool canDecline,
    required DateTime receivedAt,
  }) : super._(
         proposalId: proposalId,
         eventId: eventId,
         publicationId: publicationId,
         publicationGeneration: publicationGeneration,
         eventRevision: eventRevision,
         publishedSequence: publishedSequence,
         sourceSequence: sourceSequence,
         sourceStamp: sourceStamp,
         sourceDigest: sourceDigest,
         attendee: attendee,
         originalStart: originalStart,
         timing: timing,
         comments: comments,
         disposition: disposition,
         declineState: declineState,
         canAccept: canAccept,
         canDecline: canDecline,
         receivedAt: receivedAt,
       );

  /// Returns a shallow copy of this [CalendarEventCounterView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarEventCounterView copyWith({
    _isc.UuidValue? proposalId,
    _isc.UuidValue? eventId,
    _isc.UuidValue? publicationId,
    int? publicationGeneration,
    int? eventRevision,
    int? publishedSequence,
    Object? sourceSequence = _Undefined,
    DateTime? sourceStamp,
    String? sourceDigest,
    String? attendee,
    _ieswiaty.CalendarEventTiming? originalStart =
        const _UndefinedCalendarEventCounterView$originalStart(),
    _ieswiaty.CalendarEventTiming? timing,
    List<String>? comments,
    _imuicpsh.CalendarEventCounterDisposition? disposition,
    Object? declineState = _Undefined,
    bool? canAccept,
    bool? canDecline,
    DateTime? receivedAt,
  }) {
    return CalendarEventCounterView(
      proposalId: proposalId ?? this.proposalId,
      eventId: eventId ?? this.eventId,
      publicationId: publicationId ?? this.publicationId,
      publicationGeneration:
          publicationGeneration ?? this.publicationGeneration,
      eventRevision: eventRevision ?? this.eventRevision,
      publishedSequence: publishedSequence ?? this.publishedSequence,
      sourceSequence: sourceSequence is int?
          ? sourceSequence
          : this.sourceSequence,
      sourceStamp: sourceStamp ?? this.sourceStamp,
      sourceDigest: sourceDigest ?? this.sourceDigest,
      attendee: attendee ?? this.attendee,
      originalStart: originalStart is _isc.UndefinedSentinel
          ? this.originalStart?.copyWith()
          : originalStart,
      timing: timing ?? this.timing.copyWith(),
      comments: comments ?? this.comments.map((e0) => e0).toList(),
      disposition: disposition ?? this.disposition,
      declineState: declineState is _it5jr5tm.CalendarSchedulingDeliveryState?
          ? declineState
          : this.declineState,
      canAccept: canAccept ?? this.canAccept,
      canDecline: canDecline ?? this.canDecline,
      receivedAt: receivedAt ?? this.receivedAt,
    );
  }
}

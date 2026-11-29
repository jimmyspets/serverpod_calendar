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

import 'calendar_event_timing.dart' as _ieswiaty;
import 'calendar_invitation_response_delivery_state.dart' as _iw51ozry;

abstract class CalendarAttendeeCounterView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CalendarAttendeeCounterView._({
    required this.proposalId,
    required this.timing,
    required this.sourceRevision,
    this.sourceSequence,
    required this.createdAt,
    required this.expiresAt,
    required this.state,
    this.declinedAt,
  });

  factory CalendarAttendeeCounterView({
    required _isc.UuidValue proposalId,
    required _ieswiaty.CalendarEventTiming timing,
    required int sourceRevision,
    int? sourceSequence,
    required DateTime createdAt,
    required DateTime expiresAt,
    required _iw51ozry.CalendarInvitationResponseDeliveryState state,
    DateTime? declinedAt,
  }) = _CalendarAttendeeCounterViewImpl;

  factory CalendarAttendeeCounterView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarAttendeeCounterView(
      proposalId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['proposalId'],
      ),
      timing: _ie4a1wrz.Protocol().deserialize<_ieswiaty.CalendarEventTiming>(
        jsonSerialization['timing'],
      ),
      sourceRevision: jsonSerialization['sourceRevision'] as int,
      sourceSequence: jsonSerialization['sourceSequence'] as int?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      state: _iw51ozry.CalendarInvitationResponseDeliveryState.fromJson(
        (jsonSerialization['state'] as String),
      ),
      declinedAt: jsonSerialization['declinedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['declinedAt'],
            ),
    );
  }

  _isc.UuidValue proposalId;

  _ieswiaty.CalendarEventTiming timing;

  int sourceRevision;

  int? sourceSequence;

  DateTime createdAt;

  DateTime expiresAt;

  _iw51ozry.CalendarInvitationResponseDeliveryState state;

  DateTime? declinedAt;

  /// Returns a shallow copy of this [CalendarAttendeeCounterView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarAttendeeCounterView copyWith({
    _isc.UuidValue? proposalId,
    _ieswiaty.CalendarEventTiming? timing,
    int? sourceRevision,
    int? sourceSequence,
    DateTime? createdAt,
    DateTime? expiresAt,
    _iw51ozry.CalendarInvitationResponseDeliveryState? state,
    DateTime? declinedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarAttendeeCounterView',
      'proposalId': proposalId.toJson(),
      'timing': timing.toJson(),
      'sourceRevision': sourceRevision,
      if (sourceSequence != null) 'sourceSequence': sourceSequence,
      'createdAt': createdAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      'state': state.toJson(),
      if (declinedAt != null) 'declinedAt': declinedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarAttendeeCounterView',
      'proposalId': proposalId.toJson(),
      'timing': timing.toJsonForProtocol(),
      'sourceRevision': sourceRevision,
      if (sourceSequence != null) 'sourceSequence': sourceSequence,
      'createdAt': createdAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      'state': state.toJson(),
      if (declinedAt != null) 'declinedAt': declinedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CalendarAttendeeCounterViewImpl extends CalendarAttendeeCounterView {
  _CalendarAttendeeCounterViewImpl({
    required _isc.UuidValue proposalId,
    required _ieswiaty.CalendarEventTiming timing,
    required int sourceRevision,
    int? sourceSequence,
    required DateTime createdAt,
    required DateTime expiresAt,
    required _iw51ozry.CalendarInvitationResponseDeliveryState state,
    DateTime? declinedAt,
  }) : super._(
         proposalId: proposalId,
         timing: timing,
         sourceRevision: sourceRevision,
         sourceSequence: sourceSequence,
         createdAt: createdAt,
         expiresAt: expiresAt,
         state: state,
         declinedAt: declinedAt,
       );

  /// Returns a shallow copy of this [CalendarAttendeeCounterView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarAttendeeCounterView copyWith({
    _isc.UuidValue? proposalId,
    _ieswiaty.CalendarEventTiming? timing,
    int? sourceRevision,
    Object? sourceSequence = _Undefined,
    DateTime? createdAt,
    DateTime? expiresAt,
    _iw51ozry.CalendarInvitationResponseDeliveryState? state,
    DateTime? declinedAt = const _isc.$UndefinedDateTime(),
  }) {
    return CalendarAttendeeCounterView(
      proposalId: proposalId ?? this.proposalId,
      timing: timing ?? this.timing.copyWith(),
      sourceRevision: sourceRevision ?? this.sourceRevision,
      sourceSequence: sourceSequence is int?
          ? sourceSequence
          : this.sourceSequence,
      createdAt: createdAt ?? this.createdAt,
      expiresAt: expiresAt ?? this.expiresAt,
      state: state ?? this.state,
      declinedAt: declinedAt is _isc.UndefinedSentinel
          ? this.declinedAt
          : declinedAt,
    );
  }
}

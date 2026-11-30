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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

import 'calendar_event_counter_disposition.dart' as _imuicpsh;

@_isc.immutable
abstract class CalendarEventCounterReceipt
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const CalendarEventCounterReceipt._({
    required this.id,
    required this.proposalId,
    required this.decision,
    required this.eventRevision,
    this.publicationId,
    this.declineDeliveryId,
    required this.unchanged,
  });

  const factory CalendarEventCounterReceipt({
    required _isc.UuidValue id,
    required _isc.UuidValue proposalId,
    required _imuicpsh.CalendarEventCounterDisposition decision,
    required int eventRevision,
    _isc.UuidValue? publicationId,
    _isc.UuidValue? declineDeliveryId,
    required bool unchanged,
  }) = _CalendarEventCounterReceiptImpl;

  factory CalendarEventCounterReceipt.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarEventCounterReceipt(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      proposalId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['proposalId'],
      ),
      decision: _imuicpsh.CalendarEventCounterDisposition.fromJson(
        (jsonSerialization['decision'] as String),
      ),
      eventRevision: jsonSerialization['eventRevision'] as int,
      publicationId: jsonSerialization['publicationId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['publicationId'],
            ),
      declineDeliveryId: jsonSerialization['declineDeliveryId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['declineDeliveryId'],
            ),
      unchanged: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['unchanged'],
      ),
    );
  }

  final _isc.UuidValue id;

  final _isc.UuidValue proposalId;

  final _imuicpsh.CalendarEventCounterDisposition decision;

  final int eventRevision;

  final _isc.UuidValue? publicationId;

  final _isc.UuidValue? declineDeliveryId;

  final bool unchanged;

  /// Returns a shallow copy of this [CalendarEventCounterReceipt]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarEventCounterReceipt copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? proposalId,
    _imuicpsh.CalendarEventCounterDisposition? decision,
    int? eventRevision,
    _isc.UuidValue? publicationId = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? declineDeliveryId = const _isc.$UndefinedUuidValue(),
    bool? unchanged,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarEventCounterReceipt &&
            (identical(
                  other.id,
                  id,
                ) ||
                other.id == id) &&
            (identical(
                  other.proposalId,
                  proposalId,
                ) ||
                other.proposalId == proposalId) &&
            (identical(
                  other.decision,
                  decision,
                ) ||
                other.decision == decision) &&
            (identical(
                  other.eventRevision,
                  eventRevision,
                ) ||
                other.eventRevision == eventRevision) &&
            (identical(
                  other.publicationId,
                  publicationId,
                ) ||
                other.publicationId == publicationId) &&
            (identical(
                  other.declineDeliveryId,
                  declineDeliveryId,
                ) ||
                other.declineDeliveryId == declineDeliveryId) &&
            (identical(
                  other.unchanged,
                  unchanged,
                ) ||
                other.unchanged == unchanged);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      id,
      proposalId,
      decision,
      eventRevision,
      publicationId,
      declineDeliveryId,
      unchanged,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarEventCounterReceipt',
      'id': id.toJson(),
      'proposalId': proposalId.toJson(),
      'decision': decision.toJson(),
      'eventRevision': eventRevision,
      if (publicationId != null) 'publicationId': publicationId?.toJson(),
      if (declineDeliveryId != null)
        'declineDeliveryId': declineDeliveryId?.toJson(),
      'unchanged': unchanged,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarEventCounterReceipt',
      'id': id.toJson(),
      'proposalId': proposalId.toJson(),
      'decision': decision.toJson(),
      'eventRevision': eventRevision,
      if (publicationId != null) 'publicationId': publicationId?.toJson(),
      if (declineDeliveryId != null)
        'declineDeliveryId': declineDeliveryId?.toJson(),
      'unchanged': unchanged,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CalendarEventCounterReceiptImpl extends CalendarEventCounterReceipt {
  const _CalendarEventCounterReceiptImpl({
    required _isc.UuidValue id,
    required _isc.UuidValue proposalId,
    required _imuicpsh.CalendarEventCounterDisposition decision,
    required int eventRevision,
    _isc.UuidValue? publicationId,
    _isc.UuidValue? declineDeliveryId,
    required bool unchanged,
  }) : super._(
         id: id,
         proposalId: proposalId,
         decision: decision,
         eventRevision: eventRevision,
         publicationId: publicationId,
         declineDeliveryId: declineDeliveryId,
         unchanged: unchanged,
       );

  /// Returns a shallow copy of this [CalendarEventCounterReceipt]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarEventCounterReceipt copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? proposalId,
    _imuicpsh.CalendarEventCounterDisposition? decision,
    int? eventRevision,
    _isc.UuidValue? publicationId = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? declineDeliveryId = const _isc.$UndefinedUuidValue(),
    bool? unchanged,
  }) {
    return CalendarEventCounterReceipt(
      id: id ?? this.id,
      proposalId: proposalId ?? this.proposalId,
      decision: decision ?? this.decision,
      eventRevision: eventRevision ?? this.eventRevision,
      publicationId: publicationId is _isc.UndefinedSentinel
          ? this.publicationId
          : publicationId,
      declineDeliveryId: declineDeliveryId is _isc.UndefinedSentinel
          ? this.declineDeliveryId
          : declineDeliveryId,
      unchanged: unchanged ?? this.unchanged,
    );
  }
}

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

@_isc.immutable
abstract class CalendarOrganizerAddReceipt
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const CalendarOrganizerAddReceipt._({
    required this.additionId,
    required this.eventRevision,
    required this.sequence,
    required this.unchanged,
  });

  const factory CalendarOrganizerAddReceipt({
    required _isc.UuidValue additionId,
    required int eventRevision,
    required int sequence,
    required bool unchanged,
  }) = _CalendarOrganizerAddReceiptImpl;

  factory CalendarOrganizerAddReceipt.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarOrganizerAddReceipt(
      additionId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['additionId'],
      ),
      eventRevision: jsonSerialization['eventRevision'] as int,
      sequence: jsonSerialization['sequence'] as int,
      unchanged: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['unchanged'],
      ),
    );
  }

  final _isc.UuidValue additionId;

  final int eventRevision;

  final int sequence;

  final bool unchanged;

  /// Returns a shallow copy of this [CalendarOrganizerAddReceipt]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarOrganizerAddReceipt copyWith({
    _isc.UuidValue? additionId,
    int? eventRevision,
    int? sequence,
    bool? unchanged,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarOrganizerAddReceipt &&
            (identical(
                  other.additionId,
                  additionId,
                ) ||
                other.additionId == additionId) &&
            (identical(
                  other.eventRevision,
                  eventRevision,
                ) ||
                other.eventRevision == eventRevision) &&
            (identical(
                  other.sequence,
                  sequence,
                ) ||
                other.sequence == sequence) &&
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
      additionId,
      eventRevision,
      sequence,
      unchanged,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarOrganizerAddReceipt',
      'additionId': additionId.toJson(),
      'eventRevision': eventRevision,
      'sequence': sequence,
      'unchanged': unchanged,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarOrganizerAddReceipt',
      'additionId': additionId.toJson(),
      'eventRevision': eventRevision,
      'sequence': sequence,
      'unchanged': unchanged,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CalendarOrganizerAddReceiptImpl extends CalendarOrganizerAddReceipt {
  const _CalendarOrganizerAddReceiptImpl({
    required _isc.UuidValue additionId,
    required int eventRevision,
    required int sequence,
    required bool unchanged,
  }) : super._(
         additionId: additionId,
         eventRevision: eventRevision,
         sequence: sequence,
         unchanged: unchanged,
       );

  /// Returns a shallow copy of this [CalendarOrganizerAddReceipt]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarOrganizerAddReceipt copyWith({
    _isc.UuidValue? additionId,
    int? eventRevision,
    int? sequence,
    bool? unchanged,
  }) {
    return CalendarOrganizerAddReceipt(
      additionId: additionId ?? this.additionId,
      eventRevision: eventRevision ?? this.eventRevision,
      sequence: sequence ?? this.sequence,
      unchanged: unchanged ?? this.unchanged,
    );
  }
}

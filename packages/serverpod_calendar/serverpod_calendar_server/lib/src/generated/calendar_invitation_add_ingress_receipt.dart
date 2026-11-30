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
import 'package:serverpod/serverpod.dart' as _is;

@_is.immutable
abstract class CalendarInvitationAddIngressReceipt
    implements _is.SerializableModel, _is.ProtocolSerialization {
  const CalendarInvitationAddIngressReceipt._({
    required this.id,
    required this.noticeId,
    required this.receivedAt,
  });

  const factory CalendarInvitationAddIngressReceipt({
    required _is.UuidValue id,
    required _is.UuidValue noticeId,
    required DateTime receivedAt,
  }) = _CalendarInvitationAddIngressReceiptImpl;

  factory CalendarInvitationAddIngressReceipt.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarInvitationAddIngressReceipt(
      id: _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      noticeId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['noticeId'],
      ),
      receivedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['receivedAt'],
      ),
    );
  }

  final _is.UuidValue id;

  final _is.UuidValue noticeId;

  final DateTime receivedAt;

  /// Returns a shallow copy of this [CalendarInvitationAddIngressReceipt]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarInvitationAddIngressReceipt copyWith({
    _is.UuidValue? id,
    _is.UuidValue? noticeId,
    DateTime? receivedAt,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarInvitationAddIngressReceipt &&
            (identical(
                  other.id,
                  id,
                ) ||
                other.id == id) &&
            (identical(
                  other.noticeId,
                  noticeId,
                ) ||
                other.noticeId == noticeId) &&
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
      id,
      noticeId,
      receivedAt,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarInvitationAddIngressReceipt',
      'id': id.toJson(),
      'noticeId': noticeId.toJson(),
      'receivedAt': receivedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarInvitationAddIngressReceipt',
      'id': id.toJson(),
      'noticeId': noticeId.toJson(),
      'receivedAt': receivedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CalendarInvitationAddIngressReceiptImpl
    extends CalendarInvitationAddIngressReceipt {
  const _CalendarInvitationAddIngressReceiptImpl({
    required _is.UuidValue id,
    required _is.UuidValue noticeId,
    required DateTime receivedAt,
  }) : super._(
         id: id,
         noticeId: noticeId,
         receivedAt: receivedAt,
       );

  /// Returns a shallow copy of this [CalendarInvitationAddIngressReceipt]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarInvitationAddIngressReceipt copyWith({
    _is.UuidValue? id,
    _is.UuidValue? noticeId,
    DateTime? receivedAt,
  }) {
    return CalendarInvitationAddIngressReceipt(
      id: id ?? this.id,
      noticeId: noticeId ?? this.noticeId,
      receivedAt: receivedAt ?? this.receivedAt,
    );
  }
}

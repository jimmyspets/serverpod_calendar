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
abstract class CalendarInvitationAddApplyReceipt
    implements _is.SerializableModel, _is.ProtocolSerialization {
  const CalendarInvitationAddApplyReceipt._({
    required this.id,
    required this.noticeId,
    required this.eventId,
    required this.eventRevision,
    required this.appliedAt,
    required this.unchanged,
  });

  const factory CalendarInvitationAddApplyReceipt({
    required _is.UuidValue id,
    required _is.UuidValue noticeId,
    required _is.UuidValue eventId,
    required int eventRevision,
    required DateTime appliedAt,
    required bool unchanged,
  }) = _CalendarInvitationAddApplyReceiptImpl;

  factory CalendarInvitationAddApplyReceipt.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarInvitationAddApplyReceipt(
      id: _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      noticeId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['noticeId'],
      ),
      eventId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      eventRevision: jsonSerialization['eventRevision'] as int,
      appliedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['appliedAt'],
      ),
      unchanged: _is.BoolJsonExtension.fromJson(jsonSerialization['unchanged']),
    );
  }

  final _is.UuidValue id;

  final _is.UuidValue noticeId;

  final _is.UuidValue eventId;

  final int eventRevision;

  final DateTime appliedAt;

  final bool unchanged;

  /// Returns a shallow copy of this [CalendarInvitationAddApplyReceipt]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarInvitationAddApplyReceipt copyWith({
    _is.UuidValue? id,
    _is.UuidValue? noticeId,
    _is.UuidValue? eventId,
    int? eventRevision,
    DateTime? appliedAt,
    bool? unchanged,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarInvitationAddApplyReceipt &&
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
                  other.eventId,
                  eventId,
                ) ||
                other.eventId == eventId) &&
            (identical(
                  other.eventRevision,
                  eventRevision,
                ) ||
                other.eventRevision == eventRevision) &&
            (identical(
                  other.appliedAt,
                  appliedAt,
                ) ||
                other.appliedAt == appliedAt) &&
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
      noticeId,
      eventId,
      eventRevision,
      appliedAt,
      unchanged,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarInvitationAddApplyReceipt',
      'id': id.toJson(),
      'noticeId': noticeId.toJson(),
      'eventId': eventId.toJson(),
      'eventRevision': eventRevision,
      'appliedAt': appliedAt.toJson(),
      'unchanged': unchanged,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarInvitationAddApplyReceipt',
      'id': id.toJson(),
      'noticeId': noticeId.toJson(),
      'eventId': eventId.toJson(),
      'eventRevision': eventRevision,
      'appliedAt': appliedAt.toJson(),
      'unchanged': unchanged,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CalendarInvitationAddApplyReceiptImpl
    extends CalendarInvitationAddApplyReceipt {
  const _CalendarInvitationAddApplyReceiptImpl({
    required _is.UuidValue id,
    required _is.UuidValue noticeId,
    required _is.UuidValue eventId,
    required int eventRevision,
    required DateTime appliedAt,
    required bool unchanged,
  }) : super._(
         id: id,
         noticeId: noticeId,
         eventId: eventId,
         eventRevision: eventRevision,
         appliedAt: appliedAt,
         unchanged: unchanged,
       );

  /// Returns a shallow copy of this [CalendarInvitationAddApplyReceipt]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarInvitationAddApplyReceipt copyWith({
    _is.UuidValue? id,
    _is.UuidValue? noticeId,
    _is.UuidValue? eventId,
    int? eventRevision,
    DateTime? appliedAt,
    bool? unchanged,
  }) {
    return CalendarInvitationAddApplyReceipt(
      id: id ?? this.id,
      noticeId: noticeId ?? this.noticeId,
      eventId: eventId ?? this.eventId,
      eventRevision: eventRevision ?? this.eventRevision,
      appliedAt: appliedAt ?? this.appliedAt,
      unchanged: unchanged ?? this.unchanged,
    );
  }
}

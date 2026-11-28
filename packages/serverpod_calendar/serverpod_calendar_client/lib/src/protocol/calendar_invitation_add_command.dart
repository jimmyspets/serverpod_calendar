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
abstract class CalendarInvitationAddCommand
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const CalendarInvitationAddCommand._({
    required this.noticeId,
    required this.sourceDigest,
    required this.expectedEventRevision,
    required this.expectedCalendarRevision,
    required this.expectedApplicationRevision,
    required this.expectedInvitationRevision,
    required this.commandId,
  });

  const factory CalendarInvitationAddCommand({
    required _isc.UuidValue noticeId,
    required String sourceDigest,
    required int expectedEventRevision,
    required int expectedCalendarRevision,
    required int expectedApplicationRevision,
    required int expectedInvitationRevision,
    required _isc.UuidValue commandId,
  }) = _CalendarInvitationAddCommandImpl;

  factory CalendarInvitationAddCommand.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarInvitationAddCommand(
      noticeId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['noticeId'],
      ),
      sourceDigest: jsonSerialization['sourceDigest'] as String,
      expectedEventRevision: jsonSerialization['expectedEventRevision'] as int,
      expectedCalendarRevision:
          jsonSerialization['expectedCalendarRevision'] as int,
      expectedApplicationRevision:
          jsonSerialization['expectedApplicationRevision'] as int,
      expectedInvitationRevision:
          jsonSerialization['expectedInvitationRevision'] as int,
      commandId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['commandId'],
      ),
    );
  }

  final _isc.UuidValue noticeId;

  final String sourceDigest;

  final int expectedEventRevision;

  final int expectedCalendarRevision;

  final int expectedApplicationRevision;

  final int expectedInvitationRevision;

  final _isc.UuidValue commandId;

  /// Returns a shallow copy of this [CalendarInvitationAddCommand]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarInvitationAddCommand copyWith({
    _isc.UuidValue? noticeId,
    String? sourceDigest,
    int? expectedEventRevision,
    int? expectedCalendarRevision,
    int? expectedApplicationRevision,
    int? expectedInvitationRevision,
    _isc.UuidValue? commandId,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarInvitationAddCommand &&
            (identical(
                  other.noticeId,
                  noticeId,
                ) ||
                other.noticeId == noticeId) &&
            (identical(
                  other.sourceDigest,
                  sourceDigest,
                ) ||
                other.sourceDigest == sourceDigest) &&
            (identical(
                  other.expectedEventRevision,
                  expectedEventRevision,
                ) ||
                other.expectedEventRevision == expectedEventRevision) &&
            (identical(
                  other.expectedCalendarRevision,
                  expectedCalendarRevision,
                ) ||
                other.expectedCalendarRevision == expectedCalendarRevision) &&
            (identical(
                  other.expectedApplicationRevision,
                  expectedApplicationRevision,
                ) ||
                other.expectedApplicationRevision ==
                    expectedApplicationRevision) &&
            (identical(
                  other.expectedInvitationRevision,
                  expectedInvitationRevision,
                ) ||
                other.expectedInvitationRevision ==
                    expectedInvitationRevision) &&
            (identical(
                  other.commandId,
                  commandId,
                ) ||
                other.commandId == commandId);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      noticeId,
      sourceDigest,
      expectedEventRevision,
      expectedCalendarRevision,
      expectedApplicationRevision,
      expectedInvitationRevision,
      commandId,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarInvitationAddCommand',
      'noticeId': noticeId.toJson(),
      'sourceDigest': sourceDigest,
      'expectedEventRevision': expectedEventRevision,
      'expectedCalendarRevision': expectedCalendarRevision,
      'expectedApplicationRevision': expectedApplicationRevision,
      'expectedInvitationRevision': expectedInvitationRevision,
      'commandId': commandId.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarInvitationAddCommand',
      'noticeId': noticeId.toJson(),
      'sourceDigest': sourceDigest,
      'expectedEventRevision': expectedEventRevision,
      'expectedCalendarRevision': expectedCalendarRevision,
      'expectedApplicationRevision': expectedApplicationRevision,
      'expectedInvitationRevision': expectedInvitationRevision,
      'commandId': commandId.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CalendarInvitationAddCommandImpl extends CalendarInvitationAddCommand {
  const _CalendarInvitationAddCommandImpl({
    required _isc.UuidValue noticeId,
    required String sourceDigest,
    required int expectedEventRevision,
    required int expectedCalendarRevision,
    required int expectedApplicationRevision,
    required int expectedInvitationRevision,
    required _isc.UuidValue commandId,
  }) : super._(
         noticeId: noticeId,
         sourceDigest: sourceDigest,
         expectedEventRevision: expectedEventRevision,
         expectedCalendarRevision: expectedCalendarRevision,
         expectedApplicationRevision: expectedApplicationRevision,
         expectedInvitationRevision: expectedInvitationRevision,
         commandId: commandId,
       );

  /// Returns a shallow copy of this [CalendarInvitationAddCommand]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarInvitationAddCommand copyWith({
    _isc.UuidValue? noticeId,
    String? sourceDigest,
    int? expectedEventRevision,
    int? expectedCalendarRevision,
    int? expectedApplicationRevision,
    int? expectedInvitationRevision,
    _isc.UuidValue? commandId,
  }) {
    return CalendarInvitationAddCommand(
      noticeId: noticeId ?? this.noticeId,
      sourceDigest: sourceDigest ?? this.sourceDigest,
      expectedEventRevision:
          expectedEventRevision ?? this.expectedEventRevision,
      expectedCalendarRevision:
          expectedCalendarRevision ?? this.expectedCalendarRevision,
      expectedApplicationRevision:
          expectedApplicationRevision ?? this.expectedApplicationRevision,
      expectedInvitationRevision:
          expectedInvitationRevision ?? this.expectedInvitationRevision,
      commandId: commandId ?? this.commandId,
    );
  }
}

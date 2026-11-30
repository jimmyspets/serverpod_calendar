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
import 'package:serverpod_calendar_server/src/generated/protocol.dart'
    as _ix00hwbf;

import 'calendar_event_timing.dart' as _ieswiaty;

abstract class CalendarAttendeeCounterCommand
    implements _is.SerializableModel, _is.ProtocolSerialization {
  CalendarAttendeeCounterCommand._({
    required this.invitationId,
    required this.expectedInvitationRevision,
    required this.commandId,
    required this.timing,
    this.comment,
  });

  factory CalendarAttendeeCounterCommand({
    required _is.UuidValue invitationId,
    required int expectedInvitationRevision,
    required _is.UuidValue commandId,
    required _ieswiaty.CalendarEventTiming timing,
    String? comment,
  }) = _CalendarAttendeeCounterCommandImpl;

  factory CalendarAttendeeCounterCommand.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarAttendeeCounterCommand(
      invitationId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['invitationId'],
      ),
      expectedInvitationRevision:
          jsonSerialization['expectedInvitationRevision'] as int,
      commandId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['commandId'],
      ),
      timing: _ix00hwbf.Protocol().deserialize<_ieswiaty.CalendarEventTiming>(
        jsonSerialization['timing'],
      ),
      comment: jsonSerialization['comment'] as String?,
    );
  }

  _is.UuidValue invitationId;

  int expectedInvitationRevision;

  _is.UuidValue commandId;

  _ieswiaty.CalendarEventTiming timing;

  String? comment;

  /// Returns a shallow copy of this [CalendarAttendeeCounterCommand]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarAttendeeCounterCommand copyWith({
    _is.UuidValue? invitationId,
    int? expectedInvitationRevision,
    _is.UuidValue? commandId,
    _ieswiaty.CalendarEventTiming? timing,
    String? comment,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarAttendeeCounterCommand',
      'invitationId': invitationId.toJson(),
      'expectedInvitationRevision': expectedInvitationRevision,
      'commandId': commandId.toJson(),
      'timing': timing.toJson(),
      if (comment != null) 'comment': comment,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarAttendeeCounterCommand',
      'invitationId': invitationId.toJson(),
      'expectedInvitationRevision': expectedInvitationRevision,
      'commandId': commandId.toJson(),
      'timing': timing.toJsonForProtocol(),
      if (comment != null) 'comment': comment,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CalendarAttendeeCounterCommandImpl
    extends CalendarAttendeeCounterCommand {
  _CalendarAttendeeCounterCommandImpl({
    required _is.UuidValue invitationId,
    required int expectedInvitationRevision,
    required _is.UuidValue commandId,
    required _ieswiaty.CalendarEventTiming timing,
    String? comment,
  }) : super._(
         invitationId: invitationId,
         expectedInvitationRevision: expectedInvitationRevision,
         commandId: commandId,
         timing: timing,
         comment: comment,
       );

  /// Returns a shallow copy of this [CalendarAttendeeCounterCommand]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarAttendeeCounterCommand copyWith({
    _is.UuidValue? invitationId,
    int? expectedInvitationRevision,
    _is.UuidValue? commandId,
    _ieswiaty.CalendarEventTiming? timing,
    Object? comment = _Undefined,
  }) {
    return CalendarAttendeeCounterCommand(
      invitationId: invitationId ?? this.invitationId,
      expectedInvitationRevision:
          expectedInvitationRevision ?? this.expectedInvitationRevision,
      commandId: commandId ?? this.commandId,
      timing: timing ?? this.timing.copyWith(),
      comment: comment is String? ? comment : this.comment,
    );
  }
}

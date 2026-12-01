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
import 'calendar_invitation_response_choice.dart' as _il64jj9v;

abstract class CalendarInvitationSuffixResponseRequest
    implements _is.SerializableModel, _is.ProtocolSerialization {
  CalendarInvitationSuffixResponseRequest._({
    required this.commandId,
    required this.invitationId,
    required this.expectedInvitationRevision,
    required this.sourceId,
    this.evidenceId,
    this.evidenceRevision,
    required this.evidenceDigest,
    required this.firstOriginal,
    required this.lastOriginal,
    required this.expectedRevisions,
    required this.choice,
  });

  factory CalendarInvitationSuffixResponseRequest({
    required _is.UuidValue commandId,
    required _is.UuidValue invitationId,
    required int expectedInvitationRevision,
    required _is.UuidValue sourceId,
    _is.UuidValue? evidenceId,
    int? evidenceRevision,
    required String evidenceDigest,
    required _ieswiaty.CalendarEventTiming firstOriginal,
    required _ieswiaty.CalendarEventTiming lastOriginal,
    required List<int> expectedRevisions,
    required _il64jj9v.CalendarInvitationResponseChoice choice,
  }) = _CalendarInvitationSuffixResponseRequestImpl;

  factory CalendarInvitationSuffixResponseRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarInvitationSuffixResponseRequest(
      commandId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['commandId'],
      ),
      invitationId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['invitationId'],
      ),
      expectedInvitationRevision:
          jsonSerialization['expectedInvitationRevision'] as int,
      sourceId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['sourceId'],
      ),
      evidenceId: jsonSerialization['evidenceId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['evidenceId'],
            ),
      evidenceRevision: jsonSerialization['evidenceRevision'] as int?,
      evidenceDigest: jsonSerialization['evidenceDigest'] as String,
      firstOriginal: _ix00hwbf.Protocol()
          .deserialize<_ieswiaty.CalendarEventTiming>(
            jsonSerialization['firstOriginal'],
          ),
      lastOriginal: _ix00hwbf.Protocol()
          .deserialize<_ieswiaty.CalendarEventTiming>(
            jsonSerialization['lastOriginal'],
          ),
      expectedRevisions: _ix00hwbf.Protocol().deserialize<List<int>>(
        jsonSerialization['expectedRevisions'],
      ),
      choice: _il64jj9v.CalendarInvitationResponseChoice.fromJson(
        (jsonSerialization['choice'] as String),
      ),
    );
  }

  _is.UuidValue commandId;

  _is.UuidValue invitationId;

  int expectedInvitationRevision;

  _is.UuidValue sourceId;

  _is.UuidValue? evidenceId;

  int? evidenceRevision;

  String evidenceDigest;

  _ieswiaty.CalendarEventTiming firstOriginal;

  _ieswiaty.CalendarEventTiming lastOriginal;

  List<int> expectedRevisions;

  _il64jj9v.CalendarInvitationResponseChoice choice;

  /// Returns a shallow copy of this [CalendarInvitationSuffixResponseRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarInvitationSuffixResponseRequest copyWith({
    _is.UuidValue? commandId,
    _is.UuidValue? invitationId,
    int? expectedInvitationRevision,
    _is.UuidValue? sourceId,
    _is.UuidValue? evidenceId = const _is.$UndefinedUuidValue(),
    int? evidenceRevision,
    String? evidenceDigest,
    _ieswiaty.CalendarEventTiming? firstOriginal,
    _ieswiaty.CalendarEventTiming? lastOriginal,
    List<int>? expectedRevisions,
    _il64jj9v.CalendarInvitationResponseChoice? choice,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__':
          'serverpod_calendar.CalendarInvitationSuffixResponseRequest',
      'commandId': commandId.toJson(),
      'invitationId': invitationId.toJson(),
      'expectedInvitationRevision': expectedInvitationRevision,
      'sourceId': sourceId.toJson(),
      if (evidenceId != null) 'evidenceId': evidenceId?.toJson(),
      if (evidenceRevision != null) 'evidenceRevision': evidenceRevision,
      'evidenceDigest': evidenceDigest,
      'firstOriginal': firstOriginal.toJson(),
      'lastOriginal': lastOriginal.toJson(),
      'expectedRevisions': expectedRevisions.toJson(),
      'choice': choice.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__':
          'serverpod_calendar.CalendarInvitationSuffixResponseRequest',
      'commandId': commandId.toJson(),
      'invitationId': invitationId.toJson(),
      'expectedInvitationRevision': expectedInvitationRevision,
      'sourceId': sourceId.toJson(),
      if (evidenceId != null) 'evidenceId': evidenceId?.toJson(),
      if (evidenceRevision != null) 'evidenceRevision': evidenceRevision,
      'evidenceDigest': evidenceDigest,
      'firstOriginal': firstOriginal.toJsonForProtocol(),
      'lastOriginal': lastOriginal.toJsonForProtocol(),
      'expectedRevisions': expectedRevisions.toJson(),
      'choice': choice.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CalendarInvitationSuffixResponseRequestImpl
    extends CalendarInvitationSuffixResponseRequest {
  _CalendarInvitationSuffixResponseRequestImpl({
    required _is.UuidValue commandId,
    required _is.UuidValue invitationId,
    required int expectedInvitationRevision,
    required _is.UuidValue sourceId,
    _is.UuidValue? evidenceId,
    int? evidenceRevision,
    required String evidenceDigest,
    required _ieswiaty.CalendarEventTiming firstOriginal,
    required _ieswiaty.CalendarEventTiming lastOriginal,
    required List<int> expectedRevisions,
    required _il64jj9v.CalendarInvitationResponseChoice choice,
  }) : super._(
         commandId: commandId,
         invitationId: invitationId,
         expectedInvitationRevision: expectedInvitationRevision,
         sourceId: sourceId,
         evidenceId: evidenceId,
         evidenceRevision: evidenceRevision,
         evidenceDigest: evidenceDigest,
         firstOriginal: firstOriginal,
         lastOriginal: lastOriginal,
         expectedRevisions: expectedRevisions,
         choice: choice,
       );

  /// Returns a shallow copy of this [CalendarInvitationSuffixResponseRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarInvitationSuffixResponseRequest copyWith({
    _is.UuidValue? commandId,
    _is.UuidValue? invitationId,
    int? expectedInvitationRevision,
    _is.UuidValue? sourceId,
    _is.UuidValue? evidenceId = const _is.$UndefinedUuidValue(),
    Object? evidenceRevision = _Undefined,
    String? evidenceDigest,
    _ieswiaty.CalendarEventTiming? firstOriginal,
    _ieswiaty.CalendarEventTiming? lastOriginal,
    List<int>? expectedRevisions,
    _il64jj9v.CalendarInvitationResponseChoice? choice,
  }) {
    return CalendarInvitationSuffixResponseRequest(
      commandId: commandId ?? this.commandId,
      invitationId: invitationId ?? this.invitationId,
      expectedInvitationRevision:
          expectedInvitationRevision ?? this.expectedInvitationRevision,
      sourceId: sourceId ?? this.sourceId,
      evidenceId: evidenceId is _is.UndefinedSentinel
          ? this.evidenceId
          : evidenceId,
      evidenceRevision: evidenceRevision is int?
          ? evidenceRevision
          : this.evidenceRevision,
      evidenceDigest: evidenceDigest ?? this.evidenceDigest,
      firstOriginal: firstOriginal ?? this.firstOriginal.copyWith(),
      lastOriginal: lastOriginal ?? this.lastOriginal.copyWith(),
      expectedRevisions:
          expectedRevisions ?? this.expectedRevisions.map((e0) => e0).toList(),
      choice: choice ?? this.choice,
    );
  }
}

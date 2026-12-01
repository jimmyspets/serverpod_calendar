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

import 'calendar_invitation_response_choice.dart' as _il64jj9v;
import 'calendar_invitation_response_view.dart' as _irmbkh1p;

abstract class CalendarInvitationSuffixResponseReceipt
    implements _is.SerializableModel, _is.ProtocolSerialization {
  CalendarInvitationSuffixResponseReceipt._({
    required this.id,
    required this.invitationId,
    required this.sourceId,
    required this.choice,
    required this.stamp,
    required this.queuedAt,
    required this.targets,
  });

  factory CalendarInvitationSuffixResponseReceipt({
    required _is.UuidValue id,
    required _is.UuidValue invitationId,
    required _is.UuidValue sourceId,
    required _il64jj9v.CalendarInvitationResponseChoice choice,
    required DateTime stamp,
    required DateTime queuedAt,
    required List<_irmbkh1p.CalendarInvitationResponseView> targets,
  }) = _CalendarInvitationSuffixResponseReceiptImpl;

  factory CalendarInvitationSuffixResponseReceipt.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarInvitationSuffixResponseReceipt(
      id: _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      invitationId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['invitationId'],
      ),
      sourceId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['sourceId'],
      ),
      choice: _il64jj9v.CalendarInvitationResponseChoice.fromJson(
        (jsonSerialization['choice'] as String),
      ),
      stamp: _is.DateTimeJsonExtension.fromJson(jsonSerialization['stamp']),
      queuedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['queuedAt'],
      ),
      targets: _ix00hwbf.Protocol()
          .deserialize<List<_irmbkh1p.CalendarInvitationResponseView>>(
            jsonSerialization['targets'],
          ),
    );
  }

  _is.UuidValue id;

  _is.UuidValue invitationId;

  _is.UuidValue sourceId;

  _il64jj9v.CalendarInvitationResponseChoice choice;

  DateTime stamp;

  DateTime queuedAt;

  List<_irmbkh1p.CalendarInvitationResponseView> targets;

  /// Returns a shallow copy of this [CalendarInvitationSuffixResponseReceipt]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarInvitationSuffixResponseReceipt copyWith({
    _is.UuidValue? id,
    _is.UuidValue? invitationId,
    _is.UuidValue? sourceId,
    _il64jj9v.CalendarInvitationResponseChoice? choice,
    DateTime? stamp,
    DateTime? queuedAt,
    List<_irmbkh1p.CalendarInvitationResponseView>? targets,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__':
          'serverpod_calendar.CalendarInvitationSuffixResponseReceipt',
      'id': id.toJson(),
      'invitationId': invitationId.toJson(),
      'sourceId': sourceId.toJson(),
      'choice': choice.toJson(),
      'stamp': stamp.toJson(),
      'queuedAt': queuedAt.toJson(),
      'targets': targets.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__':
          'serverpod_calendar.CalendarInvitationSuffixResponseReceipt',
      'id': id.toJson(),
      'invitationId': invitationId.toJson(),
      'sourceId': sourceId.toJson(),
      'choice': choice.toJson(),
      'stamp': stamp.toJson(),
      'queuedAt': queuedAt.toJson(),
      'targets': targets.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CalendarInvitationSuffixResponseReceiptImpl
    extends CalendarInvitationSuffixResponseReceipt {
  _CalendarInvitationSuffixResponseReceiptImpl({
    required _is.UuidValue id,
    required _is.UuidValue invitationId,
    required _is.UuidValue sourceId,
    required _il64jj9v.CalendarInvitationResponseChoice choice,
    required DateTime stamp,
    required DateTime queuedAt,
    required List<_irmbkh1p.CalendarInvitationResponseView> targets,
  }) : super._(
         id: id,
         invitationId: invitationId,
         sourceId: sourceId,
         choice: choice,
         stamp: stamp,
         queuedAt: queuedAt,
         targets: targets,
       );

  /// Returns a shallow copy of this [CalendarInvitationSuffixResponseReceipt]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarInvitationSuffixResponseReceipt copyWith({
    _is.UuidValue? id,
    _is.UuidValue? invitationId,
    _is.UuidValue? sourceId,
    _il64jj9v.CalendarInvitationResponseChoice? choice,
    DateTime? stamp,
    DateTime? queuedAt,
    List<_irmbkh1p.CalendarInvitationResponseView>? targets,
  }) {
    return CalendarInvitationSuffixResponseReceipt(
      id: id ?? this.id,
      invitationId: invitationId ?? this.invitationId,
      sourceId: sourceId ?? this.sourceId,
      choice: choice ?? this.choice,
      stamp: stamp ?? this.stamp,
      queuedAt: queuedAt ?? this.queuedAt,
      targets: targets ?? this.targets.map((e0) => e0.copyWith()).toList(),
    );
  }
}

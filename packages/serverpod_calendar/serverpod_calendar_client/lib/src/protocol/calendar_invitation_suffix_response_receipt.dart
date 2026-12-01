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

import 'calendar_invitation_response_choice.dart' as _il64jj9v;
import 'calendar_invitation_response_view.dart' as _irmbkh1p;

abstract class CalendarInvitationSuffixResponseReceipt
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue id,
    required _isc.UuidValue invitationId,
    required _isc.UuidValue sourceId,
    required _il64jj9v.CalendarInvitationResponseChoice choice,
    required DateTime stamp,
    required DateTime queuedAt,
    required List<_irmbkh1p.CalendarInvitationResponseView> targets,
  }) = _CalendarInvitationSuffixResponseReceiptImpl;

  factory CalendarInvitationSuffixResponseReceipt.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarInvitationSuffixResponseReceipt(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      invitationId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['invitationId'],
      ),
      sourceId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['sourceId'],
      ),
      choice: _il64jj9v.CalendarInvitationResponseChoice.fromJson(
        (jsonSerialization['choice'] as String),
      ),
      stamp: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['stamp']),
      queuedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['queuedAt'],
      ),
      targets: _ie4a1wrz.Protocol()
          .deserialize<List<_irmbkh1p.CalendarInvitationResponseView>>(
            jsonSerialization['targets'],
          ),
    );
  }

  _isc.UuidValue id;

  _isc.UuidValue invitationId;

  _isc.UuidValue sourceId;

  _il64jj9v.CalendarInvitationResponseChoice choice;

  DateTime stamp;

  DateTime queuedAt;

  List<_irmbkh1p.CalendarInvitationResponseView> targets;

  /// Returns a shallow copy of this [CalendarInvitationSuffixResponseReceipt]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarInvitationSuffixResponseReceipt copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? invitationId,
    _isc.UuidValue? sourceId,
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
    return _isc.SerializationManager.encode(this);
  }
}

class _CalendarInvitationSuffixResponseReceiptImpl
    extends CalendarInvitationSuffixResponseReceipt {
  _CalendarInvitationSuffixResponseReceiptImpl({
    required _isc.UuidValue id,
    required _isc.UuidValue invitationId,
    required _isc.UuidValue sourceId,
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
  @_isc.useResult
  @override
  CalendarInvitationSuffixResponseReceipt copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? invitationId,
    _isc.UuidValue? sourceId,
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

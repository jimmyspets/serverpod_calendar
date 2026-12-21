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

import 'calendar_availability_target.dart' as _iwbqbnec;

@_isc.immutable
abstract class CalendarSubjectFreeBusyPublishRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const CalendarSubjectFreeBusyPublishRequest._({
    required this.commandId,
    required this.subject,
    required this.fromUtc,
    required this.untilUtc,
    required this.recipient,
  });

  const factory CalendarSubjectFreeBusyPublishRequest({
    required _isc.UuidValue commandId,
    required _iwbqbnec.CalendarAvailabilityTarget subject,
    required DateTime fromUtc,
    required DateTime untilUtc,
    required String recipient,
  }) = _CalendarSubjectFreeBusyPublishRequestImpl;

  factory CalendarSubjectFreeBusyPublishRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarSubjectFreeBusyPublishRequest(
      commandId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['commandId'],
      ),
      subject: _ie4a1wrz.Protocol()
          .deserialize<_iwbqbnec.CalendarAvailabilityTarget>(
            jsonSerialization['subject'],
          ),
      fromUtc: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['fromUtc'],
      ),
      untilUtc: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['untilUtc'],
      ),
      recipient: jsonSerialization['recipient'] as String,
    );
  }

  final _isc.UuidValue commandId;

  final _iwbqbnec.CalendarAvailabilityTarget subject;

  final DateTime fromUtc;

  final DateTime untilUtc;

  final String recipient;

  /// Returns a shallow copy of this [CalendarSubjectFreeBusyPublishRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarSubjectFreeBusyPublishRequest copyWith({
    _isc.UuidValue? commandId,
    _iwbqbnec.CalendarAvailabilityTarget? subject,
    DateTime? fromUtc,
    DateTime? untilUtc,
    String? recipient,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarSubjectFreeBusyPublishRequest &&
            (identical(
                  other.commandId,
                  commandId,
                ) ||
                other.commandId == commandId) &&
            (identical(
                  other.subject,
                  subject,
                ) ||
                other.subject == subject) &&
            (identical(
                  other.fromUtc,
                  fromUtc,
                ) ||
                other.fromUtc == fromUtc) &&
            (identical(
                  other.untilUtc,
                  untilUtc,
                ) ||
                other.untilUtc == untilUtc) &&
            (identical(
                  other.recipient,
                  recipient,
                ) ||
                other.recipient == recipient);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      commandId,
      subject,
      fromUtc,
      untilUtc,
      recipient,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__':
          'serverpod_calendar.CalendarSubjectFreeBusyPublishRequest',
      'commandId': commandId.toJson(),
      'subject': subject.toJson(),
      'fromUtc': fromUtc.toJson(),
      'untilUtc': untilUtc.toJson(),
      'recipient': recipient,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__':
          'serverpod_calendar.CalendarSubjectFreeBusyPublishRequest',
      'commandId': commandId.toJson(),
      'subject': subject.toJsonForProtocol(),
      'fromUtc': fromUtc.toJson(),
      'untilUtc': untilUtc.toJson(),
      'recipient': recipient,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CalendarSubjectFreeBusyPublishRequestImpl
    extends CalendarSubjectFreeBusyPublishRequest {
  const _CalendarSubjectFreeBusyPublishRequestImpl({
    required _isc.UuidValue commandId,
    required _iwbqbnec.CalendarAvailabilityTarget subject,
    required DateTime fromUtc,
    required DateTime untilUtc,
    required String recipient,
  }) : super._(
         commandId: commandId,
         subject: subject,
         fromUtc: fromUtc,
         untilUtc: untilUtc,
         recipient: recipient,
       );

  /// Returns a shallow copy of this [CalendarSubjectFreeBusyPublishRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarSubjectFreeBusyPublishRequest copyWith({
    _isc.UuidValue? commandId,
    _iwbqbnec.CalendarAvailabilityTarget? subject,
    DateTime? fromUtc,
    DateTime? untilUtc,
    String? recipient,
  }) {
    return CalendarSubjectFreeBusyPublishRequest(
      commandId: commandId ?? this.commandId,
      subject: subject ?? this.subject.copyWith(),
      fromUtc: fromUtc ?? this.fromUtc,
      untilUtc: untilUtc ?? this.untilUtc,
      recipient: recipient ?? this.recipient,
    );
  }
}

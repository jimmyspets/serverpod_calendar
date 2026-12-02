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

import 'calendar_event_content_field.dart' as _ipyf9yt3;
import 'calendar_event_timing.dart' as _ieswiaty;

@_isc.immutable
abstract class CalendarEventFutureContentAnchor
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const CalendarEventFutureContentAnchor._({
    required this.field,
    required this.originalStart,
  });

  const factory CalendarEventFutureContentAnchor({
    required _ipyf9yt3.CalendarEventContentField field,
    required _ieswiaty.CalendarEventTiming originalStart,
  }) = _CalendarEventFutureContentAnchorImpl;

  factory CalendarEventFutureContentAnchor.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarEventFutureContentAnchor(
      field: _ipyf9yt3.CalendarEventContentField.fromJson(
        (jsonSerialization['field'] as String),
      ),
      originalStart: _ie4a1wrz.Protocol()
          .deserialize<_ieswiaty.CalendarEventTiming>(
            jsonSerialization['originalStart'],
          ),
    );
  }

  final _ipyf9yt3.CalendarEventContentField field;

  final _ieswiaty.CalendarEventTiming originalStart;

  /// Returns a shallow copy of this [CalendarEventFutureContentAnchor]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarEventFutureContentAnchor copyWith({
    _ipyf9yt3.CalendarEventContentField? field,
    _ieswiaty.CalendarEventTiming? originalStart,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarEventFutureContentAnchor &&
            (identical(
                  other.field,
                  field,
                ) ||
                other.field == field) &&
            (identical(
                  other.originalStart,
                  originalStart,
                ) ||
                other.originalStart == originalStart);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      field,
      originalStart,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarEventFutureContentAnchor',
      'field': field.toJson(),
      'originalStart': originalStart.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarEventFutureContentAnchor',
      'field': field.toJson(),
      'originalStart': originalStart.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CalendarEventFutureContentAnchorImpl
    extends CalendarEventFutureContentAnchor {
  const _CalendarEventFutureContentAnchorImpl({
    required _ipyf9yt3.CalendarEventContentField field,
    required _ieswiaty.CalendarEventTiming originalStart,
  }) : super._(
         field: field,
         originalStart: originalStart,
       );

  /// Returns a shallow copy of this [CalendarEventFutureContentAnchor]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarEventFutureContentAnchor copyWith({
    _ipyf9yt3.CalendarEventContentField? field,
    _ieswiaty.CalendarEventTiming? originalStart,
  }) {
    return CalendarEventFutureContentAnchor(
      field: field ?? this.field,
      originalStart: originalStart ?? this.originalStart.copyWith(),
    );
  }
}

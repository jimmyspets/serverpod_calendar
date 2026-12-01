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
import 'calendar_task_content_field.dart' as _i496rta0;

@_is.immutable
abstract class CalendarTaskFutureContentAnchor
    implements _is.SerializableModel, _is.ProtocolSerialization {
  const CalendarTaskFutureContentAnchor._({
    required this.field,
    required this.originalStart,
    required this.followsMaster,
  });

  const factory CalendarTaskFutureContentAnchor({
    required _i496rta0.CalendarTaskContentField field,
    required _ieswiaty.CalendarEventTiming originalStart,
    required bool followsMaster,
  }) = _CalendarTaskFutureContentAnchorImpl;

  factory CalendarTaskFutureContentAnchor.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarTaskFutureContentAnchor(
      field: _i496rta0.CalendarTaskContentField.fromJson(
        (jsonSerialization['field'] as String),
      ),
      originalStart: _ix00hwbf.Protocol()
          .deserialize<_ieswiaty.CalendarEventTiming>(
            jsonSerialization['originalStart'],
          ),
      followsMaster: _is.BoolJsonExtension.fromJson(
        jsonSerialization['followsMaster'],
      ),
    );
  }

  final _i496rta0.CalendarTaskContentField field;

  final _ieswiaty.CalendarEventTiming originalStart;

  final bool followsMaster;

  /// Returns a shallow copy of this [CalendarTaskFutureContentAnchor]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarTaskFutureContentAnchor copyWith({
    _i496rta0.CalendarTaskContentField? field,
    _ieswiaty.CalendarEventTiming? originalStart,
    bool? followsMaster,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarTaskFutureContentAnchor &&
            (identical(
                  other.field,
                  field,
                ) ||
                other.field == field) &&
            (identical(
                  other.originalStart,
                  originalStart,
                ) ||
                other.originalStart == originalStart) &&
            (identical(
                  other.followsMaster,
                  followsMaster,
                ) ||
                other.followsMaster == followsMaster);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      field,
      originalStart,
      followsMaster,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarTaskFutureContentAnchor',
      'field': field.toJson(),
      'originalStart': originalStart.toJson(),
      'followsMaster': followsMaster,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarTaskFutureContentAnchor',
      'field': field.toJson(),
      'originalStart': originalStart.toJsonForProtocol(),
      'followsMaster': followsMaster,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CalendarTaskFutureContentAnchorImpl
    extends CalendarTaskFutureContentAnchor {
  const _CalendarTaskFutureContentAnchorImpl({
    required _i496rta0.CalendarTaskContentField field,
    required _ieswiaty.CalendarEventTiming originalStart,
    required bool followsMaster,
  }) : super._(
         field: field,
         originalStart: originalStart,
         followsMaster: followsMaster,
       );

  /// Returns a shallow copy of this [CalendarTaskFutureContentAnchor]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarTaskFutureContentAnchor copyWith({
    _i496rta0.CalendarTaskContentField? field,
    _ieswiaty.CalendarEventTiming? originalStart,
    bool? followsMaster,
  }) {
    return CalendarTaskFutureContentAnchor(
      field: field ?? this.field,
      originalStart: originalStart ?? this.originalStart.copyWith(),
      followsMaster: followsMaster ?? this.followsMaster,
    );
  }
}

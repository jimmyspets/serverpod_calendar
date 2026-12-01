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
import 'package:serverpod_serialization/serverpod_serialization.dart' as _iss;

import 'calendar_event_timing.dart' as _ieswiaty;
import 'calendar_task_future_content_change.dart' as _i3tz21th;

@_is.immutable
abstract class CalendarTaskFutureContentRequest
    implements _is.SerializableModel, _is.ProtocolSerialization {
  const CalendarTaskFutureContentRequest._({
    required this.taskId,
    required this.expectedRevision,
    required this.originalStart,
    required this.changes,
  });

  const factory CalendarTaskFutureContentRequest({
    required _is.UuidValue taskId,
    required int expectedRevision,
    required _ieswiaty.CalendarEventTiming originalStart,
    required List<_i3tz21th.CalendarTaskFutureContentChange> changes,
  }) = _CalendarTaskFutureContentRequestImpl;

  factory CalendarTaskFutureContentRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarTaskFutureContentRequest(
      taskId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['taskId']),
      expectedRevision: jsonSerialization['expectedRevision'] as int,
      originalStart: _ix00hwbf.Protocol()
          .deserialize<_ieswiaty.CalendarEventTiming>(
            jsonSerialization['originalStart'],
          ),
      changes: _ix00hwbf.Protocol()
          .deserialize<List<_i3tz21th.CalendarTaskFutureContentChange>>(
            jsonSerialization['changes'],
          ),
    );
  }

  final _is.UuidValue taskId;

  final int expectedRevision;

  final _ieswiaty.CalendarEventTiming originalStart;

  final List<_i3tz21th.CalendarTaskFutureContentChange> changes;

  /// Returns a shallow copy of this [CalendarTaskFutureContentRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarTaskFutureContentRequest copyWith({
    _is.UuidValue? taskId,
    int? expectedRevision,
    _ieswiaty.CalendarEventTiming? originalStart,
    List<_i3tz21th.CalendarTaskFutureContentChange>? changes,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarTaskFutureContentRequest &&
            (identical(
                  other.taskId,
                  taskId,
                ) ||
                other.taskId == taskId) &&
            (identical(
                  other.expectedRevision,
                  expectedRevision,
                ) ||
                other.expectedRevision == expectedRevision) &&
            (identical(
                  other.originalStart,
                  originalStart,
                ) ||
                other.originalStart == originalStart) &&
            const _iss.DeepCollectionEquality().equals(
              other.changes,
              changes,
            );
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      taskId,
      expectedRevision,
      originalStart,
      const _iss.DeepCollectionEquality().hash(changes),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarTaskFutureContentRequest',
      'taskId': taskId.toJson(),
      'expectedRevision': expectedRevision,
      'originalStart': originalStart.toJson(),
      'changes': changes.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarTaskFutureContentRequest',
      'taskId': taskId.toJson(),
      'expectedRevision': expectedRevision,
      'originalStart': originalStart.toJsonForProtocol(),
      'changes': changes.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CalendarTaskFutureContentRequestImpl
    extends CalendarTaskFutureContentRequest {
  const _CalendarTaskFutureContentRequestImpl({
    required _is.UuidValue taskId,
    required int expectedRevision,
    required _ieswiaty.CalendarEventTiming originalStart,
    required List<_i3tz21th.CalendarTaskFutureContentChange> changes,
  }) : super._(
         taskId: taskId,
         expectedRevision: expectedRevision,
         originalStart: originalStart,
         changes: changes,
       );

  /// Returns a shallow copy of this [CalendarTaskFutureContentRequest]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarTaskFutureContentRequest copyWith({
    _is.UuidValue? taskId,
    int? expectedRevision,
    _ieswiaty.CalendarEventTiming? originalStart,
    List<_i3tz21th.CalendarTaskFutureContentChange>? changes,
  }) {
    return CalendarTaskFutureContentRequest(
      taskId: taskId ?? this.taskId,
      expectedRevision: expectedRevision ?? this.expectedRevision,
      originalStart: originalStart ?? this.originalStart.copyWith(),
      changes: changes ?? this.changes.map((e0) => e0.copyWith()).toList(),
    );
  }
}

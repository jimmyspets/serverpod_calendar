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

import 'calendar_event_future_content_change.dart' as _iyqlyy5g;
import 'calendar_event_timing.dart' as _ieswiaty;

@_is.immutable
abstract class CalendarEventFutureContentRule
    implements _is.SerializableModel, _is.ProtocolSerialization {
  const CalendarEventFutureContentRule._({
    required this.originalStart,
    required this.changes,
  });

  const factory CalendarEventFutureContentRule({
    required _ieswiaty.CalendarEventTiming originalStart,
    required List<_iyqlyy5g.CalendarEventFutureContentChange> changes,
  }) = _CalendarEventFutureContentRuleImpl;

  factory CalendarEventFutureContentRule.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarEventFutureContentRule(
      originalStart: _ix00hwbf.Protocol()
          .deserialize<_ieswiaty.CalendarEventTiming>(
            jsonSerialization['originalStart'],
          ),
      changes: _ix00hwbf.Protocol()
          .deserialize<List<_iyqlyy5g.CalendarEventFutureContentChange>>(
            jsonSerialization['changes'],
          ),
    );
  }

  final _ieswiaty.CalendarEventTiming originalStart;

  final List<_iyqlyy5g.CalendarEventFutureContentChange> changes;

  /// Returns a shallow copy of this [CalendarEventFutureContentRule]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarEventFutureContentRule copyWith({
    _ieswiaty.CalendarEventTiming? originalStart,
    List<_iyqlyy5g.CalendarEventFutureContentChange>? changes,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarEventFutureContentRule &&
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
      originalStart,
      const _iss.DeepCollectionEquality().hash(changes),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarEventFutureContentRule',
      'originalStart': originalStart.toJson(),
      'changes': changes.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _CalendarEventFutureContentRuleImpl
    extends CalendarEventFutureContentRule {
  const _CalendarEventFutureContentRuleImpl({
    required _ieswiaty.CalendarEventTiming originalStart,
    required List<_iyqlyy5g.CalendarEventFutureContentChange> changes,
  }) : super._(
         originalStart: originalStart,
         changes: changes,
       );

  /// Returns a shallow copy of this [CalendarEventFutureContentRule]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarEventFutureContentRule copyWith({
    _ieswiaty.CalendarEventTiming? originalStart,
    List<_iyqlyy5g.CalendarEventFutureContentChange>? changes,
  }) {
    return CalendarEventFutureContentRule(
      originalStart: originalStart ?? this.originalStart.copyWith(),
      changes: changes ?? this.changes.map((e0) => e0.copyWith()).toList(),
    );
  }
}

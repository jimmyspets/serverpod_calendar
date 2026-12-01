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

import 'calendar_task_content_field.dart' as _i496rta0;
import 'calendar_task_future_content_action.dart' as _ingny0ca;

@_isc.immutable
abstract class CalendarTaskFutureContentChange
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const CalendarTaskFutureContentChange._({
    required this.field,
    required this.action,
    this.text,
    this.priority,
  });

  const factory CalendarTaskFutureContentChange({
    required _i496rta0.CalendarTaskContentField field,
    required _ingny0ca.CalendarTaskFutureContentAction action,
    String? text,
    int? priority,
  }) = _CalendarTaskFutureContentChangeImpl;

  factory CalendarTaskFutureContentChange.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarTaskFutureContentChange(
      field: _i496rta0.CalendarTaskContentField.fromJson(
        (jsonSerialization['field'] as String),
      ),
      action: _ingny0ca.CalendarTaskFutureContentAction.fromJson(
        (jsonSerialization['action'] as String),
      ),
      text: jsonSerialization['text'] as String?,
      priority: jsonSerialization['priority'] as int?,
    );
  }

  final _i496rta0.CalendarTaskContentField field;

  final _ingny0ca.CalendarTaskFutureContentAction action;

  final String? text;

  final int? priority;

  /// Returns a shallow copy of this [CalendarTaskFutureContentChange]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarTaskFutureContentChange copyWith({
    _i496rta0.CalendarTaskContentField? field,
    _ingny0ca.CalendarTaskFutureContentAction? action,
    String? text,
    int? priority,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarTaskFutureContentChange &&
            (identical(
                  other.field,
                  field,
                ) ||
                other.field == field) &&
            (identical(
                  other.action,
                  action,
                ) ||
                other.action == action) &&
            (identical(
                  other.text,
                  text,
                ) ||
                other.text == text) &&
            (identical(
                  other.priority,
                  priority,
                ) ||
                other.priority == priority);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      field,
      action,
      text,
      priority,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarTaskFutureContentChange',
      'field': field.toJson(),
      'action': action.toJson(),
      if (text != null) 'text': text,
      if (priority != null) 'priority': priority,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarTaskFutureContentChange',
      'field': field.toJson(),
      'action': action.toJson(),
      if (text != null) 'text': text,
      if (priority != null) 'priority': priority,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CalendarTaskFutureContentChangeImpl
    extends CalendarTaskFutureContentChange {
  const _CalendarTaskFutureContentChangeImpl({
    required _i496rta0.CalendarTaskContentField field,
    required _ingny0ca.CalendarTaskFutureContentAction action,
    String? text,
    int? priority,
  }) : super._(
         field: field,
         action: action,
         text: text,
         priority: priority,
       );

  /// Returns a shallow copy of this [CalendarTaskFutureContentChange]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarTaskFutureContentChange copyWith({
    _i496rta0.CalendarTaskContentField? field,
    _ingny0ca.CalendarTaskFutureContentAction? action,
    Object? text = _Undefined,
    Object? priority = _Undefined,
  }) {
    return CalendarTaskFutureContentChange(
      field: field ?? this.field,
      action: action ?? this.action,
      text: text is String? ? text : this.text,
      priority: priority is int? ? priority : this.priority,
    );
  }
}

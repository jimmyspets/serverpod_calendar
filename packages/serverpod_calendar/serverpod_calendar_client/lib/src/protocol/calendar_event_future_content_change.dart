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

import 'calendar_event_content_field.dart' as _ipyf9yt3;
import 'calendar_event_future_content_action.dart' as _i6xceo5e;

@_isc.immutable
abstract class CalendarEventFutureContentChange
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const CalendarEventFutureContentChange._({
    required this.field,
    required this.action,
    this.text,
  });

  const factory CalendarEventFutureContentChange({
    required _ipyf9yt3.CalendarEventContentField field,
    required _i6xceo5e.CalendarEventFutureContentAction action,
    String? text,
  }) = _CalendarEventFutureContentChangeImpl;

  factory CalendarEventFutureContentChange.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarEventFutureContentChange(
      field: _ipyf9yt3.CalendarEventContentField.fromJson(
        (jsonSerialization['field'] as String),
      ),
      action: _i6xceo5e.CalendarEventFutureContentAction.fromJson(
        (jsonSerialization['action'] as String),
      ),
      text: jsonSerialization['text'] as String?,
    );
  }

  final _ipyf9yt3.CalendarEventContentField field;

  final _i6xceo5e.CalendarEventFutureContentAction action;

  final String? text;

  /// Returns a shallow copy of this [CalendarEventFutureContentChange]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarEventFutureContentChange copyWith({
    _ipyf9yt3.CalendarEventContentField? field,
    _i6xceo5e.CalendarEventFutureContentAction? action,
    String? text,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarEventFutureContentChange &&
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
                other.text == text);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      field,
      action,
      text,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarEventFutureContentChange',
      'field': field.toJson(),
      'action': action.toJson(),
      if (text != null) 'text': text,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarEventFutureContentChange',
      'field': field.toJson(),
      'action': action.toJson(),
      if (text != null) 'text': text,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CalendarEventFutureContentChangeImpl
    extends CalendarEventFutureContentChange {
  const _CalendarEventFutureContentChangeImpl({
    required _ipyf9yt3.CalendarEventContentField field,
    required _i6xceo5e.CalendarEventFutureContentAction action,
    String? text,
  }) : super._(
         field: field,
         action: action,
         text: text,
       );

  /// Returns a shallow copy of this [CalendarEventFutureContentChange]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarEventFutureContentChange copyWith({
    _ipyf9yt3.CalendarEventContentField? field,
    _i6xceo5e.CalendarEventFutureContentAction? action,
    Object? text = _Undefined,
  }) {
    return CalendarEventFutureContentChange(
      field: field ?? this.field,
      action: action ?? this.action,
      text: text is String? ? text : this.text,
    );
  }
}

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
import 'package:serverpod_serialization/serverpod_serialization.dart' as _iss;

import 'calendar_task_future_content_change.dart' as _i3tz21th;

@_isc.immutable
abstract class CalendarTaskFutureContentRules
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const CalendarTaskFutureContentRules._({
    required this.changes,
    bool? nativeOnly,
  }) : nativeOnly = nativeOnly ?? false;

  const factory CalendarTaskFutureContentRules({
    required List<_i3tz21th.CalendarTaskFutureContentChange> changes,
    bool? nativeOnly,
  }) = _CalendarTaskFutureContentRulesImpl;

  factory CalendarTaskFutureContentRules.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarTaskFutureContentRules(
      changes: _ie4a1wrz.Protocol()
          .deserialize<List<_i3tz21th.CalendarTaskFutureContentChange>>(
            jsonSerialization['changes'],
          ),
      nativeOnly: jsonSerialization['nativeOnly'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['nativeOnly']),
    );
  }

  final List<_i3tz21th.CalendarTaskFutureContentChange> changes;

  final bool nativeOnly;

  /// Returns a shallow copy of this [CalendarTaskFutureContentRules]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarTaskFutureContentRules copyWith({
    List<_i3tz21th.CalendarTaskFutureContentChange>? changes,
    bool? nativeOnly,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarTaskFutureContentRules &&
            const _iss.DeepCollectionEquality().equals(
              other.changes,
              changes,
            ) &&
            (identical(
                  other.nativeOnly,
                  nativeOnly,
                ) ||
                other.nativeOnly == nativeOnly);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      const _iss.DeepCollectionEquality().hash(changes),
      nativeOnly,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarTaskFutureContentRules',
      'changes': changes.toJson(valueToJson: (v) => v.toJson()),
      'nativeOnly': nativeOnly,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarTaskFutureContentRules',
      'changes': changes.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'nativeOnly': nativeOnly,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CalendarTaskFutureContentRulesImpl
    extends CalendarTaskFutureContentRules {
  const _CalendarTaskFutureContentRulesImpl({
    required List<_i3tz21th.CalendarTaskFutureContentChange> changes,
    bool? nativeOnly,
  }) : super._(
         changes: changes,
         nativeOnly: nativeOnly,
       );

  /// Returns a shallow copy of this [CalendarTaskFutureContentRules]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarTaskFutureContentRules copyWith({
    List<_i3tz21th.CalendarTaskFutureContentChange>? changes,
    bool? nativeOnly,
  }) {
    return CalendarTaskFutureContentRules(
      changes: changes ?? this.changes.map((e0) => e0.copyWith()).toList(),
      nativeOnly: nativeOnly ?? this.nativeOnly,
    );
  }
}

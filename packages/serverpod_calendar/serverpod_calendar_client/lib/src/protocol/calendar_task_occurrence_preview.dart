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

import 'calendar_event_timing.dart' as _ieswiaty;
import 'calendar_task_field_group.dart' as _isemqyyv;
import 'calendar_task_occurrence.dart' as _isgg83d3;

@_isc.immutable
abstract class CalendarTaskOccurrencePreview
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const CalendarTaskOccurrencePreview._({
    required this.taskId,
    required this.revision,
    required this.disclosedGroups,
    this.cancelledFrom,
    required this.occurrences,
  });

  const factory CalendarTaskOccurrencePreview({
    required _isc.UuidValue taskId,
    required int revision,
    required List<_isemqyyv.CalendarTaskFieldGroup> disclosedGroups,
    _ieswiaty.CalendarEventTiming? cancelledFrom,
    required List<_isgg83d3.CalendarTaskOccurrence> occurrences,
  }) = _CalendarTaskOccurrencePreviewImpl;

  factory CalendarTaskOccurrencePreview.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarTaskOccurrencePreview(
      taskId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['taskId']),
      revision: jsonSerialization['revision'] as int,
      disclosedGroups: _ie4a1wrz.Protocol()
          .deserialize<List<_isemqyyv.CalendarTaskFieldGroup>>(
            jsonSerialization['disclosedGroups'],
          ),
      cancelledFrom: jsonSerialization['cancelledFrom'] == null
          ? null
          : _ie4a1wrz.Protocol().deserialize<_ieswiaty.CalendarEventTiming>(
              jsonSerialization['cancelledFrom'],
            ),
      occurrences: _ie4a1wrz.Protocol()
          .deserialize<List<_isgg83d3.CalendarTaskOccurrence>>(
            jsonSerialization['occurrences'],
          ),
    );
  }

  final _isc.UuidValue taskId;

  final int revision;

  final List<_isemqyyv.CalendarTaskFieldGroup> disclosedGroups;

  final _ieswiaty.CalendarEventTiming? cancelledFrom;

  final List<_isgg83d3.CalendarTaskOccurrence> occurrences;

  /// Returns a shallow copy of this [CalendarTaskOccurrencePreview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarTaskOccurrencePreview copyWith({
    _isc.UuidValue? taskId,
    int? revision,
    List<_isemqyyv.CalendarTaskFieldGroup>? disclosedGroups,
    _ieswiaty.CalendarEventTiming? cancelledFrom =
        const _UndefinedCalendarTaskOccurrencePreview$cancelledFrom(),
    List<_isgg83d3.CalendarTaskOccurrence>? occurrences,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarTaskOccurrencePreview &&
            (identical(
                  other.taskId,
                  taskId,
                ) ||
                other.taskId == taskId) &&
            (identical(
                  other.revision,
                  revision,
                ) ||
                other.revision == revision) &&
            const _iss.DeepCollectionEquality().equals(
              other.disclosedGroups,
              disclosedGroups,
            ) &&
            (identical(
                  other.cancelledFrom,
                  cancelledFrom,
                ) ||
                other.cancelledFrom == cancelledFrom) &&
            const _iss.DeepCollectionEquality().equals(
              other.occurrences,
              occurrences,
            );
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      taskId,
      revision,
      const _iss.DeepCollectionEquality().hash(disclosedGroups),
      cancelledFrom,
      const _iss.DeepCollectionEquality().hash(occurrences),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarTaskOccurrencePreview',
      'taskId': taskId.toJson(),
      'revision': revision,
      'disclosedGroups': disclosedGroups.toJson(valueToJson: (v) => v.toJson()),
      if (cancelledFrom != null) 'cancelledFrom': cancelledFrom?.toJson(),
      'occurrences': occurrences.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarTaskOccurrencePreview',
      'taskId': taskId.toJson(),
      'revision': revision,
      'disclosedGroups': disclosedGroups.toJson(valueToJson: (v) => v.toJson()),
      if (cancelledFrom != null)
        'cancelledFrom': cancelledFrom?.toJsonForProtocol(),
      'occurrences': occurrences.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedCalendarTaskOccurrencePreview$cancelledFrom
    extends _isc.UndefinedSentinel
    implements _ieswiaty.CalendarEventTiming {
  const _UndefinedCalendarTaskOccurrencePreview$cancelledFrom();
}

class _CalendarTaskOccurrencePreviewImpl extends CalendarTaskOccurrencePreview {
  const _CalendarTaskOccurrencePreviewImpl({
    required _isc.UuidValue taskId,
    required int revision,
    required List<_isemqyyv.CalendarTaskFieldGroup> disclosedGroups,
    _ieswiaty.CalendarEventTiming? cancelledFrom,
    required List<_isgg83d3.CalendarTaskOccurrence> occurrences,
  }) : super._(
         taskId: taskId,
         revision: revision,
         disclosedGroups: disclosedGroups,
         cancelledFrom: cancelledFrom,
         occurrences: occurrences,
       );

  /// Returns a shallow copy of this [CalendarTaskOccurrencePreview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarTaskOccurrencePreview copyWith({
    _isc.UuidValue? taskId,
    int? revision,
    List<_isemqyyv.CalendarTaskFieldGroup>? disclosedGroups,
    _ieswiaty.CalendarEventTiming? cancelledFrom =
        const _UndefinedCalendarTaskOccurrencePreview$cancelledFrom(),
    List<_isgg83d3.CalendarTaskOccurrence>? occurrences,
  }) {
    return CalendarTaskOccurrencePreview(
      taskId: taskId ?? this.taskId,
      revision: revision ?? this.revision,
      disclosedGroups:
          disclosedGroups ?? this.disclosedGroups.map((e0) => e0).toList(),
      cancelledFrom: cancelledFrom is _isc.UndefinedSentinel
          ? this.cancelledFrom?.copyWith()
          : cancelledFrom,
      occurrences:
          occurrences ?? this.occurrences.map((e0) => e0.copyWith()).toList(),
    );
  }
}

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

import 'calendar_event_civil.dart' as _i1bb5k1r;
import 'calendar_task_field_group.dart' as _isemqyyv;

@_is.immutable
abstract class CalendarTaskOccurrenceQuery
    implements _is.SerializableModel, _is.ProtocolSerialization {
  const CalendarTaskOccurrenceQuery._({
    required this.taskId,
    required this.expectedRevision,
    this.fieldGroups,
    this.fromDate,
    this.untilDate,
    this.fromUtc,
    this.untilUtc,
    bool? includeCancelled,
  }) : includeCancelled = includeCancelled ?? false;

  const factory CalendarTaskOccurrenceQuery({
    required _is.UuidValue taskId,
    required int expectedRevision,
    List<_isemqyyv.CalendarTaskFieldGroup>? fieldGroups,
    _i1bb5k1r.CalendarEventCivil? fromDate,
    _i1bb5k1r.CalendarEventCivil? untilDate,
    DateTime? fromUtc,
    DateTime? untilUtc,
    bool? includeCancelled,
  }) = _CalendarTaskOccurrenceQueryImpl;

  factory CalendarTaskOccurrenceQuery.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarTaskOccurrenceQuery(
      taskId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['taskId']),
      expectedRevision: jsonSerialization['expectedRevision'] as int,
      fieldGroups: jsonSerialization['fieldGroups'] == null
          ? null
          : _ix00hwbf.Protocol()
                .deserialize<List<_isemqyyv.CalendarTaskFieldGroup>>(
                  jsonSerialization['fieldGroups'],
                ),
      fromDate: jsonSerialization['fromDate'] == null
          ? null
          : _ix00hwbf.Protocol().deserialize<_i1bb5k1r.CalendarEventCivil>(
              jsonSerialization['fromDate'],
            ),
      untilDate: jsonSerialization['untilDate'] == null
          ? null
          : _ix00hwbf.Protocol().deserialize<_i1bb5k1r.CalendarEventCivil>(
              jsonSerialization['untilDate'],
            ),
      fromUtc: jsonSerialization['fromUtc'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['fromUtc']),
      untilUtc: jsonSerialization['untilUtc'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['untilUtc']),
      includeCancelled: jsonSerialization['includeCancelled'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['includeCancelled'],
            ),
    );
  }

  final _is.UuidValue taskId;

  final int expectedRevision;

  final List<_isemqyyv.CalendarTaskFieldGroup>? fieldGroups;

  final _i1bb5k1r.CalendarEventCivil? fromDate;

  final _i1bb5k1r.CalendarEventCivil? untilDate;

  final DateTime? fromUtc;

  final DateTime? untilUtc;

  final bool includeCancelled;

  /// Returns a shallow copy of this [CalendarTaskOccurrenceQuery]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarTaskOccurrenceQuery copyWith({
    _is.UuidValue? taskId,
    int? expectedRevision,
    List<_isemqyyv.CalendarTaskFieldGroup>? fieldGroups =
        const _is.$UndefinedList<_isemqyyv.CalendarTaskFieldGroup>(),
    _i1bb5k1r.CalendarEventCivil? fromDate =
        const _UndefinedCalendarTaskOccurrenceQuery$fromDate(),
    _i1bb5k1r.CalendarEventCivil? untilDate =
        const _UndefinedCalendarTaskOccurrenceQuery$fromDate(),
    DateTime? fromUtc = const _is.$UndefinedDateTime(),
    DateTime? untilUtc = const _is.$UndefinedDateTime(),
    bool? includeCancelled,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarTaskOccurrenceQuery &&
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
            const _iss.DeepCollectionEquality().equals(
              other.fieldGroups,
              fieldGroups,
            ) &&
            (identical(
                  other.fromDate,
                  fromDate,
                ) ||
                other.fromDate == fromDate) &&
            (identical(
                  other.untilDate,
                  untilDate,
                ) ||
                other.untilDate == untilDate) &&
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
                  other.includeCancelled,
                  includeCancelled,
                ) ||
                other.includeCancelled == includeCancelled);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      taskId,
      expectedRevision,
      const _iss.DeepCollectionEquality().hash(fieldGroups),
      fromDate,
      untilDate,
      fromUtc,
      untilUtc,
      includeCancelled,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarTaskOccurrenceQuery',
      'taskId': taskId.toJson(),
      'expectedRevision': expectedRevision,
      if (fieldGroups != null)
        'fieldGroups': fieldGroups?.toJson(valueToJson: (v) => v.toJson()),
      if (fromDate != null) 'fromDate': fromDate?.toJson(),
      if (untilDate != null) 'untilDate': untilDate?.toJson(),
      if (fromUtc != null) 'fromUtc': fromUtc?.toJson(),
      if (untilUtc != null) 'untilUtc': untilUtc?.toJson(),
      'includeCancelled': includeCancelled,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarTaskOccurrenceQuery',
      'taskId': taskId.toJson(),
      'expectedRevision': expectedRevision,
      if (fieldGroups != null)
        'fieldGroups': fieldGroups?.toJson(valueToJson: (v) => v.toJson()),
      if (fromDate != null) 'fromDate': fromDate?.toJsonForProtocol(),
      if (untilDate != null) 'untilDate': untilDate?.toJsonForProtocol(),
      if (fromUtc != null) 'fromUtc': fromUtc?.toJson(),
      if (untilUtc != null) 'untilUtc': untilUtc?.toJson(),
      'includeCancelled': includeCancelled,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedCalendarTaskOccurrenceQuery$fromDate
    extends _is.UndefinedSentinel
    implements _i1bb5k1r.CalendarEventCivil {
  const _UndefinedCalendarTaskOccurrenceQuery$fromDate();
}

class _CalendarTaskOccurrenceQueryImpl extends CalendarTaskOccurrenceQuery {
  const _CalendarTaskOccurrenceQueryImpl({
    required _is.UuidValue taskId,
    required int expectedRevision,
    List<_isemqyyv.CalendarTaskFieldGroup>? fieldGroups,
    _i1bb5k1r.CalendarEventCivil? fromDate,
    _i1bb5k1r.CalendarEventCivil? untilDate,
    DateTime? fromUtc,
    DateTime? untilUtc,
    bool? includeCancelled,
  }) : super._(
         taskId: taskId,
         expectedRevision: expectedRevision,
         fieldGroups: fieldGroups,
         fromDate: fromDate,
         untilDate: untilDate,
         fromUtc: fromUtc,
         untilUtc: untilUtc,
         includeCancelled: includeCancelled,
       );

  /// Returns a shallow copy of this [CalendarTaskOccurrenceQuery]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarTaskOccurrenceQuery copyWith({
    _is.UuidValue? taskId,
    int? expectedRevision,
    List<_isemqyyv.CalendarTaskFieldGroup>? fieldGroups =
        const _is.$UndefinedList<_isemqyyv.CalendarTaskFieldGroup>(),
    _i1bb5k1r.CalendarEventCivil? fromDate =
        const _UndefinedCalendarTaskOccurrenceQuery$fromDate(),
    _i1bb5k1r.CalendarEventCivil? untilDate =
        const _UndefinedCalendarTaskOccurrenceQuery$fromDate(),
    DateTime? fromUtc = const _is.$UndefinedDateTime(),
    DateTime? untilUtc = const _is.$UndefinedDateTime(),
    bool? includeCancelled,
  }) {
    return CalendarTaskOccurrenceQuery(
      taskId: taskId ?? this.taskId,
      expectedRevision: expectedRevision ?? this.expectedRevision,
      fieldGroups: fieldGroups is _is.UndefinedSentinel
          ? this.fieldGroups?.map((e0) => e0).toList()
          : fieldGroups,
      fromDate: fromDate is _is.UndefinedSentinel
          ? this.fromDate?.copyWith()
          : fromDate,
      untilDate: untilDate is _is.UndefinedSentinel
          ? this.untilDate?.copyWith()
          : untilDate,
      fromUtc: fromUtc is _is.UndefinedSentinel ? this.fromUtc : fromUtc,
      untilUtc: untilUtc is _is.UndefinedSentinel ? this.untilUtc : untilUtc,
      includeCancelled: includeCancelled ?? this.includeCancelled,
    );
  }
}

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

import 'calendar_event_civil.dart' as _i1bb5k1r;
import 'calendar_event_future_content_anchor.dart' as _iz0iq46x;
import 'calendar_event_occurrence_content.dart' as _io4uvjqi;

abstract class CalendarEventOccurrence
    implements _is.SerializableModel, _is.ProtocolSerialization {
  CalendarEventOccurrence._({
    required this.originalStart,
    required this.start,
    this.endDate,
    this.startUtc,
    this.endUtc,
    this.content,
    this.contentOverrides,
    this.futureContentAnchors,
  });

  factory CalendarEventOccurrence({
    required _i1bb5k1r.CalendarEventCivil originalStart,
    required _i1bb5k1r.CalendarEventCivil start,
    _i1bb5k1r.CalendarEventCivil? endDate,
    DateTime? startUtc,
    DateTime? endUtc,
    _io4uvjqi.CalendarEventOccurrenceContent? content,
    _io4uvjqi.CalendarEventOccurrenceContent? contentOverrides,
    List<_iz0iq46x.CalendarEventFutureContentAnchor>? futureContentAnchors,
  }) = _CalendarEventOccurrenceImpl;

  factory CalendarEventOccurrence.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarEventOccurrence(
      originalStart: _ix00hwbf.Protocol()
          .deserialize<_i1bb5k1r.CalendarEventCivil>(
            jsonSerialization['originalStart'],
          ),
      start: _ix00hwbf.Protocol().deserialize<_i1bb5k1r.CalendarEventCivil>(
        jsonSerialization['start'],
      ),
      endDate: jsonSerialization['endDate'] == null
          ? null
          : _ix00hwbf.Protocol().deserialize<_i1bb5k1r.CalendarEventCivil>(
              jsonSerialization['endDate'],
            ),
      startUtc: jsonSerialization['startUtc'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startUtc']),
      endUtc: jsonSerialization['endUtc'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['endUtc']),
      content: jsonSerialization['content'] == null
          ? null
          : _ix00hwbf.Protocol()
                .deserialize<_io4uvjqi.CalendarEventOccurrenceContent>(
                  jsonSerialization['content'],
                ),
      contentOverrides: jsonSerialization['contentOverrides'] == null
          ? null
          : _ix00hwbf.Protocol()
                .deserialize<_io4uvjqi.CalendarEventOccurrenceContent>(
                  jsonSerialization['contentOverrides'],
                ),
      futureContentAnchors: jsonSerialization['futureContentAnchors'] == null
          ? null
          : _ix00hwbf.Protocol()
                .deserialize<List<_iz0iq46x.CalendarEventFutureContentAnchor>>(
                  jsonSerialization['futureContentAnchors'],
                ),
    );
  }

  _i1bb5k1r.CalendarEventCivil originalStart;

  _i1bb5k1r.CalendarEventCivil start;

  _i1bb5k1r.CalendarEventCivil? endDate;

  DateTime? startUtc;

  DateTime? endUtc;

  _io4uvjqi.CalendarEventOccurrenceContent? content;

  _io4uvjqi.CalendarEventOccurrenceContent? contentOverrides;

  List<_iz0iq46x.CalendarEventFutureContentAnchor>? futureContentAnchors;

  /// Returns a shallow copy of this [CalendarEventOccurrence]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarEventOccurrence copyWith({
    _i1bb5k1r.CalendarEventCivil? originalStart,
    _i1bb5k1r.CalendarEventCivil? start,
    _i1bb5k1r.CalendarEventCivil? endDate =
        const _UndefinedCalendarEventOccurrence$endDate(),
    DateTime? startUtc = const _is.$UndefinedDateTime(),
    DateTime? endUtc = const _is.$UndefinedDateTime(),
    _io4uvjqi.CalendarEventOccurrenceContent? content =
        const _UndefinedCalendarEventOccurrence$content(),
    _io4uvjqi.CalendarEventOccurrenceContent? contentOverrides =
        const _UndefinedCalendarEventOccurrence$content(),
    List<_iz0iq46x.CalendarEventFutureContentAnchor>? futureContentAnchors =
        const _is.$UndefinedList<_iz0iq46x.CalendarEventFutureContentAnchor>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarEventOccurrence',
      'originalStart': originalStart.toJson(),
      'start': start.toJson(),
      if (endDate != null) 'endDate': endDate?.toJson(),
      if (startUtc != null) 'startUtc': startUtc?.toJson(),
      if (endUtc != null) 'endUtc': endUtc?.toJson(),
      if (content != null) 'content': content?.toJson(),
      if (contentOverrides != null)
        'contentOverrides': contentOverrides?.toJson(),
      if (futureContentAnchors != null)
        'futureContentAnchors': futureContentAnchors?.toJson(
          valueToJson: (v) => v.toJson(),
        ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarEventOccurrence',
      'originalStart': originalStart.toJsonForProtocol(),
      'start': start.toJsonForProtocol(),
      if (endDate != null) 'endDate': endDate?.toJsonForProtocol(),
      if (startUtc != null) 'startUtc': startUtc?.toJson(),
      if (endUtc != null) 'endUtc': endUtc?.toJson(),
      if (content != null) 'content': content?.toJsonForProtocol(),
      if (contentOverrides != null)
        'contentOverrides': contentOverrides?.toJsonForProtocol(),
      if (futureContentAnchors != null)
        'futureContentAnchors': futureContentAnchors?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _UndefinedCalendarEventOccurrence$endDate extends _is.UndefinedSentinel
    implements _i1bb5k1r.CalendarEventCivil {
  const _UndefinedCalendarEventOccurrence$endDate();
}

class _UndefinedCalendarEventOccurrence$content extends _is.UndefinedSentinel
    implements _io4uvjqi.CalendarEventOccurrenceContent {
  const _UndefinedCalendarEventOccurrence$content();
}

class _CalendarEventOccurrenceImpl extends CalendarEventOccurrence {
  _CalendarEventOccurrenceImpl({
    required _i1bb5k1r.CalendarEventCivil originalStart,
    required _i1bb5k1r.CalendarEventCivil start,
    _i1bb5k1r.CalendarEventCivil? endDate,
    DateTime? startUtc,
    DateTime? endUtc,
    _io4uvjqi.CalendarEventOccurrenceContent? content,
    _io4uvjqi.CalendarEventOccurrenceContent? contentOverrides,
    List<_iz0iq46x.CalendarEventFutureContentAnchor>? futureContentAnchors,
  }) : super._(
         originalStart: originalStart,
         start: start,
         endDate: endDate,
         startUtc: startUtc,
         endUtc: endUtc,
         content: content,
         contentOverrides: contentOverrides,
         futureContentAnchors: futureContentAnchors,
       );

  /// Returns a shallow copy of this [CalendarEventOccurrence]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarEventOccurrence copyWith({
    _i1bb5k1r.CalendarEventCivil? originalStart,
    _i1bb5k1r.CalendarEventCivil? start,
    _i1bb5k1r.CalendarEventCivil? endDate =
        const _UndefinedCalendarEventOccurrence$endDate(),
    DateTime? startUtc = const _is.$UndefinedDateTime(),
    DateTime? endUtc = const _is.$UndefinedDateTime(),
    _io4uvjqi.CalendarEventOccurrenceContent? content =
        const _UndefinedCalendarEventOccurrence$content(),
    _io4uvjqi.CalendarEventOccurrenceContent? contentOverrides =
        const _UndefinedCalendarEventOccurrence$content(),
    List<_iz0iq46x.CalendarEventFutureContentAnchor>? futureContentAnchors =
        const _is.$UndefinedList<_iz0iq46x.CalendarEventFutureContentAnchor>(),
  }) {
    return CalendarEventOccurrence(
      originalStart: originalStart ?? this.originalStart.copyWith(),
      start: start ?? this.start.copyWith(),
      endDate: endDate is _is.UndefinedSentinel
          ? this.endDate?.copyWith()
          : endDate,
      startUtc: startUtc is _is.UndefinedSentinel ? this.startUtc : startUtc,
      endUtc: endUtc is _is.UndefinedSentinel ? this.endUtc : endUtc,
      content: content is _is.UndefinedSentinel
          ? this.content?.copyWith()
          : content,
      contentOverrides: contentOverrides is _is.UndefinedSentinel
          ? this.contentOverrides?.copyWith()
          : contentOverrides,
      futureContentAnchors: futureContentAnchors is _is.UndefinedSentinel
          ? this.futureContentAnchors?.map((e0) => e0.copyWith()).toList()
          : futureContentAnchors,
    );
  }
}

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

import 'calendar_event_timing.dart' as _ieswiaty;

@_isc.immutable
abstract class CalendarInvitationAddView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  const CalendarInvitationAddView._({
    required this.noticeId,
    required this.invitationId,
    required this.linkId,
    required this.eventId,
    this.summary,
    required this.organizer,
    required this.sourceDigest,
    required this.original,
    required this.sequence,
    required this.stamp,
    required this.receivedAt,
    this.resolvedAt,
    required this.applied,
    required this.canApply,
    required this.eventRevision,
    required this.calendarRevision,
    required this.applicationRevision,
    required this.invitationRevision,
  });

  const factory CalendarInvitationAddView({
    required _isc.UuidValue noticeId,
    required _isc.UuidValue invitationId,
    required _isc.UuidValue linkId,
    required _isc.UuidValue eventId,
    String? summary,
    required String organizer,
    required String sourceDigest,
    required _ieswiaty.CalendarEventTiming original,
    required int sequence,
    required DateTime stamp,
    required DateTime receivedAt,
    DateTime? resolvedAt,
    required bool applied,
    required bool canApply,
    required int eventRevision,
    required int calendarRevision,
    required int applicationRevision,
    required int invitationRevision,
  }) = _CalendarInvitationAddViewImpl;

  factory CalendarInvitationAddView.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarInvitationAddView(
      noticeId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['noticeId'],
      ),
      invitationId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['invitationId'],
      ),
      linkId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['linkId']),
      eventId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['eventId'],
      ),
      summary: jsonSerialization['summary'] as String?,
      organizer: jsonSerialization['organizer'] as String,
      sourceDigest: jsonSerialization['sourceDigest'] as String,
      original: _ie4a1wrz.Protocol().deserialize<_ieswiaty.CalendarEventTiming>(
        jsonSerialization['original'],
      ),
      sequence: jsonSerialization['sequence'] as int,
      stamp: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['stamp']),
      receivedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['receivedAt'],
      ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['resolvedAt'],
            ),
      applied: _isc.BoolJsonExtension.fromJson(jsonSerialization['applied']),
      canApply: _isc.BoolJsonExtension.fromJson(jsonSerialization['canApply']),
      eventRevision: jsonSerialization['eventRevision'] as int,
      calendarRevision: jsonSerialization['calendarRevision'] as int,
      applicationRevision: jsonSerialization['applicationRevision'] as int,
      invitationRevision: jsonSerialization['invitationRevision'] as int,
    );
  }

  final _isc.UuidValue noticeId;

  final _isc.UuidValue invitationId;

  final _isc.UuidValue linkId;

  final _isc.UuidValue eventId;

  final String? summary;

  final String organizer;

  final String sourceDigest;

  final _ieswiaty.CalendarEventTiming original;

  final int sequence;

  final DateTime stamp;

  final DateTime receivedAt;

  final DateTime? resolvedAt;

  final bool applied;

  final bool canApply;

  final int eventRevision;

  final int calendarRevision;

  final int applicationRevision;

  final int invitationRevision;

  /// Returns a shallow copy of this [CalendarInvitationAddView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarInvitationAddView copyWith({
    _isc.UuidValue? noticeId,
    _isc.UuidValue? invitationId,
    _isc.UuidValue? linkId,
    _isc.UuidValue? eventId,
    String? summary,
    String? organizer,
    String? sourceDigest,
    _ieswiaty.CalendarEventTiming? original,
    int? sequence,
    DateTime? stamp,
    DateTime? receivedAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
    bool? applied,
    bool? canApply,
    int? eventRevision,
    int? calendarRevision,
    int? applicationRevision,
    int? invitationRevision,
  });
  @override
  bool operator ==(Object other) {
    return identical(
          other,
          this,
        ) ||
        other.runtimeType == runtimeType &&
            other is CalendarInvitationAddView &&
            (identical(
                  other.noticeId,
                  noticeId,
                ) ||
                other.noticeId == noticeId) &&
            (identical(
                  other.invitationId,
                  invitationId,
                ) ||
                other.invitationId == invitationId) &&
            (identical(
                  other.linkId,
                  linkId,
                ) ||
                other.linkId == linkId) &&
            (identical(
                  other.eventId,
                  eventId,
                ) ||
                other.eventId == eventId) &&
            (identical(
                  other.summary,
                  summary,
                ) ||
                other.summary == summary) &&
            (identical(
                  other.organizer,
                  organizer,
                ) ||
                other.organizer == organizer) &&
            (identical(
                  other.sourceDigest,
                  sourceDigest,
                ) ||
                other.sourceDigest == sourceDigest) &&
            (identical(
                  other.original,
                  original,
                ) ||
                other.original == original) &&
            (identical(
                  other.sequence,
                  sequence,
                ) ||
                other.sequence == sequence) &&
            (identical(
                  other.stamp,
                  stamp,
                ) ||
                other.stamp == stamp) &&
            (identical(
                  other.receivedAt,
                  receivedAt,
                ) ||
                other.receivedAt == receivedAt) &&
            (identical(
                  other.resolvedAt,
                  resolvedAt,
                ) ||
                other.resolvedAt == resolvedAt) &&
            (identical(
                  other.applied,
                  applied,
                ) ||
                other.applied == applied) &&
            (identical(
                  other.canApply,
                  canApply,
                ) ||
                other.canApply == canApply) &&
            (identical(
                  other.eventRevision,
                  eventRevision,
                ) ||
                other.eventRevision == eventRevision) &&
            (identical(
                  other.calendarRevision,
                  calendarRevision,
                ) ||
                other.calendarRevision == calendarRevision) &&
            (identical(
                  other.applicationRevision,
                  applicationRevision,
                ) ||
                other.applicationRevision == applicationRevision) &&
            (identical(
                  other.invitationRevision,
                  invitationRevision,
                ) ||
                other.invitationRevision == invitationRevision);
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      noticeId,
      invitationId,
      linkId,
      eventId,
      summary,
      organizer,
      sourceDigest,
      original,
      sequence,
      stamp,
      receivedAt,
      resolvedAt,
      applied,
      canApply,
      eventRevision,
      calendarRevision,
      applicationRevision,
      invitationRevision,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarInvitationAddView',
      'noticeId': noticeId.toJson(),
      'invitationId': invitationId.toJson(),
      'linkId': linkId.toJson(),
      'eventId': eventId.toJson(),
      if (summary != null) 'summary': summary,
      'organizer': organizer,
      'sourceDigest': sourceDigest,
      'original': original.toJson(),
      'sequence': sequence,
      'stamp': stamp.toJson(),
      'receivedAt': receivedAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      'applied': applied,
      'canApply': canApply,
      'eventRevision': eventRevision,
      'calendarRevision': calendarRevision,
      'applicationRevision': applicationRevision,
      'invitationRevision': invitationRevision,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarInvitationAddView',
      'noticeId': noticeId.toJson(),
      'invitationId': invitationId.toJson(),
      'linkId': linkId.toJson(),
      'eventId': eventId.toJson(),
      if (summary != null) 'summary': summary,
      'organizer': organizer,
      'sourceDigest': sourceDigest,
      'original': original.toJsonForProtocol(),
      'sequence': sequence,
      'stamp': stamp.toJson(),
      'receivedAt': receivedAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      'applied': applied,
      'canApply': canApply,
      'eventRevision': eventRevision,
      'calendarRevision': calendarRevision,
      'applicationRevision': applicationRevision,
      'invitationRevision': invitationRevision,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CalendarInvitationAddViewImpl extends CalendarInvitationAddView {
  const _CalendarInvitationAddViewImpl({
    required _isc.UuidValue noticeId,
    required _isc.UuidValue invitationId,
    required _isc.UuidValue linkId,
    required _isc.UuidValue eventId,
    String? summary,
    required String organizer,
    required String sourceDigest,
    required _ieswiaty.CalendarEventTiming original,
    required int sequence,
    required DateTime stamp,
    required DateTime receivedAt,
    DateTime? resolvedAt,
    required bool applied,
    required bool canApply,
    required int eventRevision,
    required int calendarRevision,
    required int applicationRevision,
    required int invitationRevision,
  }) : super._(
         noticeId: noticeId,
         invitationId: invitationId,
         linkId: linkId,
         eventId: eventId,
         summary: summary,
         organizer: organizer,
         sourceDigest: sourceDigest,
         original: original,
         sequence: sequence,
         stamp: stamp,
         receivedAt: receivedAt,
         resolvedAt: resolvedAt,
         applied: applied,
         canApply: canApply,
         eventRevision: eventRevision,
         calendarRevision: calendarRevision,
         applicationRevision: applicationRevision,
         invitationRevision: invitationRevision,
       );

  /// Returns a shallow copy of this [CalendarInvitationAddView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarInvitationAddView copyWith({
    _isc.UuidValue? noticeId,
    _isc.UuidValue? invitationId,
    _isc.UuidValue? linkId,
    _isc.UuidValue? eventId,
    Object? summary = _Undefined,
    String? organizer,
    String? sourceDigest,
    _ieswiaty.CalendarEventTiming? original,
    int? sequence,
    DateTime? stamp,
    DateTime? receivedAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
    bool? applied,
    bool? canApply,
    int? eventRevision,
    int? calendarRevision,
    int? applicationRevision,
    int? invitationRevision,
  }) {
    return CalendarInvitationAddView(
      noticeId: noticeId ?? this.noticeId,
      invitationId: invitationId ?? this.invitationId,
      linkId: linkId ?? this.linkId,
      eventId: eventId ?? this.eventId,
      summary: summary is String? ? summary : this.summary,
      organizer: organizer ?? this.organizer,
      sourceDigest: sourceDigest ?? this.sourceDigest,
      original: original ?? this.original.copyWith(),
      sequence: sequence ?? this.sequence,
      stamp: stamp ?? this.stamp,
      receivedAt: receivedAt ?? this.receivedAt,
      resolvedAt: resolvedAt is _isc.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
      applied: applied ?? this.applied,
      canApply: canApply ?? this.canApply,
      eventRevision: eventRevision ?? this.eventRevision,
      calendarRevision: calendarRevision ?? this.calendarRevision,
      applicationRevision: applicationRevision ?? this.applicationRevision,
      invitationRevision: invitationRevision ?? this.invitationRevision,
    );
  }
}

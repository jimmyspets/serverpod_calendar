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

import 'calendar_invitation_suffix_response_target.dart' as _i3lxyy4g;

abstract class CalendarInvitationSuffixResponsePreview
    implements _is.SerializableModel, _is.ProtocolSerialization {
  CalendarInvitationSuffixResponsePreview._({
    required this.invitationId,
    required this.invitationRevision,
    required this.sourceId,
    this.evidenceId,
    this.evidenceRevision,
    required this.evidenceDigest,
    required this.targets,
  });

  factory CalendarInvitationSuffixResponsePreview({
    required _is.UuidValue invitationId,
    required int invitationRevision,
    required _is.UuidValue sourceId,
    _is.UuidValue? evidenceId,
    int? evidenceRevision,
    required String evidenceDigest,
    required List<_i3lxyy4g.CalendarInvitationSuffixResponseTarget> targets,
  }) = _CalendarInvitationSuffixResponsePreviewImpl;

  factory CalendarInvitationSuffixResponsePreview.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarInvitationSuffixResponsePreview(
      invitationId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['invitationId'],
      ),
      invitationRevision: jsonSerialization['invitationRevision'] as int,
      sourceId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['sourceId'],
      ),
      evidenceId: jsonSerialization['evidenceId'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['evidenceId'],
            ),
      evidenceRevision: jsonSerialization['evidenceRevision'] as int?,
      evidenceDigest: jsonSerialization['evidenceDigest'] as String,
      targets: _ix00hwbf.Protocol()
          .deserialize<List<_i3lxyy4g.CalendarInvitationSuffixResponseTarget>>(
            jsonSerialization['targets'],
          ),
    );
  }

  _is.UuidValue invitationId;

  int invitationRevision;

  _is.UuidValue sourceId;

  _is.UuidValue? evidenceId;

  int? evidenceRevision;

  String evidenceDigest;

  List<_i3lxyy4g.CalendarInvitationSuffixResponseTarget> targets;

  /// Returns a shallow copy of this [CalendarInvitationSuffixResponsePreview]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CalendarInvitationSuffixResponsePreview copyWith({
    _is.UuidValue? invitationId,
    int? invitationRevision,
    _is.UuidValue? sourceId,
    _is.UuidValue? evidenceId = const _is.$UndefinedUuidValue(),
    int? evidenceRevision,
    String? evidenceDigest,
    List<_i3lxyy4g.CalendarInvitationSuffixResponseTarget>? targets,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__':
          'serverpod_calendar.CalendarInvitationSuffixResponsePreview',
      'invitationId': invitationId.toJson(),
      'invitationRevision': invitationRevision,
      'sourceId': sourceId.toJson(),
      if (evidenceId != null) 'evidenceId': evidenceId?.toJson(),
      if (evidenceRevision != null) 'evidenceRevision': evidenceRevision,
      'evidenceDigest': evidenceDigest,
      'targets': targets.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__':
          'serverpod_calendar.CalendarInvitationSuffixResponsePreview',
      'invitationId': invitationId.toJson(),
      'invitationRevision': invitationRevision,
      'sourceId': sourceId.toJson(),
      if (evidenceId != null) 'evidenceId': evidenceId?.toJson(),
      if (evidenceRevision != null) 'evidenceRevision': evidenceRevision,
      'evidenceDigest': evidenceDigest,
      'targets': targets.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CalendarInvitationSuffixResponsePreviewImpl
    extends CalendarInvitationSuffixResponsePreview {
  _CalendarInvitationSuffixResponsePreviewImpl({
    required _is.UuidValue invitationId,
    required int invitationRevision,
    required _is.UuidValue sourceId,
    _is.UuidValue? evidenceId,
    int? evidenceRevision,
    required String evidenceDigest,
    required List<_i3lxyy4g.CalendarInvitationSuffixResponseTarget> targets,
  }) : super._(
         invitationId: invitationId,
         invitationRevision: invitationRevision,
         sourceId: sourceId,
         evidenceId: evidenceId,
         evidenceRevision: evidenceRevision,
         evidenceDigest: evidenceDigest,
         targets: targets,
       );

  /// Returns a shallow copy of this [CalendarInvitationSuffixResponsePreview]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CalendarInvitationSuffixResponsePreview copyWith({
    _is.UuidValue? invitationId,
    int? invitationRevision,
    _is.UuidValue? sourceId,
    _is.UuidValue? evidenceId = const _is.$UndefinedUuidValue(),
    Object? evidenceRevision = _Undefined,
    String? evidenceDigest,
    List<_i3lxyy4g.CalendarInvitationSuffixResponseTarget>? targets,
  }) {
    return CalendarInvitationSuffixResponsePreview(
      invitationId: invitationId ?? this.invitationId,
      invitationRevision: invitationRevision ?? this.invitationRevision,
      sourceId: sourceId ?? this.sourceId,
      evidenceId: evidenceId is _is.UndefinedSentinel
          ? this.evidenceId
          : evidenceId,
      evidenceRevision: evidenceRevision is int?
          ? evidenceRevision
          : this.evidenceRevision,
      evidenceDigest: evidenceDigest ?? this.evidenceDigest,
      targets: targets ?? this.targets.map((e0) => e0.copyWith()).toList(),
    );
  }
}

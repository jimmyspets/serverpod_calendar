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

import 'calendar_invitation_bundle_component_version.dart' as _iu3tvjvj;
import 'calendar_invitation_response_view.dart' as _irmbkh1p;

abstract class CalendarInvitationSuffixResponseTarget
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CalendarInvitationSuffixResponseTarget._({
    required this.current,
    required this.version,
  });

  factory CalendarInvitationSuffixResponseTarget({
    required _irmbkh1p.CalendarInvitationResponseView current,
    required _iu3tvjvj.CalendarInvitationBundleComponentVersion version,
  }) = _CalendarInvitationSuffixResponseTargetImpl;

  factory CalendarInvitationSuffixResponseTarget.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarInvitationSuffixResponseTarget(
      current: _ie4a1wrz.Protocol()
          .deserialize<_irmbkh1p.CalendarInvitationResponseView>(
            jsonSerialization['current'],
          ),
      version: _ie4a1wrz.Protocol()
          .deserialize<_iu3tvjvj.CalendarInvitationBundleComponentVersion>(
            jsonSerialization['version'],
          ),
    );
  }

  _irmbkh1p.CalendarInvitationResponseView current;

  _iu3tvjvj.CalendarInvitationBundleComponentVersion version;

  /// Returns a shallow copy of this [CalendarInvitationSuffixResponseTarget]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarInvitationSuffixResponseTarget copyWith({
    _irmbkh1p.CalendarInvitationResponseView? current,
    _iu3tvjvj.CalendarInvitationBundleComponentVersion? version,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__':
          'serverpod_calendar.CalendarInvitationSuffixResponseTarget',
      'current': current.toJson(),
      'version': version.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__':
          'serverpod_calendar.CalendarInvitationSuffixResponseTarget',
      'current': current.toJsonForProtocol(),
      'version': version.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CalendarInvitationSuffixResponseTargetImpl
    extends CalendarInvitationSuffixResponseTarget {
  _CalendarInvitationSuffixResponseTargetImpl({
    required _irmbkh1p.CalendarInvitationResponseView current,
    required _iu3tvjvj.CalendarInvitationBundleComponentVersion version,
  }) : super._(
         current: current,
         version: version,
       );

  /// Returns a shallow copy of this [CalendarInvitationSuffixResponseTarget]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarInvitationSuffixResponseTarget copyWith({
    _irmbkh1p.CalendarInvitationResponseView? current,
    _iu3tvjvj.CalendarInvitationBundleComponentVersion? version,
  }) {
    return CalendarInvitationSuffixResponseTarget(
      current: current ?? this.current.copyWith(),
      version: version ?? this.version.copyWith(),
    );
  }
}

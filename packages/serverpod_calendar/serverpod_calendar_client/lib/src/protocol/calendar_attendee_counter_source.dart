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

abstract class CalendarAttendeeCounterSource
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CalendarAttendeeCounterSource._({
    required this.proposal,
    this.decline,
  });

  factory CalendarAttendeeCounterSource({
    required String proposal,
    String? decline,
  }) = _CalendarAttendeeCounterSourceImpl;

  factory CalendarAttendeeCounterSource.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarAttendeeCounterSource(
      proposal: jsonSerialization['proposal'] as String,
      decline: jsonSerialization['decline'] as String?,
    );
  }

  String proposal;

  String? decline;

  /// Returns a shallow copy of this [CalendarAttendeeCounterSource]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarAttendeeCounterSource copyWith({
    String? proposal,
    String? decline,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarAttendeeCounterSource',
      'proposal': proposal,
      if (decline != null) 'decline': decline,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarAttendeeCounterSource',
      'proposal': proposal,
      if (decline != null) 'decline': decline,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CalendarAttendeeCounterSourceImpl extends CalendarAttendeeCounterSource {
  _CalendarAttendeeCounterSourceImpl({
    required String proposal,
    String? decline,
  }) : super._(
         proposal: proposal,
         decline: decline,
       );

  /// Returns a shallow copy of this [CalendarAttendeeCounterSource]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarAttendeeCounterSource copyWith({
    String? proposal,
    Object? decline = _Undefined,
  }) {
    return CalendarAttendeeCounterSource(
      proposal: proposal ?? this.proposal,
      decline: decline is String? ? decline : this.decline,
    );
  }
}

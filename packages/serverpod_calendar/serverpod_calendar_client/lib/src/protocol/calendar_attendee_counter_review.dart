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

import 'calendar_attendee_counter_view.dart' as _ig0y3sua;

abstract class CalendarAttendeeCounterReview
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CalendarAttendeeCounterReview._({
    required this.canPropose,
    required this.proposals,
  });

  factory CalendarAttendeeCounterReview({
    required bool canPropose,
    required List<_ig0y3sua.CalendarAttendeeCounterView> proposals,
  }) = _CalendarAttendeeCounterReviewImpl;

  factory CalendarAttendeeCounterReview.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return CalendarAttendeeCounterReview(
      canPropose: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['canPropose'],
      ),
      proposals: _ie4a1wrz.Protocol()
          .deserialize<List<_ig0y3sua.CalendarAttendeeCounterView>>(
            jsonSerialization['proposals'],
          ),
    );
  }

  bool canPropose;

  List<_ig0y3sua.CalendarAttendeeCounterView> proposals;

  /// Returns a shallow copy of this [CalendarAttendeeCounterReview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CalendarAttendeeCounterReview copyWith({
    bool? canPropose,
    List<_ig0y3sua.CalendarAttendeeCounterView>? proposals,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'serverpod_calendar.CalendarAttendeeCounterReview',
      'canPropose': canPropose,
      'proposals': proposals.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'serverpod_calendar.CalendarAttendeeCounterReview',
      'canPropose': canPropose,
      'proposals': proposals.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CalendarAttendeeCounterReviewImpl extends CalendarAttendeeCounterReview {
  _CalendarAttendeeCounterReviewImpl({
    required bool canPropose,
    required List<_ig0y3sua.CalendarAttendeeCounterView> proposals,
  }) : super._(
         canPropose: canPropose,
         proposals: proposals,
       );

  /// Returns a shallow copy of this [CalendarAttendeeCounterReview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CalendarAttendeeCounterReview copyWith({
    bool? canPropose,
    List<_ig0y3sua.CalendarAttendeeCounterView>? proposals,
  }) {
    return CalendarAttendeeCounterReview(
      canPropose: canPropose ?? this.canPropose,
      proposals:
          proposals ?? this.proposals.map((e0) => e0.copyWith()).toList(),
    );
  }
}

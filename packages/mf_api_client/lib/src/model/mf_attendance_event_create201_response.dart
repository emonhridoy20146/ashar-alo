//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_attendance_event.dart';
import 'package:mf_api_client/src/model/mf_attendance_day.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_attendance_event_create201_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfAttendanceEventCreate201Response {
  /// Returns a new [MfAttendanceEventCreate201Response] instance.
  MfAttendanceEventCreate201Response({

    required  this.event,

     this.day,
  });

  @JsonKey(
    
    name: r'event',
    required: true,
    includeIfNull: false,
  )


  final MfAttendanceEvent event;



  @JsonKey(
    
    name: r'day',
    required: false,
    includeIfNull: false,
  )


  final MfAttendanceDay? day;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfAttendanceEventCreate201Response &&
      other.event == event &&
      other.day == day;

    @override
    int get hashCode =>
        event.hashCode +
        day.hashCode;

  factory MfAttendanceEventCreate201Response.fromJson(Map<String, dynamic> json) => _$MfAttendanceEventCreate201ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfAttendanceEventCreate201ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


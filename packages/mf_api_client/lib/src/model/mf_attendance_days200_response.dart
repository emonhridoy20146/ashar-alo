//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_attendance_days200_response_summary.dart';
import 'package:mf_api_client/src/model/mf_attendance_day.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_attendance_days200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfAttendanceDays200Response {
  /// Returns a new [MfAttendanceDays200Response] instance.
  MfAttendanceDays200Response({

    required  this.items,

     this.summary,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfAttendanceDay> items;



  @JsonKey(
    
    name: r'summary',
    required: false,
    includeIfNull: false,
  )


  final MfAttendanceDays200ResponseSummary? summary;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfAttendanceDays200Response &&
      other.items == items &&
      other.summary == summary;

    @override
    int get hashCode =>
        items.hashCode +
        summary.hashCode;

  factory MfAttendanceDays200Response.fromJson(Map<String, dynamic> json) => _$MfAttendanceDays200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfAttendanceDays200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


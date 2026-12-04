//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_attendance_day.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_attendance_month200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfAttendanceMonth200Response {
  /// Returns a new [MfAttendanceMonth200Response] instance.
  MfAttendanceMonth200Response({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfAttendanceDay> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfAttendanceMonth200Response &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory MfAttendanceMonth200Response.fromJson(Map<String, dynamic> json) => _$MfAttendanceMonth200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfAttendanceMonth200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


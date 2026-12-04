//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_attendance_event.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_attendance_events200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfAttendanceEvents200Response {
  /// Returns a new [MfAttendanceEvents200Response] instance.
  MfAttendanceEvents200Response({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfAttendanceEvent> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfAttendanceEvents200Response &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory MfAttendanceEvents200Response.fromJson(Map<String, dynamic> json) => _$MfAttendanceEvents200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfAttendanceEvents200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


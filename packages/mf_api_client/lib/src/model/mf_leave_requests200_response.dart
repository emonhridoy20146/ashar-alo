//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_leave_request.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_leave_requests200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLeaveRequests200Response {
  /// Returns a new [MfLeaveRequests200Response] instance.
  MfLeaveRequests200Response({

    required  this.items,

     this.counts,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfLeaveRequest> items;



  @JsonKey(
    
    name: r'counts',
    required: false,
    includeIfNull: false,
  )


  final Map<String, int>? counts;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLeaveRequests200Response &&
      other.items == items &&
      other.counts == counts;

    @override
    int get hashCode =>
        items.hashCode +
        counts.hashCode;

  factory MfLeaveRequests200Response.fromJson(Map<String, dynamic> json) => _$MfLeaveRequests200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfLeaveRequests200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


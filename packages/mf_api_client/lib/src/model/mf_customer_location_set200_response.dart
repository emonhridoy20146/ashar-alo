//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_point.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_customer_location_set200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCustomerLocationSet200Response {
  /// Returns a new [MfCustomerLocationSet200Response] instance.
  MfCustomerLocationSet200Response({

    required  this.location,
  });

  @JsonKey(
    
    name: r'location',
    required: true,
    includeIfNull: false,
  )


  final MfPoint location;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCustomerLocationSet200Response &&
      other.location == location;

    @override
    int get hashCode =>
        location.hashCode;

  factory MfCustomerLocationSet200Response.fromJson(Map<String, dynamic> json) => _$MfCustomerLocationSet200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfCustomerLocationSet200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


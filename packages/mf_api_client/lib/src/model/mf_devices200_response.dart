//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_device.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_devices200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfDevices200Response {
  /// Returns a new [MfDevices200Response] instance.
  MfDevices200Response({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfDevice> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfDevices200Response &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory MfDevices200Response.fromJson(Map<String, dynamic> json) => _$MfDevices200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfDevices200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


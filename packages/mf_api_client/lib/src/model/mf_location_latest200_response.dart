//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_location_latest200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLocationLatest200Response {
  /// Returns a new [MfLocationLatest200Response] instance.
  MfLocationLatest200Response({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<Map<String, Object>> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLocationLatest200Response &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory MfLocationLatest200Response.fromJson(Map<String, dynamic> json) => _$MfLocationLatest200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfLocationLatest200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


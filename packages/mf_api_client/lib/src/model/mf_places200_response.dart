//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_place.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_places200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPlaces200Response {
  /// Returns a new [MfPlaces200Response] instance.
  MfPlaces200Response({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfPlace> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPlaces200Response &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory MfPlaces200Response.fromJson(Map<String, dynamic> json) => _$MfPlaces200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfPlaces200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


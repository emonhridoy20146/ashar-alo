//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_point.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPoint {
  /// Returns a new [MfPoint] instance.
  MfPoint({

    required  this.lat,

    required  this.lng,
  });

  @JsonKey(
    
    name: r'lat',
    required: true,
    includeIfNull: false,
  )


  final num lat;



  @JsonKey(
    
    name: r'lng',
    required: true,
    includeIfNull: false,
  )


  final num lng;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPoint &&
      other.lat == lat &&
      other.lng == lng;

    @override
    int get hashCode =>
        lat.hashCode +
        lng.hashCode;

  factory MfPoint.fromJson(Map<String, dynamic> json) => _$MfPointFromJson(json);

  Map<String, dynamic> toJson() => _$MfPointToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


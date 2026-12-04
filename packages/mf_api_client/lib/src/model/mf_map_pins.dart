//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_map_pins_pins_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_map_pins.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfMapPins {
  /// Returns a new [MfMapPins] instance.
  MfMapPins({

    required  this.pins,

     this.clusters,
  });

  @JsonKey(
    
    name: r'pins',
    required: true,
    includeIfNull: false,
  )


  final List<MfMapPinsPinsInner> pins;



  @JsonKey(
    
    name: r'clusters',
    required: false,
    includeIfNull: false,
  )


  final List<Map<String, Object>>? clusters;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfMapPins &&
      other.pins == pins &&
      other.clusters == clusters;

    @override
    int get hashCode =>
        pins.hashCode +
        clusters.hashCode;

  factory MfMapPins.fromJson(Map<String, dynamic> json) => _$MfMapPinsFromJson(json);

  Map<String, dynamic> toJson() => _$MfMapPinsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


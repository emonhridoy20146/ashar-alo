//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_geo_fix.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfGeoFix {
  /// Returns a new [MfGeoFix] instance.
  MfGeoFix({

    required  this.lat,

    required  this.lng,

    required  this.accuracyM,

    required  this.mock,

    required  this.at,

     this.provider,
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



  @JsonKey(
    
    name: r'accuracyM',
    required: true,
    includeIfNull: false,
  )


  final num accuracyM;



  @JsonKey(
    
    name: r'mock',
    required: true,
    includeIfNull: false,
  )


  final bool mock;



  @JsonKey(
    
    name: r'at',
    required: true,
    includeIfNull: false,
  )


  final DateTime at;



  @JsonKey(
    
    name: r'provider',
    required: false,
    includeIfNull: false,
  )


  final MfGeoFixProviderEnum? provider;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfGeoFix &&
      other.lat == lat &&
      other.lng == lng &&
      other.accuracyM == accuracyM &&
      other.mock == mock &&
      other.at == at &&
      other.provider == provider;

    @override
    int get hashCode =>
        lat.hashCode +
        lng.hashCode +
        accuracyM.hashCode +
        mock.hashCode +
        at.hashCode +
        provider.hashCode;

  factory MfGeoFix.fromJson(Map<String, dynamic> json) => _$MfGeoFixFromJson(json);

  Map<String, dynamic> toJson() => _$MfGeoFixToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfGeoFixProviderEnum {
@JsonValue(r'gps')
gps(r'gps'),
@JsonValue(r'network')
network(r'network'),
@JsonValue(r'fused')
fused(r'fused');

const MfGeoFixProviderEnum(this.value);

final String value;

@override
String toString() => value;
}



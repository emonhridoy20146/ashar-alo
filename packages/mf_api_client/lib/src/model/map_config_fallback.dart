//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'map_config_fallback.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MapConfigFallback {
  /// Returns a new [MapConfigFallback] instance.
  MapConfigFallback({

    required  this.provider,

    required  this.tileUrl,

    required  this.styleUrl,

    required  this.attribution,

    required  this.minZoom,

    required  this.maxZoom,
  });

  @JsonKey(
    
    name: r'provider',
    required: true,
    includeIfNull: false,
  )


  final MapConfigFallbackProviderEnum provider;



  @JsonKey(
    
    name: r'tileUrl',
    required: true,
    includeIfNull: false,
  )


  final String tileUrl;



  @JsonKey(
    
    name: r'styleUrl',
    required: true,
    includeIfNull: true,
  )


  final Object? styleUrl;



  @JsonKey(
    
    name: r'attribution',
    required: true,
    includeIfNull: false,
  )


  final String attribution;



  @JsonKey(
    
    name: r'minZoom',
    required: true,
    includeIfNull: false,
  )


  final int minZoom;



  @JsonKey(
    
    name: r'maxZoom',
    required: true,
    includeIfNull: false,
  )


  final int maxZoom;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MapConfigFallback &&
      other.provider == provider &&
      other.tileUrl == tileUrl &&
      other.styleUrl == styleUrl &&
      other.attribution == attribution &&
      other.minZoom == minZoom &&
      other.maxZoom == maxZoom;

    @override
    int get hashCode =>
        provider.hashCode +
        tileUrl.hashCode +
        (styleUrl == null ? 0 : styleUrl.hashCode) +
        attribution.hashCode +
        minZoom.hashCode +
        maxZoom.hashCode;

  factory MapConfigFallback.fromJson(Map<String, dynamic> json) => _$MapConfigFallbackFromJson(json);

  Map<String, dynamic> toJson() => _$MapConfigFallbackToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MapConfigFallbackProviderEnum {
@JsonValue(r'osm')
osm(r'osm');

const MapConfigFallbackProviderEnum(this.value);

final String value;

@override
String toString() => value;
}



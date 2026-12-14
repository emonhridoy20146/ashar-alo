//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/map_provider_id.dart';
import 'package:mf_api_client/src/model/map_config_fallback.dart';
import 'package:mf_api_client/src/model/map_config_offline.dart';
import 'package:json_annotation/json_annotation.dart';

part 'map_config.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MapConfig {
  /// Returns a new [MapConfig] instance.
  MapConfig({

    required  this.client,

    required  this.configuredProvider,

    required  this.provider,

    required  this.tileUrl,

    required  this.styleUrl,

    required  this.attribution,

    required  this.minZoom,

    required  this.maxZoom,

    required  this.problem,

    required  this.offline,

    required  this.fallback,
  });

  @JsonKey(
    
    name: r'client',
    required: true,
    includeIfNull: false,
  )


  final MapConfigClientEnum client;



  @JsonKey(
    
    name: r'configuredProvider',
    required: true,
    includeIfNull: false,
  )


  final MapProviderId configuredProvider;



  @JsonKey(
    
    name: r'provider',
    required: true,
    includeIfNull: false,
  )


  final MapProviderId provider;



      /// Raster template with {z} {x} {y}; the key, if any, is already in it
  @JsonKey(
    
    name: r'tileUrl',
    required: true,
    includeIfNull: true,
  )


  final String? tileUrl;



      /// Vector style (MapLibre / Mapbox GL)
  @JsonKey(
    
    name: r'styleUrl',
    required: true,
    includeIfNull: true,
  )


  final String? styleUrl;



      /// Must be shown on the map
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



  @JsonKey(
    
    name: r'problem',
    required: true,
    includeIfNull: true,
  )


  final MapConfigProblemEnum? problem;



  @JsonKey(
    
    name: r'offline',
    required: true,
    includeIfNull: false,
  )


  final MapConfigOffline offline;



  @JsonKey(
    
    name: r'fallback',
    required: true,
    includeIfNull: false,
  )


  final MapConfigFallback fallback;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MapConfig &&
      other.client == client &&
      other.configuredProvider == configuredProvider &&
      other.provider == provider &&
      other.tileUrl == tileUrl &&
      other.styleUrl == styleUrl &&
      other.attribution == attribution &&
      other.minZoom == minZoom &&
      other.maxZoom == maxZoom &&
      other.problem == problem &&
      other.offline == offline &&
      other.fallback == fallback;

    @override
    int get hashCode =>
        client.hashCode +
        configuredProvider.hashCode +
        provider.hashCode +
        (tileUrl == null ? 0 : tileUrl.hashCode) +
        (styleUrl == null ? 0 : styleUrl.hashCode) +
        attribution.hashCode +
        minZoom.hashCode +
        maxZoom.hashCode +
        (problem == null ? 0 : problem.hashCode) +
        offline.hashCode +
        fallback.hashCode;

  factory MapConfig.fromJson(Map<String, dynamic> json) => _$MapConfigFromJson(json);

  Map<String, dynamic> toJson() => _$MapConfigToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MapConfigClientEnum {
@JsonValue(r'web')
web(r'web'),
@JsonValue(r'app')
app(r'app');

const MapConfigClientEnum(this.value);

final String value;

@override
String toString() => value;
}



enum MapConfigProblemEnum {
@JsonValue(r'KEY_MISSING')
KEY_MISSING(r'KEY_MISSING'),
@JsonValue(r'PROVIDER_UNAVAILABLE')
PROVIDER_UNAVAILABLE(r'PROVIDER_UNAVAILABLE');

const MapConfigProblemEnum(this.value);

final String value;

@override
String toString() => value;
}



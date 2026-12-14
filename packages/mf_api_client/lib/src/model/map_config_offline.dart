//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/i18n_text.dart';
import 'package:json_annotation/json_annotation.dart';

part 'map_config_offline.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MapConfigOffline {
  /// Returns a new [MapConfigOffline] instance.
  MapConfigOffline({

    required  this.allowed,

    required  this.maxAreaKm2,

    required  this.maxZoom,

     this.downloadUrl,

     this.maxTiles,

     this.maxRequestsPerSecond,

     this.refreshDays,

     this.termsNote,
  });

  @JsonKey(
    
    name: r'allowed',
    required: true,
    includeIfNull: false,
  )


  final bool allowed;



  @JsonKey(
    
    name: r'maxAreaKm2',
    required: true,
    includeIfNull: false,
  )


  final int maxAreaKm2;



  @JsonKey(
    
    name: r'maxZoom',
    required: true,
    includeIfNull: false,
  )


  final int maxZoom;



      /// Added in 1.101.0. The only URL that may be saved in bulk (the raster tile template, {z}/{x}/{y}); null when saving is not allowed or the provider has no raster tiles
  @JsonKey(
    
    name: r'downloadUrl',
    required: false,
    includeIfNull: false,
  )


  final String? downloadUrl;



      /// Added in 1.101.0. Most tiles one saved area may hold (owner setting map.offline.maxTiles, default 20000)
  @JsonKey(
    
    name: r'maxTiles',
    required: false,
    includeIfNull: false,
  )


  final int? maxTiles;



      /// Added in 1.101.0. Download rate limit while saving (default 2)
  @JsonKey(
    
    name: r'maxRequestsPerSecond',
    required: false,
    includeIfNull: false,
  )


  final int? maxRequestsPerSecond;



      /// Added in 1.101.0. Re-download (or drop) a saved area older than this (default 30)
  @JsonKey(
    
    name: r'refreshDays',
    required: false,
    includeIfNull: false,
  )


  final int? refreshDays;



      /// Added in 1.101.0. A short note on the drawn provider's terms for offline use
  @JsonKey(
    
    name: r'termsNote',
    required: false,
    includeIfNull: false,
  )


  final I18nText? termsNote;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MapConfigOffline &&
      other.allowed == allowed &&
      other.maxAreaKm2 == maxAreaKm2 &&
      other.maxZoom == maxZoom &&
      other.downloadUrl == downloadUrl &&
      other.maxTiles == maxTiles &&
      other.maxRequestsPerSecond == maxRequestsPerSecond &&
      other.refreshDays == refreshDays &&
      other.termsNote == termsNote;

    @override
    int get hashCode =>
        allowed.hashCode +
        maxAreaKm2.hashCode +
        maxZoom.hashCode +
        (downloadUrl == null ? 0 : downloadUrl.hashCode) +
        maxTiles.hashCode +
        maxRequestsPerSecond.hashCode +
        refreshDays.hashCode +
        termsNote.hashCode;

  factory MapConfigOffline.fromJson(Map<String, dynamic> json) => _$MapConfigOfflineFromJson(json);

  Map<String, dynamic> toJson() => _$MapConfigOfflineToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


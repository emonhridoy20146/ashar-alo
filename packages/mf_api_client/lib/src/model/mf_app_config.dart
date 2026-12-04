//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_app_config_org.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_app_config.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfAppConfig {
  /// Returns a new [MfAppConfig] instance.
  MfAppConfig({

    required  this.enabled,

     this.minVersion,

     this.latestVersion,

     this.downloadUrl,

     this.tileProvider,

     this.privacyNoticeVersion,

     this.org,
  });

  @JsonKey(
    
    name: r'enabled',
    required: true,
    includeIfNull: false,
  )


  final bool enabled;



  @JsonKey(
    
    name: r'minVersion',
    required: false,
    includeIfNull: false,
  )


  final String? minVersion;



  @JsonKey(
    
    name: r'latestVersion',
    required: false,
    includeIfNull: false,
  )


  final String? latestVersion;



  @JsonKey(
    
    name: r'downloadUrl',
    required: false,
    includeIfNull: false,
  )


  final String? downloadUrl;



  @JsonKey(
    
    name: r'tileProvider',
    required: false,
    includeIfNull: false,
  )


  final String? tileProvider;



  @JsonKey(
    
    name: r'privacyNoticeVersion',
    required: false,
    includeIfNull: false,
  )


  final String? privacyNoticeVersion;



  @JsonKey(
    
    name: r'org',
    required: false,
    includeIfNull: false,
  )


  final MfAppConfigOrg? org;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfAppConfig &&
      other.enabled == enabled &&
      other.minVersion == minVersion &&
      other.latestVersion == latestVersion &&
      other.downloadUrl == downloadUrl &&
      other.tileProvider == tileProvider &&
      other.privacyNoticeVersion == privacyNoticeVersion &&
      other.org == org;

    @override
    int get hashCode =>
        enabled.hashCode +
        minVersion.hashCode +
        latestVersion.hashCode +
        downloadUrl.hashCode +
        tileProvider.hashCode +
        privacyNoticeVersion.hashCode +
        org.hashCode;

  factory MfAppConfig.fromJson(Map<String, dynamic> json) => _$MfAppConfigFromJson(json);

  Map<String, dynamic> toJson() => _$MfAppConfigToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


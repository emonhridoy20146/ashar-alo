// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_app_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAppConfig _$MfAppConfigFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfAppConfig', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['enabled']);
      final val = MfAppConfig(
        enabled: $checkedConvert('enabled', (v) => v as bool),
        minVersion: $checkedConvert('minVersion', (v) => v as String?),
        latestVersion: $checkedConvert('latestVersion', (v) => v as String?),
        downloadUrl: $checkedConvert('downloadUrl', (v) => v as String?),
        tileProvider: $checkedConvert('tileProvider', (v) => v as String?),
        privacyNoticeVersion: $checkedConvert(
          'privacyNoticeVersion',
          (v) => v as String?,
        ),
        org: $checkedConvert(
          'org',
          (v) => v == null
              ? null
              : MfAppConfigOrg.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfAppConfigToJson(MfAppConfig instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'minVersion': ?instance.minVersion,
      'latestVersion': ?instance.latestVersion,
      'downloadUrl': ?instance.downloadUrl,
      'tileProvider': ?instance.tileProvider,
      'privacyNoticeVersion': ?instance.privacyNoticeVersion,
      'org': ?instance.org?.toJson(),
    };

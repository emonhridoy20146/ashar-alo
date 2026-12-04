// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_media_url.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfMediaUrl _$MfMediaUrlFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfMediaUrl', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['url', 'expiresAt']);
      final val = MfMediaUrl(
        url: $checkedConvert('url', (v) => v as String),
        expiresAt: $checkedConvert(
          'expiresAt',
          (v) => DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfMediaUrlToJson(MfMediaUrl instance) =>
    <String, dynamic>{
      'url': instance.url,
      'expiresAt': instance.expiresAt.toIso8601String(),
    };

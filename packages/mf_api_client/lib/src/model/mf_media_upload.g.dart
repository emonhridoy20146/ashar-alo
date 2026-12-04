// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_media_upload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfMediaUpload _$MfMediaUploadFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfMediaUpload', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['mediaId', 'url', 'expiresAt']);
  final val = MfMediaUpload(
    mediaId: $checkedConvert('mediaId', (v) => v as String),
    url: $checkedConvert('url', (v) => v as String),
    headers: $checkedConvert(
      'headers',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as String)),
    ),
    expiresAt: $checkedConvert('expiresAt', (v) => DateTime.parse(v as String)),
  );
  return val;
});

Map<String, dynamic> _$MfMediaUploadToJson(MfMediaUpload instance) =>
    <String, dynamic>{
      'mediaId': instance.mediaId,
      'url': instance.url,
      'headers': ?instance.headers,
      'expiresAt': instance.expiresAt.toIso8601String(),
    };

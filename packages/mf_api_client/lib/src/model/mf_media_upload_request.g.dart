// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_media_upload_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfMediaUploadRequest _$MfMediaUploadRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfMediaUploadRequest', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'kind',
      'contentType',
      'sizeBytes',
      'sha256',
      'capturedAt',
    ],
  );
  final val = MfMediaUploadRequest(
    kind: $checkedConvert('kind', (v) => v as String),
    contentType: $checkedConvert('contentType', (v) => v as String),
    sizeBytes: $checkedConvert('sizeBytes', (v) => (v as num).toInt()),
    sha256: $checkedConvert('sha256', (v) => v as String),
    capturedAt: $checkedConvert(
      'capturedAt',
      (v) => DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfMediaUploadRequestToJson(
  MfMediaUploadRequest instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'contentType': instance.contentType,
  'sizeBytes': instance.sizeBytes,
  'sha256': instance.sha256,
  'capturedAt': instance.capturedAt.toIso8601String(),
};

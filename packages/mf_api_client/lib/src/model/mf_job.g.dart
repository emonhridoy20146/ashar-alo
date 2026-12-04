// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_job.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfJob _$MfJobFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfJob', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['id', 'status']);
      final val = MfJob(
        id: $checkedConvert('id', (v) => v as String),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(_$MfJobStatusEnumEnumMap, v),
        ),
        url: $checkedConvert('url', (v) => v as String?),
        rows: $checkedConvert('rows', (v) => (v as num?)?.toInt()),
        valid: $checkedConvert('valid', (v) => (v as num?)?.toInt()),
        errors: $checkedConvert(
          'errors',
          (v) => (v as List<dynamic>?)
              ?.map(
                (e) => (e as Map<String, dynamic>).map(
                  (k, e) => MapEntry(k, e as Object),
                ),
              )
              .toList(),
        ),
        duplicates: $checkedConvert(
          'duplicates',
          (v) => (v as List<dynamic>?)
              ?.map(
                (e) => (e as Map<String, dynamic>).map(
                  (k, e) => MapEntry(k, e as Object),
                ),
              )
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfJobToJson(MfJob instance) => <String, dynamic>{
  'id': instance.id,
  'status': _$MfJobStatusEnumEnumMap[instance.status]!,
  'url': ?instance.url,
  'rows': ?instance.rows,
  'valid': ?instance.valid,
  'errors': ?instance.errors,
  'duplicates': ?instance.duplicates,
};

const _$MfJobStatusEnumEnumMap = {
  MfJobStatusEnum.queued: 'queued',
  MfJobStatusEnum.running: 'running',
  MfJobStatusEnum.done: 'done',
  MfJobStatusEnum.failed: 'failed',
};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_system_health_jobs_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSystemHealthJobsInner _$MfSystemHealthJobsInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfSystemHealthJobsInner', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['name', 'ok']);
  final val = MfSystemHealthJobsInner(
    name: $checkedConvert('name', (v) => v as String),
    lastRunAt: $checkedConvert(
      'lastRunAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    ok: $checkedConvert('ok', (v) => v as bool),
  );
  return val;
});

Map<String, dynamic> _$MfSystemHealthJobsInnerToJson(
  MfSystemHealthJobsInner instance,
) => <String, dynamic>{
  'name': instance.name,
  'lastRunAt': ?instance.lastRunAt?.toIso8601String(),
  'ok': instance.ok,
};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_system_health.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSystemHealth _$MfSystemHealthFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfSystemHealth', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['db', 'changefeedSeq']);
  final val = MfSystemHealth(
    db: $checkedConvert('db', (v) => v as String),
    changefeedSeq: $checkedConvert('changefeedSeq', (v) => (v as num).toInt()),
    jobs: $checkedConvert(
      'jobs',
      (v) => (v as List<dynamic>?)
          ?.map(
            (e) => MfSystemHealthJobsInner.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    ),
    counts: $checkedConvert(
      'counts',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfSystemHealthToJson(MfSystemHealth instance) =>
    <String, dynamic>{
      'db': instance.db,
      'changefeedSeq': instance.changefeedSeq,
      'jobs': ?instance.jobs?.map((e) => e.toJson()).toList(),
      'counts': ?instance.counts,
    };

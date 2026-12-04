// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'problem.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Problem _$ProblemFromJson(Map<String, dynamic> json) =>
    $checkedCreate('Problem', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['title', 'status', 'code']);
      final val = Problem(
        type: $checkedConvert('type', (v) => v as String?),
        title: $checkedConvert('title', (v) => v as String),
        status: $checkedConvert('status', (v) => (v as num).toInt()),
        code: $checkedConvert('code', (v) => v as String),
        detail: $checkedConvert('detail', (v) => v as String?),
        requestId: $checkedConvert('requestId', (v) => v as String?),
        details: $checkedConvert(
          'details',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as Object),
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ProblemToJson(Problem instance) => <String, dynamic>{
  'type': ?instance.type,
  'title': instance.title,
  'status': instance.status,
  'code': instance.code,
  'detail': ?instance.detail,
  'requestId': ?instance.requestId,
  'details': ?instance.details,
};

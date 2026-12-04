// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_flag.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfFlag _$MfFlagFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfFlag', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['key', 'enabled']);
      final val = MfFlag(
        key: $checkedConvert('key', (v) => v as String),
        enabled: $checkedConvert('enabled', (v) => v as bool),
        branchId: $checkedConvert('branchId', (v) => v as String?),
        updatedAt: $checkedConvert(
          'updatedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfFlagToJson(MfFlag instance) => <String, dynamic>{
  'key': instance.key,
  'enabled': instance.enabled,
  'branchId': ?instance.branchId,
  'updatedAt': ?instance.updatedAt?.toIso8601String(),
};

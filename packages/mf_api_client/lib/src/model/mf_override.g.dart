// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_override.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfOverride _$MfOverrideFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfOverride', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['key', 'effect', 'reason']);
      final val = MfOverride(
        role: $checkedConvert('role', (v) => v as String?),
        key: $checkedConvert('key', (v) => v as String),
        effect: $checkedConvert(
          'effect',
          (v) => $enumDecode(_$MfOverrideEffectEnumEnumMap, v),
        ),
        reason: $checkedConvert('reason', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$MfOverrideToJson(MfOverride instance) =>
    <String, dynamic>{
      'role': ?instance.role,
      'key': instance.key,
      'effect': _$MfOverrideEffectEnumEnumMap[instance.effect]!,
      'reason': instance.reason,
    };

const _$MfOverrideEffectEnumEnumMap = {
  MfOverrideEffectEnum.allow: 'allow',
  MfOverrideEffectEnum.deny: 'deny',
  MfOverrideEffectEnum.inherit: 'inherit',
};

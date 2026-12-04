// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_effective_permission.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfEffectivePermission _$MfEffectivePermissionFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfEffectivePermission', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['key', 'allowed', 'source']);
  final val = MfEffectivePermission(
    key: $checkedConvert('key', (v) => v as String),
    allowed: $checkedConvert('allowed', (v) => v as bool),
    source_: $checkedConvert(
      'source',
      (v) => $enumDecode(_$MfEffectivePermissionSource_EnumEnumMap, v),
    ),
  );
  return val;
}, fieldKeyMap: const {'source_': 'source'});

Map<String, dynamic> _$MfEffectivePermissionToJson(
  MfEffectivePermission instance,
) => <String, dynamic>{
  'key': instance.key,
  'allowed': instance.allowed,
  'source': _$MfEffectivePermissionSource_EnumEnumMap[instance.source_]!,
};

const _$MfEffectivePermissionSource_EnumEnumMap = {
  MfEffectivePermissionSource_Enum.role: 'role',
  MfEffectivePermissionSource_Enum.branch: 'branch',
  MfEffectivePermissionSource_Enum.user: 'user',
  MfEffectivePermissionSource_Enum.neverFor: 'neverFor',
};

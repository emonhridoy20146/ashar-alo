// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_override_bulk_items_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfOverrideBulkItemsInner _$MfOverrideBulkItemsInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfOverrideBulkItemsInner', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['key', 'effect']);
  final val = MfOverrideBulkItemsInner(
    role: $checkedConvert('role', (v) => v as String?),
    key: $checkedConvert('key', (v) => v as String),
    effect: $checkedConvert(
      'effect',
      (v) => $enumDecode(_$MfOverrideBulkItemsInnerEffectEnumEnumMap, v),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfOverrideBulkItemsInnerToJson(
  MfOverrideBulkItemsInner instance,
) => <String, dynamic>{
  'role': ?instance.role,
  'key': instance.key,
  'effect': _$MfOverrideBulkItemsInnerEffectEnumEnumMap[instance.effect]!,
};

const _$MfOverrideBulkItemsInnerEffectEnumEnumMap = {
  MfOverrideBulkItemsInnerEffectEnum.allow: 'allow',
  MfOverrideBulkItemsInnerEffectEnum.deny: 'deny',
  MfOverrideBulkItemsInnerEffectEnum.inherit: 'inherit',
};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_settings_branch_overrides_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSettingsBranchOverridesInner _$MfSettingsBranchOverridesInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfSettingsBranchOverridesInner', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['branchId', 'key', 'value']);
  final val = MfSettingsBranchOverridesInner(
    branchId: $checkedConvert('branchId', (v) => v as String),
    key: $checkedConvert('key', (v) => v as String),
    value: $checkedConvert('value', (v) => v),
  );
  return val;
});

Map<String, dynamic> _$MfSettingsBranchOverridesInnerToJson(
  MfSettingsBranchOverridesInner instance,
) => <String, dynamic>{
  'branchId': instance.branchId,
  'key': instance.key,
  'value': instance.value,
};

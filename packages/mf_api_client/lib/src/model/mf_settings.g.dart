// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSettings _$MfSettingsFromJson(Map<String, dynamic> json) => $checkedCreate(
  'MfSettings',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['values', 'version']);
    final val = MfSettings(
      values: $checkedConvert(
        'values',
        (v) =>
            (v as Map<String, dynamic>).map((k, e) => MapEntry(k, e as Object)),
      ),
      branchOverrides: $checkedConvert(
        'branchOverrides',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) => MfSettingsBranchOverridesInner.fromJson(
                e as Map<String, dynamic>,
              ),
            )
            .toList(),
      ),
      version: $checkedConvert('version', (v) => (v as num).toInt()),
    );
    return val;
  },
);

Map<String, dynamic> _$MfSettingsToJson(
  MfSettings instance,
) => <String, dynamic>{
  'values': instance.values,
  'branchOverrides': ?instance.branchOverrides?.map((e) => e.toJson()).toList(),
  'version': instance.version,
};

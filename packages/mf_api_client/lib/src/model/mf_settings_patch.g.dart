// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_settings_patch.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSettingsPatch _$MfSettingsPatchFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfSettingsPatch', json, ($checkedConvert) {
      final val = MfSettingsPatch(
        values: $checkedConvert(
          'values',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as Object),
          ),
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
        reason: $checkedConvert('reason', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfSettingsPatchToJson(
  MfSettingsPatch instance,
) => <String, dynamic>{
  'values': ?instance.values,
  'branchOverrides': ?instance.branchOverrides?.map((e) => e.toJson()).toList(),
  'reason': ?instance.reason,
};

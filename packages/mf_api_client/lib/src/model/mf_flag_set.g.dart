// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_flag_set.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfFlagSet _$MfFlagSetFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfFlagSet', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['enabled', 'reason']);
      final val = MfFlagSet(
        enabled: $checkedConvert('enabled', (v) => v as bool),
        branchId: $checkedConvert('branchId', (v) => v as String?),
        reason: $checkedConvert('reason', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$MfFlagSetToJson(MfFlagSet instance) => <String, dynamic>{
  'enabled': instance.enabled,
  'branchId': ?instance.branchId,
  'reason': instance.reason,
};

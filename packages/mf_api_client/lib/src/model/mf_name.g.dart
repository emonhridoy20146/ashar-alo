// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_name.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfName _$MfNameFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfName', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['bn']);
      final val = MfName(
        bn: $checkedConvert('bn', (v) => v as String),
        en: $checkedConvert('en', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfNameToJson(MfName instance) => <String, dynamic>{
  'bn': instance.bn,
  'en': ?instance.en,
};

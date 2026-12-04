// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_address.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAddress _$MfAddressFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfAddress', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['line']);
      final val = MfAddress(
        line: $checkedConvert('line', (v) => v as String),
        village: $checkedConvert('village', (v) => v as String?),
        union: $checkedConvert('union', (v) => v as String?),
        upazila: $checkedConvert('upazila', (v) => v as String?),
        district: $checkedConvert('district', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfAddressToJson(MfAddress instance) => <String, dynamic>{
  'line': instance.line,
  'village': ?instance.village,
  'union': ?instance.union,
  'upazila': ?instance.upazila,
  'district': ?instance.district,
};

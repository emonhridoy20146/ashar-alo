// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_guarantor.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfGuarantor _$MfGuarantorFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfGuarantor', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['name', 'phone', 'address']);
      final val = MfGuarantor(
        name: $checkedConvert('name', (v) => v as String),
        phone: $checkedConvert('phone', (v) => v as String),
        address: $checkedConvert('address', (v) => v as String),
        relation: $checkedConvert('relation', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfGuarantorToJson(MfGuarantor instance) =>
    <String, dynamic>{
      'name': instance.name,
      'phone': instance.phone,
      'address': instance.address,
      'relation': ?instance.relation,
    };

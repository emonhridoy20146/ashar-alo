// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_phone.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPhone _$MfPhoneFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPhone', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['number', 'label', 'of']);
      final val = MfPhone(
        number: $checkedConvert('number', (v) => v as String),
        label: $checkedConvert(
          'label',
          (v) => $enumDecode(_$MfPhoneLabelEnumEnumMap, v),
        ),
        of_: $checkedConvert(
          'of',
          (v) => $enumDecode(_$MfPhoneOf_EnumEnumMap, v),
        ),
        addedBy: $checkedConvert(
          'addedBy',
          (v) =>
              v == null ? null : MfUserRef.fromJson(v as Map<String, dynamic>),
        ),
        addedAt: $checkedConvert(
          'addedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    }, fieldKeyMap: const {'of_': 'of'});

Map<String, dynamic> _$MfPhoneToJson(MfPhone instance) => <String, dynamic>{
  'number': instance.number,
  'label': _$MfPhoneLabelEnumEnumMap[instance.label]!,
  'of': _$MfPhoneOf_EnumEnumMap[instance.of_]!,
  'addedBy': ?instance.addedBy?.toJson(),
  'addedAt': ?instance.addedAt?.toIso8601String(),
};

const _$MfPhoneLabelEnumEnumMap = {
  MfPhoneLabelEnum.self: 'self',
  MfPhoneLabelEnum.spouse: 'spouse',
  MfPhoneLabelEnum.child: 'child',
  MfPhoneLabelEnum.parent: 'parent',
  MfPhoneLabelEnum.shop: 'shop',
  MfPhoneLabelEnum.other: 'other',
};

const _$MfPhoneOf_EnumEnumMap = {
  MfPhoneOf_Enum.customer: 'customer',
  MfPhoneOf_Enum.guarantor: 'guarantor',
};

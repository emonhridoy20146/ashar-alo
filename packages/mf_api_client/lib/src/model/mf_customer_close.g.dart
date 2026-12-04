// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_customer_close.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCustomerClose _$MfCustomerCloseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfCustomerClose', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['reason', 'code']);
      final val = MfCustomerClose(
        reason: $checkedConvert('reason', (v) => v as String),
        code: $checkedConvert(
          'code',
          (v) => $enumDecode(_$MfCustomerCloseCodeEnumEnumMap, v),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfCustomerCloseToJson(MfCustomerClose instance) =>
    <String, dynamic>{
      'reason': instance.reason,
      'code': _$MfCustomerCloseCodeEnumEnumMap[instance.code]!,
    };

const _$MfCustomerCloseCodeEnumEnumMap = {
  MfCustomerCloseCodeEnum.enteredByMistake: 'entered_by_mistake',
  MfCustomerCloseCodeEnum.leftArea: 'left_area',
  MfCustomerCloseCodeEnum.deceased: 'deceased',
  MfCustomerCloseCodeEnum.other: 'other',
};

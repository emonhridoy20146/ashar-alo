// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_phones_write_numbers_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPhonesWriteNumbersInner _$MfPhonesWriteNumbersInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfPhonesWriteNumbersInner', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['number', 'label', 'of']);
  final val = MfPhonesWriteNumbersInner(
    number: $checkedConvert('number', (v) => v as String),
    label: $checkedConvert('label', (v) => v as String),
    of_: $checkedConvert('of', (v) => v as String),
  );
  return val;
}, fieldKeyMap: const {'of_': 'of'});

Map<String, dynamic> _$MfPhonesWriteNumbersInnerToJson(
  MfPhonesWriteNumbersInner instance,
) => <String, dynamic>{
  'number': instance.number,
  'label': instance.label,
  'of': instance.of_,
};

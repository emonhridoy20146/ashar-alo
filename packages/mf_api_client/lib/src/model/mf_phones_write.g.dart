// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_phones_write.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPhonesWrite _$MfPhonesWriteFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPhonesWrite', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['numbers']);
      final val = MfPhonesWrite(
        numbers: $checkedConvert(
          'numbers',
          (v) => (v as List<dynamic>)
              .map(
                (e) => MfPhonesWriteNumbersInner.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfPhonesWriteToJson(MfPhonesWrite instance) =>
    <String, dynamic>{
      'numbers': instance.numbers.map((e) => e.toJson()).toList(),
    };

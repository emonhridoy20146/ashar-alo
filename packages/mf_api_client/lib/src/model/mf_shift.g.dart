// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_shift.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfShift _$MfShiftFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfShift', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['id', 'name']);
      final val = MfShift(
        id: $checkedConvert('id', (v) => v as String),
        name: $checkedConvert(
          'name',
          (v) => MfName.fromJson(v as Map<String, dynamic>),
        ),
        startTime: $checkedConvert('startTime', (v) => v as String?),
        endTime: $checkedConvert('endTime', (v) => v as String?),
        graceMin: $checkedConvert('graceMin', (v) => (v as num?)?.toInt()),
        breakMin: $checkedConvert('breakMin', (v) => (v as num?)?.toInt()),
        active: $checkedConvert('active', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$MfShiftToJson(MfShift instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name.toJson(),
  'startTime': ?instance.startTime,
  'endTime': ?instance.endTime,
  'graceMin': ?instance.graceMin,
  'breakMin': ?instance.breakMin,
  'active': ?instance.active,
};

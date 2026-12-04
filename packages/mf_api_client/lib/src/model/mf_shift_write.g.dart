// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_shift_write.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfShiftWrite _$MfShiftWriteFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfShiftWrite', json, ($checkedConvert) {
      final val = MfShiftWrite(
        name: $checkedConvert(
          'name',
          (v) => v == null ? null : MfName.fromJson(v as Map<String, dynamic>),
        ),
        startTime: $checkedConvert('startTime', (v) => v as String?),
        endTime: $checkedConvert('endTime', (v) => v as String?),
        graceMin: $checkedConvert('graceMin', (v) => (v as num?)?.toInt()),
        breakMin: $checkedConvert('breakMin', (v) => (v as num?)?.toInt()),
        active: $checkedConvert('active', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$MfShiftWriteToJson(MfShiftWrite instance) =>
    <String, dynamic>{
      'name': ?instance.name?.toJson(),
      'startTime': ?instance.startTime,
      'endTime': ?instance.endTime,
      'graceMin': ?instance.graceMin,
      'breakMin': ?instance.breakMin,
      'active': ?instance.active,
    };

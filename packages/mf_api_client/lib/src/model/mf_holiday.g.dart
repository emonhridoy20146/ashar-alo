// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_holiday.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfHoliday _$MfHolidayFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfHoliday', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['id', 'date', 'name', 'branchIds']);
      final val = MfHoliday(
        id: $checkedConvert('id', (v) => v as String),
        date: $checkedConvert('date', (v) => DateTime.parse(v as String)),
        name: $checkedConvert(
          'name',
          (v) => MfName.fromJson(v as Map<String, dynamic>),
        ),
        branchIds: $checkedConvert(
          'branchIds',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfHolidayToJson(MfHoliday instance) => <String, dynamic>{
  'id': instance.id,
  'date': instance.date.toIso8601String(),
  'name': instance.name.toJson(),
  'branchIds': instance.branchIds,
};

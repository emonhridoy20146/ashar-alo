// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_holiday_create.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfHolidayCreate _$MfHolidayCreateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfHolidayCreate', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['date', 'name']);
      final val = MfHolidayCreate(
        date: $checkedConvert('date', (v) => DateTime.parse(v as String)),
        name: $checkedConvert(
          'name',
          (v) => MfName.fromJson(v as Map<String, dynamic>),
        ),
        branchIds: $checkedConvert(
          'branchIds',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfHolidayCreateToJson(MfHolidayCreate instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'name': instance.name.toJson(),
      'branchIds': ?instance.branchIds,
    };

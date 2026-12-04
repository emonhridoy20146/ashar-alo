// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_schedule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSchedule _$MfScheduleFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfSchedule', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['lines', 'arrearsPoisha', 'missedCount'],
      );
      final val = MfSchedule(
        lines: $checkedConvert(
          'lines',
          (v) => (v as List<dynamic>)
              .map(
                (e) => (e as Map<String, dynamic>).map(
                  (k, e) => MapEntry(k, e as Object),
                ),
              )
              .toList(),
        ),
        expectedByTodayPoisha: $checkedConvert(
          'expectedByTodayPoisha',
          (v) => (v as num?)?.toInt(),
        ),
        arrearsPoisha: $checkedConvert(
          'arrearsPoisha',
          (v) => (v as num).toInt(),
        ),
        missedCount: $checkedConvert('missedCount', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$MfScheduleToJson(MfSchedule instance) =>
    <String, dynamic>{
      'lines': instance.lines,
      'expectedByTodayPoisha': ?instance.expectedByTodayPoisha,
      'arrearsPoisha': instance.arrearsPoisha,
      'missedCount': instance.missedCount,
    };

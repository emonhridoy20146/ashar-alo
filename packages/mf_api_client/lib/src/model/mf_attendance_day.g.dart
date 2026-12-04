// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_attendance_day.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAttendanceDay _$MfAttendanceDayFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfAttendanceDay', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['userId', 'date', 'status']);
  final val = MfAttendanceDay(
    userId: $checkedConvert('userId', (v) => v as String),
    date: $checkedConvert('date', (v) => DateTime.parse(v as String)),
    status: $checkedConvert('status', (v) => v as String),
    late_: $checkedConvert('late', (v) => v as bool?),
    lateMin: $checkedConvert('lateMin', (v) => (v as num?)?.toInt()),
    breaks: $checkedConvert(
      'breaks',
      (v) => (v as List<dynamic>?)
          ?.map(
            (e) => (e as Map<String, dynamic>).map(
              (k, e) => MapEntry(k, e as Object),
            ),
          )
          .toList(),
    ),
    overrideValue: $checkedConvert(
      'override',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
    events: $checkedConvert(
      'events',
      (v) => (v as List<dynamic>?)
          ?.map((e) => MfAttendanceEvent.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
}, fieldKeyMap: const {'late_': 'late', 'overrideValue': 'override'});

Map<String, dynamic> _$MfAttendanceDayToJson(MfAttendanceDay instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'date': instance.date.toIso8601String(),
      'status': instance.status,
      'late': ?instance.late_,
      'lateMin': ?instance.lateMin,
      'breaks': ?instance.breaks,
      'override': ?instance.overrideValue,
      'events': ?instance.events?.map((e) => e.toJson()).toList(),
    };

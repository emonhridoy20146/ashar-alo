// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_attendance_event_create201_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAttendanceEventCreate201Response _$MfAttendanceEventCreate201ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfAttendanceEventCreate201Response', json, (
  $checkedConvert,
) {
  $checkKeys(json, requiredKeys: const ['event']);
  final val = MfAttendanceEventCreate201Response(
    event: $checkedConvert(
      'event',
      (v) => MfAttendanceEvent.fromJson(v as Map<String, dynamic>),
    ),
    day: $checkedConvert(
      'day',
      (v) => v == null
          ? null
          : MfAttendanceDay.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfAttendanceEventCreate201ResponseToJson(
  MfAttendanceEventCreate201Response instance,
) => <String, dynamic>{
  'event': instance.event.toJson(),
  'day': ?instance.day?.toJson(),
};

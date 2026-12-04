// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_attendance_correction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAttendanceCorrection _$MfAttendanceCorrectionFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfAttendanceCorrection', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['userId', 'date', 'reason']);
  final val = MfAttendanceCorrection(
    userId: $checkedConvert('userId', (v) => v as String),
    date: $checkedConvert('date', (v) => DateTime.parse(v as String)),
    type: $checkedConvert('type', (v) => v as String?),
    at: $checkedConvert(
      'at',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    reason: $checkedConvert('reason', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$MfAttendanceCorrectionToJson(
  MfAttendanceCorrection instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'date': instance.date.toIso8601String(),
  'type': ?instance.type,
  'at': ?instance.at?.toIso8601String(),
  'reason': instance.reason,
};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_attendance_days200_response_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAttendanceDays200ResponseSummary _$MfAttendanceDays200ResponseSummaryFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfAttendanceDays200ResponseSummary', json, (
  $checkedConvert,
) {
  final val = MfAttendanceDays200ResponseSummary(
    present: $checkedConvert('present', (v) => (v as num?)?.toInt()),
    late_: $checkedConvert('late', (v) => (v as num?)?.toInt()),
    absent: $checkedConvert('absent', (v) => (v as num?)?.toInt()),
    leave: $checkedConvert('leave', (v) => (v as num?)?.toInt()),
    notStarted: $checkedConvert('notStarted', (v) => (v as num?)?.toInt()),
    onBreak: $checkedConvert('onBreak', (v) => (v as num?)?.toInt()),
  );
  return val;
}, fieldKeyMap: const {'late_': 'late'});

Map<String, dynamic> _$MfAttendanceDays200ResponseSummaryToJson(
  MfAttendanceDays200ResponseSummary instance,
) => <String, dynamic>{
  'present': ?instance.present,
  'late': ?instance.late_,
  'absent': ?instance.absent,
  'leave': ?instance.leave,
  'notStarted': ?instance.notStarted,
  'onBreak': ?instance.onBreak,
};

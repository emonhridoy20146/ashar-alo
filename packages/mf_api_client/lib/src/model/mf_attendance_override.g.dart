// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_attendance_override.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAttendanceOverride _$MfAttendanceOverrideFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfAttendanceOverride', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['status', 'reason']);
  final val = MfAttendanceOverride(
    status: $checkedConvert('status', (v) => v as String),
    reason: $checkedConvert('reason', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$MfAttendanceOverrideToJson(
  MfAttendanceOverride instance,
) => <String, dynamic>{'status': instance.status, 'reason': instance.reason};

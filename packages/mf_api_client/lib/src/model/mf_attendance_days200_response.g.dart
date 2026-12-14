// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_attendance_days200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAttendanceDays200Response _$MfAttendanceDays200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfAttendanceDays200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfAttendanceDays200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MfAttendanceDay.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    summary: $checkedConvert(
      'summary',
      (v) => v == null
          ? null
          : MfAttendanceDays200ResponseSummary.fromJson(
              v as Map<String, dynamic>,
            ),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfAttendanceDays200ResponseToJson(
  MfAttendanceDays200Response instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'summary': ?instance.summary?.toJson(),
};

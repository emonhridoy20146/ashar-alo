// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_attendance_month200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAttendanceMonth200Response _$MfAttendanceMonth200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfAttendanceMonth200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfAttendanceMonth200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MfAttendanceDay.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfAttendanceMonth200ResponseToJson(
  MfAttendanceMonth200Response instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

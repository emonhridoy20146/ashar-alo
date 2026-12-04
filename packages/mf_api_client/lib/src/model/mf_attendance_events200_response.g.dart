// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_attendance_events200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAttendanceEvents200Response _$MfAttendanceEvents200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfAttendanceEvents200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfAttendanceEvents200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MfAttendanceEvent.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfAttendanceEvents200ResponseToJson(
  MfAttendanceEvents200Response instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

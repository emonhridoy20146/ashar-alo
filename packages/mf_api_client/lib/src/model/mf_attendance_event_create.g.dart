// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_attendance_event_create.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAttendanceEventCreate _$MfAttendanceEventCreateFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfAttendanceEventCreate', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['clientId', 'type', 'at', 'deviceTime', 'mock'],
  );
  final val = MfAttendanceEventCreate(
    clientId: $checkedConvert('clientId', (v) => v as String),
    type: $checkedConvert('type', (v) => v as String),
    at: $checkedConvert('at', (v) => DateTime.parse(v as String)),
    deviceTime: $checkedConvert(
      'deviceTime',
      (v) => DateTime.parse(v as String),
    ),
    geo: $checkedConvert(
      'geo',
      (v) => v == null ? null : MfGeoFix.fromJson(v as Map<String, dynamic>),
    ),
    mock: $checkedConvert('mock', (v) => v as bool),
    selfiePending: $checkedConvert('selfiePending', (v) => v as bool?),
    geoUnavailableReason: $checkedConvert(
      'geoUnavailableReason',
      (v) => v as String?,
    ),
  );
  return val;
});

Map<String, dynamic> _$MfAttendanceEventCreateToJson(
  MfAttendanceEventCreate instance,
) => <String, dynamic>{
  'clientId': instance.clientId,
  'type': instance.type,
  'at': instance.at.toIso8601String(),
  'deviceTime': instance.deviceTime.toIso8601String(),
  'geo': ?instance.geo?.toJson(),
  'mock': instance.mock,
  'selfiePending': ?instance.selfiePending,
  'geoUnavailableReason': ?instance.geoUnavailableReason,
};

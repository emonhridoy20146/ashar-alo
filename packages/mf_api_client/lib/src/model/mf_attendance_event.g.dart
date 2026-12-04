// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_attendance_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAttendanceEvent _$MfAttendanceEventFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfAttendanceEvent', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['id', 'userId', 'type', 'at']);
      final val = MfAttendanceEvent(
        id: $checkedConvert('id', (v) => v as String),
        userId: $checkedConvert('userId', (v) => v as String),
        type: $checkedConvert('type', (v) => v as String),
        at: $checkedConvert('at', (v) => DateTime.parse(v as String)),
        geo: $checkedConvert(
          'geo',
          (v) =>
              v == null ? null : MfGeoFix.fromJson(v as Map<String, dynamic>),
        ),
        flags: $checkedConvert(
          'flags',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
        photoMediaId: $checkedConvert('photoMediaId', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfAttendanceEventToJson(MfAttendanceEvent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'type': instance.type,
      'at': instance.at.toIso8601String(),
      'geo': ?instance.geo?.toJson(),
      'flags': ?instance.flags,
      'photoMediaId': ?instance.photoMediaId,
    };

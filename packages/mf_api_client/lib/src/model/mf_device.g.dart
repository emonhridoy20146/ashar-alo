// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_device.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfDevice _$MfDeviceFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfDevice', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['id', 'userId', 'status']);
      final val = MfDevice(
        id: $checkedConvert('id', (v) => v as String),
        userId: $checkedConvert('userId', (v) => v as String),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(_$MfDeviceStatusEnumEnumMap, v),
        ),
        model: $checkedConvert('model', (v) => v as String?),
        os: $checkedConvert('os', (v) => v as String?),
        appVersion: $checkedConvert('appVersion', (v) => v as String?),
        lastSeenAt: $checkedConvert(
          'lastSeenAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfDeviceToJson(MfDevice instance) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'status': _$MfDeviceStatusEnumEnumMap[instance.status]!,
  'model': ?instance.model,
  'os': ?instance.os,
  'appVersion': ?instance.appVersion,
  'lastSeenAt': ?instance.lastSeenAt?.toIso8601String(),
};

const _$MfDeviceStatusEnumEnumMap = {
  MfDeviceStatusEnum.pending: 'pending',
  MfDeviceStatusEnum.approved: 'approved',
  MfDeviceStatusEnum.unbound: 'unbound',
};

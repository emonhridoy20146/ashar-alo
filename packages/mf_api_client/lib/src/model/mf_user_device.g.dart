// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_user_device.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfUserDevice _$MfUserDeviceFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfUserDevice', json, ($checkedConvert) {
      final val = MfUserDevice(
        status: $checkedConvert('status', (v) => v as String?),
        model: $checkedConvert('model', (v) => v as String?),
        lastSeenAt: $checkedConvert(
          'lastSeenAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfUserDeviceToJson(MfUserDevice instance) =>
    <String, dynamic>{
      'status': ?instance.status,
      'model': ?instance.model,
      'lastSeenAt': ?instance.lastSeenAt?.toIso8601String(),
    };

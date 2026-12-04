// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSession _$MfSessionFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfSession', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['id', 'client', 'lastUsedAt', 'current'],
      );
      final val = MfSession(
        id: $checkedConvert('id', (v) => v as String),
        client: $checkedConvert('client', (v) => v as String),
        device: $checkedConvert('device', (v) => v as String?),
        lastUsedAt: $checkedConvert(
          'lastUsedAt',
          (v) => DateTime.parse(v as String),
        ),
        current: $checkedConvert('current', (v) => v as bool),
      );
      return val;
    });

Map<String, dynamic> _$MfSessionToJson(MfSession instance) => <String, dynamic>{
  'id': instance.id,
  'client': instance.client,
  'device': ?instance.device,
  'lastUsedAt': instance.lastUsedAt.toIso8601String(),
  'current': instance.current,
};

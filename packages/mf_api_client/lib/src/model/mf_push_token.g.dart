// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_push_token.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPushToken _$MfPushTokenFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPushToken', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['deviceId', 'fcmToken']);
      final val = MfPushToken(
        deviceId: $checkedConvert('deviceId', (v) => v as String),
        fcmToken: $checkedConvert('fcmToken', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$MfPushTokenToJson(MfPushToken instance) =>
    <String, dynamic>{
      'deviceId': instance.deviceId,
      'fcmToken': instance.fcmToken,
    };

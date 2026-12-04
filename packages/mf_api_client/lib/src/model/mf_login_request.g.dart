// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_login_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLoginRequest _$MfLoginRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfLoginRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['login', 'password']);
      final val = MfLoginRequest(
        login: $checkedConvert('login', (v) => v as String),
        password: $checkedConvert('password', (v) => v as String),
        deviceId: $checkedConvert('deviceId', (v) => v as String?),
        device: $checkedConvert(
          'device',
          (v) => v == null
              ? null
              : MfLoginRequestDevice.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfLoginRequestToJson(MfLoginRequest instance) =>
    <String, dynamic>{
      'login': instance.login,
      'password': instance.password,
      'deviceId': ?instance.deviceId,
      'device': ?instance.device?.toJson(),
    };

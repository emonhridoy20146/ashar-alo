// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_auth_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAuthResponse _$MfAuthResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfAuthResponse', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['accessToken', 'expiresIn', 'user'],
      );
      final val = MfAuthResponse(
        accessToken: $checkedConvert('accessToken', (v) => v as String),
        refreshToken: $checkedConvert('refreshToken', (v) => v as String?),
        expiresIn: $checkedConvert('expiresIn', (v) => (v as num).toInt()),
        user: $checkedConvert(
          'user',
          (v) => MfMe.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfAuthResponseToJson(MfAuthResponse instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'refreshToken': ?instance.refreshToken,
      'expiresIn': instance.expiresIn,
      'user': instance.user.toJson(),
    };

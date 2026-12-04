// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_tracking_token.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfTrackingToken _$MfTrackingTokenFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfTrackingToken', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['token', 'expiresAt']);
      final val = MfTrackingToken(
        token: $checkedConvert('token', (v) => v as String),
        expiresAt: $checkedConvert(
          'expiresAt',
          (v) => DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfTrackingTokenToJson(MfTrackingToken instance) =>
    <String, dynamic>{
      'token': instance.token,
      'expiresAt': instance.expiresAt.toIso8601String(),
    };

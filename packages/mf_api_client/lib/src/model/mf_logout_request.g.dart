// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_logout_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLogoutRequest _$MfLogoutRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfLogoutRequest', json, ($checkedConvert) {
      final val = MfLogoutRequest(
        revokeTracking: $checkedConvert('revokeTracking', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$MfLogoutRequestToJson(MfLogoutRequest instance) =>
    <String, dynamic>{'revokeTracking': ?instance.revokeTracking};

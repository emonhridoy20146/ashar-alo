// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_refresh_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfRefreshRequest _$MfRefreshRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfRefreshRequest', json, ($checkedConvert) {
      final val = MfRefreshRequest(
        refreshToken: $checkedConvert('refreshToken', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfRefreshRequestToJson(MfRefreshRequest instance) =>
    <String, dynamic>{'refreshToken': ?instance.refreshToken};

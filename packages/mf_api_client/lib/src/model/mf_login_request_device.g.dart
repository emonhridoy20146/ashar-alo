// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_login_request_device.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLoginRequestDevice _$MfLoginRequestDeviceFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfLoginRequestDevice', json, ($checkedConvert) {
  final val = MfLoginRequestDevice(
    model: $checkedConvert('model', (v) => v as String?),
    os: $checkedConvert('os', (v) => v as String?),
    appVersion: $checkedConvert('appVersion', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$MfLoginRequestDeviceToJson(
  MfLoginRequestDevice instance,
) => <String, dynamic>{
  'model': ?instance.model,
  'os': ?instance.os,
  'appVersion': ?instance.appVersion,
};

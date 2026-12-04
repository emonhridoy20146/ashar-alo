// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_devices200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfDevices200Response _$MfDevices200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfDevices200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfDevices200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MfDevice.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfDevices200ResponseToJson(
  MfDevices200Response instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

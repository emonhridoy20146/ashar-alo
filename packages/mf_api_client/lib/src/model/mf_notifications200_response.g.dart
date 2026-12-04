// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_notifications200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfNotifications200Response _$MfNotifications200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfNotifications200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfNotifications200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MfNotification.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    nextCursor: $checkedConvert('nextCursor', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$MfNotifications200ResponseToJson(
  MfNotifications200Response instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'nextCursor': ?instance.nextCursor,
};

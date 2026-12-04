// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfNotification _$MfNotificationFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfNotification', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['id', 'type', 'title', 'createdAt']);
  final val = MfNotification(
    id: $checkedConvert('id', (v) => v as String),
    type: $checkedConvert('type', (v) => v as String),
    title: $checkedConvert('title', (v) => v as String),
    body: $checkedConvert('body', (v) => v as String?),
    link: $checkedConvert('link', (v) => v as String?),
    read: $checkedConvert('read', (v) => v as bool?),
    createdAt: $checkedConvert('createdAt', (v) => DateTime.parse(v as String)),
  );
  return val;
});

Map<String, dynamic> _$MfNotificationToJson(MfNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'title': instance.title,
      'body': ?instance.body,
      'link': ?instance.link,
      'read': ?instance.read,
      'createdAt': instance.createdAt.toIso8601String(),
    };

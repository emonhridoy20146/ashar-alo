// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_inbox_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfInboxItem _$MfInboxItemFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfInboxItem', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['id', 'type', 'severity', 'status', 'createdAt'],
      );
      final val = MfInboxItem(
        id: $checkedConvert('id', (v) => v as String),
        type: $checkedConvert('type', (v) => v as String),
        severity: $checkedConvert('severity', (v) => v as String),
        status: $checkedConvert('status', (v) => v as String),
        title: $checkedConvert('title', (v) => v as String?),
        link: $checkedConvert('link', (v) => v as String?),
        branchId: $checkedConvert('branchId', (v) => v as String?),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfInboxItemToJson(MfInboxItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'severity': instance.severity,
      'status': instance.status,
      'title': ?instance.title,
      'link': ?instance.link,
      'branchId': ?instance.branchId,
      'createdAt': instance.createdAt.toIso8601String(),
    };

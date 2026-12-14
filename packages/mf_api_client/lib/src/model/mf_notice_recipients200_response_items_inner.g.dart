// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_notice_recipients200_response_items_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfNoticeRecipients200ResponseItemsInner
_$MfNoticeRecipients200ResponseItemsInnerFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfNoticeRecipients200ResponseItemsInner', json, (
      $checkedConvert,
    ) {
      $checkKeys(json, requiredKeys: const ['userId', 'role', 'readAt']);
      final val = MfNoticeRecipients200ResponseItemsInner(
        userId: $checkedConvert('userId', (v) => v as String),
        name: $checkedConvert(
          'name',
          (v) => v == null ? null : MfName.fromJson(v as Map<String, dynamic>),
        ),
        role: $checkedConvert('role', (v) => v as String),
        employeeCode: $checkedConvert('employeeCode', (v) => v as String?),
        readAt: $checkedConvert(
          'readAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        acked: $checkedConvert('acked', (v) => v as bool?),
        ackedAt: $checkedConvert(
          'ackedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfNoticeRecipients200ResponseItemsInnerToJson(
  MfNoticeRecipients200ResponseItemsInner instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'name': ?instance.name?.toJson(),
  'role': instance.role,
  'employeeCode': ?instance.employeeCode,
  'readAt': instance.readAt?.toIso8601String(),
  'acked': ?instance.acked,
  'ackedAt': ?instance.ackedAt?.toIso8601String(),
};

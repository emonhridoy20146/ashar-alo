// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_notice.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfNotice _$MfNoticeFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfNotice', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['id', 'title', 'body', 'requireAck', 'createdAt'],
      );
      final val = MfNotice(
        id: $checkedConvert('id', (v) => v as String),
        title: $checkedConvert(
          'title',
          (v) => MfName.fromJson(v as Map<String, dynamic>),
        ),
        body: $checkedConvert(
          'body',
          (v) => MfName.fromJson(v as Map<String, dynamic>),
        ),
        branchIds: $checkedConvert(
          'branchIds',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
        roles: $checkedConvert(
          'roles',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
        requireAck: $checkedConvert('requireAck', (v) => v as bool),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => DateTime.parse(v as String),
        ),
        acked: $checkedConvert('acked', (v) => v as bool?),
        priority: $checkedConvert(
          'priority',
          (v) => $enumDecodeNullable(_$MfNoticePriorityEnumEnumMap, v),
        ),
        expiresAt: $checkedConvert(
          'expiresAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        userIds: $checkedConvert(
          'userIds',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
        audience: $checkedConvert(
          'audience',
          (v) => v == null
              ? null
              : MfNoticeAudience.fromJson(v as Map<String, dynamic>),
        ),
        expired: $checkedConvert('expired', (v) => v as bool?),
        createdBy: $checkedConvert(
          'createdBy',
          (v) => v == null
              ? null
              : MfNoticeCreatedBy.fromJson(v as Map<String, dynamic>),
        ),
        recipientCount: $checkedConvert(
          'recipientCount',
          (v) => (v as num?)?.toInt(),
        ),
        ackCount: $checkedConvert('ackCount', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$MfNoticeToJson(MfNotice instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title.toJson(),
  'body': instance.body.toJson(),
  'branchIds': ?instance.branchIds,
  'roles': ?instance.roles,
  'requireAck': instance.requireAck,
  'createdAt': instance.createdAt.toIso8601String(),
  'acked': ?instance.acked,
  'priority': ?_$MfNoticePriorityEnumEnumMap[instance.priority],
  'expiresAt': ?instance.expiresAt?.toIso8601String(),
  'userIds': ?instance.userIds,
  'audience': ?instance.audience?.toJson(),
  'expired': ?instance.expired,
  'createdBy': ?instance.createdBy?.toJson(),
  'recipientCount': ?instance.recipientCount,
  'ackCount': ?instance.ackCount,
};

const _$MfNoticePriorityEnumEnumMap = {
  MfNoticePriorityEnum.normal: 'normal',
  MfNoticePriorityEnum.important: 'important',
  MfNoticePriorityEnum.urgent: 'urgent',
};

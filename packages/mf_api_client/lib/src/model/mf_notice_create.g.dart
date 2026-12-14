// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_notice_create.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfNoticeCreate _$MfNoticeCreateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfNoticeCreate', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['title', 'body']);
      final val = MfNoticeCreate(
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
        userIds: $checkedConvert(
          'userIds',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
        requireAck: $checkedConvert('requireAck', (v) => v as bool?),
        priority: $checkedConvert(
          'priority',
          (v) => $enumDecodeNullable(_$MfNoticeCreatePriorityEnumEnumMap, v),
        ),
        expiresAt: $checkedConvert(
          'expiresAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfNoticeCreateToJson(MfNoticeCreate instance) =>
    <String, dynamic>{
      'title': instance.title.toJson(),
      'body': instance.body.toJson(),
      'branchIds': ?instance.branchIds,
      'roles': ?instance.roles,
      'userIds': ?instance.userIds,
      'requireAck': ?instance.requireAck,
      'priority': ?_$MfNoticeCreatePriorityEnumEnumMap[instance.priority],
      'expiresAt': ?instance.expiresAt?.toIso8601String(),
    };

const _$MfNoticeCreatePriorityEnumEnumMap = {
  MfNoticeCreatePriorityEnum.normal: 'normal',
  MfNoticeCreatePriorityEnum.important: 'important',
  MfNoticeCreatePriorityEnum.urgent: 'urgent',
};

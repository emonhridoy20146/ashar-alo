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
};

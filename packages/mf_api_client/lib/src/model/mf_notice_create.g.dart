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
        requireAck: $checkedConvert('requireAck', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$MfNoticeCreateToJson(MfNoticeCreate instance) =>
    <String, dynamic>{
      'title': instance.title.toJson(),
      'body': instance.body.toJson(),
      'branchIds': ?instance.branchIds,
      'roles': ?instance.roles,
      'requireAck': ?instance.requireAck,
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_notice_created_by.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfNoticeCreatedBy _$MfNoticeCreatedByFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfNoticeCreatedBy', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['id']);
      final val = MfNoticeCreatedBy(
        id: $checkedConvert('id', (v) => v as String),
        name: $checkedConvert(
          'name',
          (v) => v == null ? null : MfName.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfNoticeCreatedByToJson(MfNoticeCreatedBy instance) =>
    <String, dynamic>{'id': instance.id, 'name': ?instance.name?.toJson()};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_notice_audience.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfNoticeAudience _$MfNoticeAudienceFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfNoticeAudience', json, ($checkedConvert) {
      final val = MfNoticeAudience(
        kind: $checkedConvert(
          'kind',
          (v) => $enumDecodeNullable(_$MfNoticeAudienceKindEnumEnumMap, v),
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
      );
      return val;
    });

Map<String, dynamic> _$MfNoticeAudienceToJson(MfNoticeAudience instance) =>
    <String, dynamic>{
      'kind': ?_$MfNoticeAudienceKindEnumEnumMap[instance.kind],
      'branchIds': ?instance.branchIds,
      'roles': ?instance.roles,
      'userIds': ?instance.userIds,
    };

const _$MfNoticeAudienceKindEnumEnumMap = {
  MfNoticeAudienceKindEnum.all: 'all',
  MfNoticeAudienceKindEnum.branch: 'branch',
  MfNoticeAudienceKindEnum.role: 'role',
  MfNoticeAudienceKindEnum.users: 'users',
};

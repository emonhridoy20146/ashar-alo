// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_samity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSamity _$MfSamityFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfSamity', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'id',
          'branchId',
          'branch',
          'code',
          'name',
          'active',
          'memberCount',
          'userCount',
          'version',
          'createdAt',
        ],
      );
      final val = MfSamity(
        id: $checkedConvert('id', (v) => v as String),
        branchId: $checkedConvert('branchId', (v) => v as String),
        branch: $checkedConvert(
          'branch',
          (v) => MfBranchRef.fromJson(v as Map<String, dynamic>),
        ),
        code: $checkedConvert('code', (v) => v as String),
        name: $checkedConvert(
          'name',
          (v) => MfName.fromJson(v as Map<String, dynamic>),
        ),
        note: $checkedConvert('note', (v) => v as String?),
        active: $checkedConvert('active', (v) => v as bool),
        memberCount: $checkedConvert('memberCount', (v) => (v as num).toInt()),
        userCount: $checkedConvert('userCount', (v) => (v as num).toInt()),
        version: $checkedConvert('version', (v) => (v as num).toInt()),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfSamityToJson(MfSamity instance) => <String, dynamic>{
  'id': instance.id,
  'branchId': instance.branchId,
  'branch': instance.branch.toJson(),
  'code': instance.code,
  'name': instance.name.toJson(),
  'note': ?instance.note,
  'active': instance.active,
  'memberCount': instance.memberCount,
  'userCount': instance.userCount,
  'version': instance.version,
  'createdAt': instance.createdAt.toIso8601String(),
};

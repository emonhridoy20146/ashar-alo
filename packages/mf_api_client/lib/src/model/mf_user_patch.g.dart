// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_user_patch.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfUserPatch _$MfUserPatchFromJson(Map<String, dynamic> json) => $checkedCreate(
  'MfUserPatch',
  json,
  ($checkedConvert) {
    final val = MfUserPatch(
      name: $checkedConvert(
        'name',
        (v) => v == null ? null : MfName.fromJson(v as Map<String, dynamic>),
      ),
      phone: $checkedConvert('phone', (v) => v as String?),
      username: $checkedConvert('username', (v) => v as String?),
      role: $checkedConvert('role', (v) => v as String?),
      branchIds: $checkedConvert(
        'branchIds',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
      ),
      employeeCode: $checkedConvert('employeeCode', (v) => v as String?),
      linkedFosUserId: $checkedConvert('linkedFosUserId', (v) => v as String?),
    );
    return val;
  },
);

Map<String, dynamic> _$MfUserPatchToJson(MfUserPatch instance) =>
    <String, dynamic>{
      'name': ?instance.name?.toJson(),
      'phone': ?instance.phone,
      'username': ?instance.username,
      'role': ?instance.role,
      'branchIds': ?instance.branchIds,
      'employeeCode': ?instance.employeeCode,
      'linkedFosUserId': ?instance.linkedFosUserId,
    };

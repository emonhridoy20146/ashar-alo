// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfUser _$MfUserFromJson(Map<String, dynamic> json) => $checkedCreate(
  'MfUser',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'id',
        'name',
        'phone',
        'role',
        'branchIds',
        'employeeCode',
        'active',
      ],
    );
    final val = MfUser(
      id: $checkedConvert('id', (v) => v as String),
      name: $checkedConvert(
        'name',
        (v) => MfName.fromJson(v as Map<String, dynamic>),
      ),
      phone: $checkedConvert('phone', (v) => v as String),
      username: $checkedConvert('username', (v) => v as String?),
      role: $checkedConvert('role', (v) => v as String),
      branchIds: $checkedConvert(
        'branchIds',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
      employeeCode: $checkedConvert('employeeCode', (v) => v as String),
      active: $checkedConvert('active', (v) => v as bool),
      linkedFosUserId: $checkedConvert('linkedFosUserId', (v) => v as String?),
      lastLoginAt: $checkedConvert(
        'lastLoginAt',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      device: $checkedConvert(
        'device',
        (v) =>
            v == null ? null : MfUserDevice.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
);

Map<String, dynamic> _$MfUserToJson(MfUser instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name.toJson(),
  'phone': instance.phone,
  'username': ?instance.username,
  'role': instance.role,
  'branchIds': instance.branchIds,
  'employeeCode': instance.employeeCode,
  'active': instance.active,
  'linkedFosUserId': ?instance.linkedFosUserId,
  'lastLoginAt': ?instance.lastLoginAt?.toIso8601String(),
  'device': ?instance.device?.toJson(),
};

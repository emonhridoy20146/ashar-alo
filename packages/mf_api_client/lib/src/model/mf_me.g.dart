// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_me.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfMe _$MfMeFromJson(Map<String, dynamic> json) => $checkedCreate('MfMe', json, (
  $checkedConvert,
) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'name',
      'role',
      'branches',
      'homeBranchId',
      'permissions',
      'flags',
      'attendanceRequired',
      'mustChangePassword',
      'locale',
      'linkedFos',
    ],
  );
  final val = MfMe(
    id: $checkedConvert('id', (v) => v as String),
    name: $checkedConvert(
      'name',
      (v) => MfName.fromJson(v as Map<String, dynamic>),
    ),
    role: $checkedConvert('role', (v) => $enumDecode(_$MfMeRoleEnumEnumMap, v)),
    samityIds: $checkedConvert(
      'samityIds',
      (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
    ),
    branches: $checkedConvert(
      'branches',
      (v) => (v as List<dynamic>)
          .map((e) => MfBranchRef.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    homeBranchId: $checkedConvert('homeBranchId', (v) => v as String),
    permissions: $checkedConvert(
      'permissions',
      (v) => (v as List<dynamic>).map((e) => e as String).toList(),
    ),
    flags: $checkedConvert('flags', (v) => Map<String, bool>.from(v as Map)),
    attendanceRequired: $checkedConvert('attendanceRequired', (v) => v as bool),
    mustChangePassword: $checkedConvert('mustChangePassword', (v) => v as bool),
    locale: $checkedConvert(
      'locale',
      (v) => $enumDecode(_$MfMeLocaleEnumEnumMap, v),
    ),
    digits: $checkedConvert(
      'digits',
      (v) => $enumDecodeNullable(_$MfMeDigitsEnumEnumMap, v),
    ),
    linkedFos: $checkedConvert('linkedFos', (v) => v as bool),
  );
  return val;
});

Map<String, dynamic> _$MfMeToJson(MfMe instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name.toJson(),
  'role': _$MfMeRoleEnumEnumMap[instance.role]!,
  'samityIds': ?instance.samityIds,
  'branches': instance.branches.map((e) => e.toJson()).toList(),
  'homeBranchId': instance.homeBranchId,
  'permissions': instance.permissions,
  'flags': instance.flags,
  'attendanceRequired': instance.attendanceRequired,
  'mustChangePassword': instance.mustChangePassword,
  'locale': _$MfMeLocaleEnumEnumMap[instance.locale]!,
  'digits': ?_$MfMeDigitsEnumEnumMap[instance.digits],
  'linkedFos': instance.linkedFos,
};

const _$MfMeRoleEnumEnumMap = {
  MfMeRoleEnum.superAdmin: 'mf_super_admin',
  MfMeRoleEnum.areaManager: 'mf_area_manager',
  MfMeRoleEnum.branchManager: 'mf_branch_manager',
  MfMeRoleEnum.fieldStaff: 'mf_field_staff',
  MfMeRoleEnum.viewer: 'mf_viewer',
};

const _$MfMeLocaleEnumEnumMap = {
  MfMeLocaleEnum.bn: 'bn',
  MfMeLocaleEnum.en: 'en',
};

const _$MfMeDigitsEnumEnumMap = {
  MfMeDigitsEnum.bn: 'bn',
  MfMeDigitsEnum.en: 'en',
};

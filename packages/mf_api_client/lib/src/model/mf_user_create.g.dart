// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_user_create.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfUserCreate _$MfUserCreateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfUserCreate', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'name',
          'phone',
          'role',
          'branchIds',
          'employeeCode',
        ],
      );
      final val = MfUserCreate(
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
      );
      return val;
    });

Map<String, dynamic> _$MfUserCreateToJson(MfUserCreate instance) =>
    <String, dynamic>{
      'name': instance.name.toJson(),
      'phone': instance.phone,
      'username': ?instance.username,
      'role': instance.role,
      'branchIds': instance.branchIds,
      'employeeCode': instance.employeeCode,
    };

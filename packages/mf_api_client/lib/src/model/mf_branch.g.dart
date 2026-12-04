// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_branch.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfBranch _$MfBranchFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfBranch', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['id', 'code', 'name', 'active', 'codeLocked'],
      );
      final val = MfBranch(
        id: $checkedConvert('id', (v) => v as String),
        code: $checkedConvert('code', (v) => v as String),
        name: $checkedConvert(
          'name',
          (v) => MfName.fromJson(v as Map<String, dynamic>),
        ),
        address: $checkedConvert('address', (v) => v as String?),
        phone: $checkedConvert('phone', (v) => v as String?),
        district: $checkedConvert('district', (v) => v as String?),
        upazila: $checkedConvert('upazila', (v) => v as String?),
        location: $checkedConvert(
          'location',
          (v) => v == null ? null : MfPoint.fromJson(v as Map<String, dynamic>),
        ),
        defaultShiftId: $checkedConvert('defaultShiftId', (v) => v as String?),
        weeklyOffDays: $checkedConvert(
          'weeklyOffDays',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
        active: $checkedConvert('active', (v) => v as bool),
        codeLocked: $checkedConvert('codeLocked', (v) => v as bool),
        version: $checkedConvert('version', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

Map<String, dynamic> _$MfBranchToJson(MfBranch instance) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'name': instance.name.toJson(),
  'address': ?instance.address,
  'phone': ?instance.phone,
  'district': ?instance.district,
  'upazila': ?instance.upazila,
  'location': ?instance.location?.toJson(),
  'defaultShiftId': ?instance.defaultShiftId,
  'weeklyOffDays': ?instance.weeklyOffDays,
  'active': instance.active,
  'codeLocked': instance.codeLocked,
  'version': ?instance.version,
};

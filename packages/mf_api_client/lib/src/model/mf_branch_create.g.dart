// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_branch_create.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfBranchCreate _$MfBranchCreateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfBranchCreate', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['code', 'name']);
      final val = MfBranchCreate(
        code: $checkedConvert('code', (v) => v as String),
        name: $checkedConvert(
          'name',
          (v) => MfName.fromJson(v as Map<String, dynamic>),
        ),
        address: $checkedConvert('address', (v) => v as String?),
        phone: $checkedConvert('phone', (v) => v as String?),
        district: $checkedConvert('district', (v) => v as String?),
        upazila: $checkedConvert('upazila', (v) => v as String?),
        defaultShiftId: $checkedConvert('defaultShiftId', (v) => v as String?),
        weeklyOffDays: $checkedConvert(
          'weeklyOffDays',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfBranchCreateToJson(MfBranchCreate instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name.toJson(),
      'address': ?instance.address,
      'phone': ?instance.phone,
      'district': ?instance.district,
      'upazila': ?instance.upazila,
      'defaultShiftId': ?instance.defaultShiftId,
      'weeklyOffDays': ?instance.weeklyOffDays,
    };

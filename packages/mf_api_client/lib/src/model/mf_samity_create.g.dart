// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_samity_create.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSamityCreate _$MfSamityCreateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfSamityCreate', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['branchId', 'code', 'name']);
      final val = MfSamityCreate(
        branchId: $checkedConvert('branchId', (v) => v as String),
        code: $checkedConvert('code', (v) => v as String),
        name: $checkedConvert(
          'name',
          (v) => MfName.fromJson(v as Map<String, dynamic>),
        ),
        note: $checkedConvert('note', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfSamityCreateToJson(MfSamityCreate instance) =>
    <String, dynamic>{
      'branchId': instance.branchId,
      'code': instance.code,
      'name': instance.name.toJson(),
      'note': ?instance.note,
    };

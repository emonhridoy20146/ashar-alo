// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_branch_ref.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfBranchRef _$MfBranchRefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfBranchRef', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['id', 'code', 'name']);
      final val = MfBranchRef(
        id: $checkedConvert('id', (v) => v as String),
        code: $checkedConvert('code', (v) => v as String),
        name: $checkedConvert(
          'name',
          (v) => v == null ? null : MfName.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfBranchRefToJson(MfBranchRef instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name?.toJson(),
    };

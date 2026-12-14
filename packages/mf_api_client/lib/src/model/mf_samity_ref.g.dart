// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_samity_ref.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSamityRef _$MfSamityRefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfSamityRef', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['id', 'code', 'name']);
      final val = MfSamityRef(
        id: $checkedConvert('id', (v) => v as String),
        code: $checkedConvert('code', (v) => v as String),
        name: $checkedConvert(
          'name',
          (v) => v == null ? null : MfName.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfSamityRefToJson(MfSamityRef instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name?.toJson(),
    };

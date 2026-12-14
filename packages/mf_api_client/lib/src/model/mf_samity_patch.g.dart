// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_samity_patch.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSamityPatch _$MfSamityPatchFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfSamityPatch', json, ($checkedConvert) {
      final val = MfSamityPatch(
        name: $checkedConvert(
          'name',
          (v) => v == null ? null : MfName.fromJson(v as Map<String, dynamic>),
        ),
        note: $checkedConvert('note', (v) => v as String?),
        active: $checkedConvert('active', (v) => v as bool?),
      );
      return val;
    });

Map<String, dynamic> _$MfSamityPatchToJson(MfSamityPatch instance) =>
    <String, dynamic>{
      'name': ?instance.name?.toJson(),
      'note': ?instance.note,
      'active': ?instance.active,
    };

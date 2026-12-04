// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_permission_def.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPermissionDef _$MfPermissionDefFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPermissionDef', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['key']);
      final val = MfPermissionDef(
        key: $checkedConvert('key', (v) => v as String),
        description: $checkedConvert(
          'description',
          (v) => v == null ? null : MfName.fromJson(v as Map<String, dynamic>),
        ),
        defaults: $checkedConvert(
          'defaults',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as Object),
          ),
        ),
        neverFor: $checkedConvert(
          'neverFor',
          (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfPermissionDefToJson(MfPermissionDef instance) =>
    <String, dynamic>{
      'key': instance.key,
      'description': ?instance.description?.toJson(),
      'defaults': ?instance.defaults,
      'neverFor': ?instance.neverFor,
    };

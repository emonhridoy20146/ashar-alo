// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_place_patch.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPlacePatch _$MfPlacePatchFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPlacePatch', json, ($checkedConvert) {
      final val = MfPlacePatch(
        name: $checkedConvert('name', (v) => v as String?),
        note: $checkedConvert('note', (v) => v as String?),
        icon: $checkedConvert('icon', (v) => v as String?),
        location: $checkedConvert(
          'location',
          (v) => v == null ? null : MfPoint.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfPlacePatchToJson(MfPlacePatch instance) =>
    <String, dynamic>{
      'name': ?instance.name,
      'note': ?instance.note,
      'icon': ?instance.icon,
      'location': ?instance.location?.toJson(),
    };

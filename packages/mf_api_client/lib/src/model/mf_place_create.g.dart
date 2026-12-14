// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_place_create.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPlaceCreate _$MfPlaceCreateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPlaceCreate', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['name', 'icon', 'location']);
      final val = MfPlaceCreate(
        clientId: $checkedConvert('clientId', (v) => v as String?),
        name: $checkedConvert('name', (v) => v as String),
        note: $checkedConvert('note', (v) => v as String?),
        icon: $checkedConvert('icon', (v) => v as String),
        location: $checkedConvert(
          'location',
          (v) => MfPoint.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfPlaceCreateToJson(MfPlaceCreate instance) =>
    <String, dynamic>{
      'clientId': ?instance.clientId,
      'name': instance.name,
      'note': ?instance.note,
      'icon': instance.icon,
      'location': instance.location.toJson(),
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_point.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPoint _$MfPointFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPoint', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['lat', 'lng']);
      final val = MfPoint(
        lat: $checkedConvert('lat', (v) => v as num),
        lng: $checkedConvert('lng', (v) => v as num),
      );
      return val;
    });

Map<String, dynamic> _$MfPointToJson(MfPoint instance) => <String, dynamic>{
  'lat': instance.lat,
  'lng': instance.lng,
};

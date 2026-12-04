// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_location_points_points_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLocationPointsPointsInner _$MfLocationPointsPointsInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfLocationPointsPointsInner', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['t', 'lat', 'lng', 'acc', 'mock']);
  final val = MfLocationPointsPointsInner(
    t: $checkedConvert('t', (v) => DateTime.parse(v as String)),
    lat: $checkedConvert('lat', (v) => v as num),
    lng: $checkedConvert('lng', (v) => v as num),
    acc: $checkedConvert('acc', (v) => v as num),
    spd: $checkedConvert('spd', (v) => v as num?),
    hdg: $checkedConvert('hdg', (v) => v as num?),
    alt: $checkedConvert('alt', (v) => v as num?),
    act: $checkedConvert('act', (v) => v as String?),
    bat: $checkedConvert('bat', (v) => v as num?),
    chg: $checkedConvert('chg', (v) => v as bool?),
    mock: $checkedConvert('mock', (v) => v as bool),
  );
  return val;
});

Map<String, dynamic> _$MfLocationPointsPointsInnerToJson(
  MfLocationPointsPointsInner instance,
) => <String, dynamic>{
  't': instance.t.toIso8601String(),
  'lat': instance.lat,
  'lng': instance.lng,
  'acc': instance.acc,
  'spd': ?instance.spd,
  'hdg': ?instance.hdg,
  'alt': ?instance.alt,
  'act': ?instance.act,
  'bat': ?instance.bat,
  'chg': ?instance.chg,
  'mock': instance.mock,
};

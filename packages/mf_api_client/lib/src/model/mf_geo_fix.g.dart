// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_geo_fix.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfGeoFix _$MfGeoFixFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfGeoFix', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['lat', 'lng', 'accuracyM', 'mock', 'at'],
      );
      final val = MfGeoFix(
        lat: $checkedConvert('lat', (v) => v as num),
        lng: $checkedConvert('lng', (v) => v as num),
        accuracyM: $checkedConvert('accuracyM', (v) => v as num),
        mock: $checkedConvert('mock', (v) => v as bool),
        at: $checkedConvert('at', (v) => DateTime.parse(v as String)),
        provider: $checkedConvert(
          'provider',
          (v) => $enumDecodeNullable(_$MfGeoFixProviderEnumEnumMap, v),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfGeoFixToJson(MfGeoFix instance) => <String, dynamic>{
  'lat': instance.lat,
  'lng': instance.lng,
  'accuracyM': instance.accuracyM,
  'mock': instance.mock,
  'at': instance.at.toIso8601String(),
  'provider': ?_$MfGeoFixProviderEnumEnumMap[instance.provider],
};

const _$MfGeoFixProviderEnumEnumMap = {
  MfGeoFixProviderEnum.gps: 'gps',
  MfGeoFixProviderEnum.network: 'network',
  MfGeoFixProviderEnum.fused: 'fused',
};

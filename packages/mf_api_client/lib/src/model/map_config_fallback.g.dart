// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'map_config_fallback.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MapConfigFallback _$MapConfigFallbackFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MapConfigFallback', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'provider',
          'tileUrl',
          'styleUrl',
          'attribution',
          'minZoom',
          'maxZoom',
        ],
      );
      final val = MapConfigFallback(
        provider: $checkedConvert(
          'provider',
          (v) => $enumDecode(_$MapConfigFallbackProviderEnumEnumMap, v),
        ),
        tileUrl: $checkedConvert('tileUrl', (v) => v as String),
        styleUrl: $checkedConvert('styleUrl', (v) => v),
        attribution: $checkedConvert('attribution', (v) => v as String),
        minZoom: $checkedConvert('minZoom', (v) => (v as num).toInt()),
        maxZoom: $checkedConvert('maxZoom', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$MapConfigFallbackToJson(MapConfigFallback instance) =>
    <String, dynamic>{
      'provider': _$MapConfigFallbackProviderEnumEnumMap[instance.provider]!,
      'tileUrl': instance.tileUrl,
      'styleUrl': instance.styleUrl,
      'attribution': instance.attribution,
      'minZoom': instance.minZoom,
      'maxZoom': instance.maxZoom,
    };

const _$MapConfigFallbackProviderEnumEnumMap = {
  MapConfigFallbackProviderEnum.osm: 'osm',
};

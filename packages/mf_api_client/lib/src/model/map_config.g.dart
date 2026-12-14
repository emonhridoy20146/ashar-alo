// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'map_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MapConfig _$MapConfigFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MapConfig', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'client',
          'configuredProvider',
          'provider',
          'tileUrl',
          'styleUrl',
          'attribution',
          'minZoom',
          'maxZoom',
          'problem',
          'offline',
          'fallback',
        ],
      );
      final val = MapConfig(
        client: $checkedConvert(
          'client',
          (v) => $enumDecode(_$MapConfigClientEnumEnumMap, v),
        ),
        configuredProvider: $checkedConvert(
          'configuredProvider',
          (v) => $enumDecode(_$MapProviderIdEnumMap, v),
        ),
        provider: $checkedConvert(
          'provider',
          (v) => $enumDecode(_$MapProviderIdEnumMap, v),
        ),
        tileUrl: $checkedConvert('tileUrl', (v) => v as String?),
        styleUrl: $checkedConvert('styleUrl', (v) => v as String?),
        attribution: $checkedConvert('attribution', (v) => v as String),
        minZoom: $checkedConvert('minZoom', (v) => (v as num).toInt()),
        maxZoom: $checkedConvert('maxZoom', (v) => (v as num).toInt()),
        problem: $checkedConvert(
          'problem',
          (v) => $enumDecodeNullable(_$MapConfigProblemEnumEnumMap, v),
        ),
        offline: $checkedConvert(
          'offline',
          (v) => MapConfigOffline.fromJson(v as Map<String, dynamic>),
        ),
        fallback: $checkedConvert(
          'fallback',
          (v) => MapConfigFallback.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MapConfigToJson(MapConfig instance) => <String, dynamic>{
  'client': _$MapConfigClientEnumEnumMap[instance.client]!,
  'configuredProvider': _$MapProviderIdEnumMap[instance.configuredProvider]!,
  'provider': _$MapProviderIdEnumMap[instance.provider]!,
  'tileUrl': instance.tileUrl,
  'styleUrl': instance.styleUrl,
  'attribution': instance.attribution,
  'minZoom': instance.minZoom,
  'maxZoom': instance.maxZoom,
  'problem': _$MapConfigProblemEnumEnumMap[instance.problem],
  'offline': instance.offline.toJson(),
  'fallback': instance.fallback.toJson(),
};

const _$MapConfigClientEnumEnumMap = {
  MapConfigClientEnum.web: 'web',
  MapConfigClientEnum.app: 'app',
};

const _$MapProviderIdEnumMap = {
  MapProviderId.osm: 'osm',
  MapProviderId.barikoi: 'barikoi',
  MapProviderId.google: 'google',
  MapProviderId.maptiler: 'maptiler',
  MapProviderId.custom: 'custom',
};

const _$MapConfigProblemEnumEnumMap = {
  MapConfigProblemEnum.KEY_MISSING: 'KEY_MISSING',
  MapConfigProblemEnum.PROVIDER_UNAVAILABLE: 'PROVIDER_UNAVAILABLE',
};

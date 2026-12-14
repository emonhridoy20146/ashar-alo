// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'map_config_offline.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MapConfigOffline _$MapConfigOfflineFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MapConfigOffline', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['allowed', 'maxAreaKm2', 'maxZoom']);
  final val = MapConfigOffline(
    allowed: $checkedConvert('allowed', (v) => v as bool),
    maxAreaKm2: $checkedConvert('maxAreaKm2', (v) => (v as num).toInt()),
    maxZoom: $checkedConvert('maxZoom', (v) => (v as num).toInt()),
    downloadUrl: $checkedConvert('downloadUrl', (v) => v as String?),
    maxTiles: $checkedConvert('maxTiles', (v) => (v as num?)?.toInt()),
    maxRequestsPerSecond: $checkedConvert(
      'maxRequestsPerSecond',
      (v) => (v as num?)?.toInt(),
    ),
    refreshDays: $checkedConvert('refreshDays', (v) => (v as num?)?.toInt()),
    termsNote: $checkedConvert(
      'termsNote',
      (v) => v == null ? null : I18nText.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$MapConfigOfflineToJson(MapConfigOffline instance) =>
    <String, dynamic>{
      'allowed': instance.allowed,
      'maxAreaKm2': instance.maxAreaKm2,
      'maxZoom': instance.maxZoom,
      'downloadUrl': ?instance.downloadUrl,
      'maxTiles': ?instance.maxTiles,
      'maxRequestsPerSecond': ?instance.maxRequestsPerSecond,
      'refreshDays': ?instance.refreshDays,
      'termsNote': ?instance.termsNote?.toJson(),
    };

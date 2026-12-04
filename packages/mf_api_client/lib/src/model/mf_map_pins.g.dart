// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_map_pins.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfMapPins _$MfMapPinsFromJson(Map<String, dynamic> json) => $checkedCreate(
  'MfMapPins',
  json,
  ($checkedConvert) {
    $checkKeys(json, requiredKeys: const ['pins']);
    final val = MfMapPins(
      pins: $checkedConvert(
        'pins',
        (v) => (v as List<dynamic>)
            .map((e) => MfMapPinsPinsInner.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      clusters: $checkedConvert(
        'clusters',
        (v) => (v as List<dynamic>?)
            ?.map(
              (e) => (e as Map<String, dynamic>).map(
                (k, e) => MapEntry(k, e as Object),
              ),
            )
            .toList(),
      ),
    );
    return val;
  },
);

Map<String, dynamic> _$MfMapPinsToJson(MfMapPins instance) => <String, dynamic>{
  'pins': instance.pins.map((e) => e.toJson()).toList(),
  'clusters': ?instance.clusters,
};

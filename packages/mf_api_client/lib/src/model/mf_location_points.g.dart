// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_location_points.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLocationPoints _$MfLocationPointsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfLocationPoints', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['deviceId', 'points']);
      final val = MfLocationPoints(
        deviceId: $checkedConvert('deviceId', (v) => v as String),
        points: $checkedConvert(
          'points',
          (v) => (v as List<dynamic>)
              .map(
                (e) => MfLocationPointsPointsInner.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList(),
        ),
        states: $checkedConvert(
          'states',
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
    });

Map<String, dynamic> _$MfLocationPointsToJson(MfLocationPoints instance) =>
    <String, dynamic>{
      'deviceId': instance.deviceId,
      'points': instance.points.map((e) => e.toJson()).toList(),
      'states': ?instance.states,
    };

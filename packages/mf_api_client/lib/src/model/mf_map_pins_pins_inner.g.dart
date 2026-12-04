// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_map_pins_pins_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfMapPinsPinsInner _$MfMapPinsPinsInnerFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfMapPinsPinsInner', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['id', 'point', 'payState', 'name']);
      final val = MfMapPinsPinsInner(
        id: $checkedConvert('id', (v) => v as String),
        point: $checkedConvert(
          'point',
          (v) => MfPoint.fromJson(v as Map<String, dynamic>),
        ),
        payState: $checkedConvert(
          'payState',
          (v) => $enumDecode(_$MfPayStateEnumMap, v),
        ),
        name: $checkedConvert('name', (v) => v as String),
        outstandingPoisha: $checkedConvert(
          'outstandingPoisha',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfMapPinsPinsInnerToJson(MfMapPinsPinsInner instance) =>
    <String, dynamic>{
      'id': instance.id,
      'point': instance.point.toJson(),
      'payState': _$MfPayStateEnumMap[instance.payState]!,
      'name': instance.name,
      'outstandingPoisha': ?instance.outstandingPoisha,
    };

const _$MfPayStateEnumMap = {
  MfPayState.bad: 'bad',
  MfPayState.missedMany: 'missedMany',
  MfPayState.missedOne: 'missedOne',
  MfPayState.dueToday: 'dueToday',
  MfPayState.onTrack: 'onTrack',
  MfPayState.paidOff: 'paidOff',
};

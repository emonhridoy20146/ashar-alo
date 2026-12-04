// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_sync_bootstrap.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSyncBootstrap _$MfSyncBootstrapFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfSyncBootstrap', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['stage', 'items', 'done', 'serverTime'],
      );
      final val = MfSyncBootstrap(
        stage: $checkedConvert('stage', (v) => v as String),
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => MfSyncItem.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        nextCursor: $checkedConvert('nextCursor', (v) => v as String?),
        done: $checkedConvert('done', (v) => v as bool),
        feedSeq: $checkedConvert('feedSeq', (v) => (v as num?)?.toInt()),
        serverTime: $checkedConvert(
          'serverTime',
          (v) => DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfSyncBootstrapToJson(MfSyncBootstrap instance) =>
    <String, dynamic>{
      'stage': instance.stage,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': ?instance.nextCursor,
      'done': instance.done,
      'feedSeq': ?instance.feedSeq,
      'serverTime': instance.serverTime.toIso8601String(),
    };

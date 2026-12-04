// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_sync_push.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSyncPush _$MfSyncPushFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfSyncPush', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['mutations']);
      final val = MfSyncPush(
        deviceState: $checkedConvert(
          'deviceState',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as Object),
          ),
        ),
        mutations: $checkedConvert(
          'mutations',
          (v) => (v as List<dynamic>)
              .map((e) => MfSyncMutation.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfSyncPushToJson(MfSyncPush instance) =>
    <String, dynamic>{
      'deviceState': ?instance.deviceState,
      'mutations': instance.mutations.map((e) => e.toJson()).toList(),
    };

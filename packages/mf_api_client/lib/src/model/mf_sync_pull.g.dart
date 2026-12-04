// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_sync_pull.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSyncPull _$MfSyncPullFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfSyncPull', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['changes', 'hasMore', 'serverTime', 'me'],
  );
  final val = MfSyncPull(
    changes: $checkedConvert(
      'changes',
      (v) => (v as List<dynamic>)
          .map(
            (e) => MfSyncPullChangesInner.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    ),
    nextCursor: $checkedConvert('nextCursor', (v) => v as String?),
    hasMore: $checkedConvert('hasMore', (v) => v as bool),
    serverTime: $checkedConvert(
      'serverTime',
      (v) => DateTime.parse(v as String),
    ),
    me: $checkedConvert('me', (v) => MfMe.fromJson(v as Map<String, dynamic>)),
    settings: $checkedConvert(
      'settings',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
    flags: $checkedConvert(
      'flags',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as bool)),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfSyncPullToJson(MfSyncPull instance) =>
    <String, dynamic>{
      'changes': instance.changes.map((e) => e.toJson()).toList(),
      'nextCursor': ?instance.nextCursor,
      'hasMore': instance.hasMore,
      'serverTime': instance.serverTime.toIso8601String(),
      'me': instance.me.toJson(),
      'settings': ?instance.settings,
      'flags': ?instance.flags,
    };

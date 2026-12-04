// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_sync_push_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSyncPushResponse _$MfSyncPushResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfSyncPushResponse', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['results', 'serverTime']);
      final val = MfSyncPushResponse(
        results: $checkedConvert(
          'results',
          (v) => (v as List<dynamic>)
              .map(
                (e) => MfSyncPushResponseResultsInner.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList(),
        ),
        serverTime: $checkedConvert(
          'serverTime',
          (v) => DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfSyncPushResponseToJson(MfSyncPushResponse instance) =>
    <String, dynamic>{
      'results': instance.results.map((e) => e.toJson()).toList(),
      'serverTime': instance.serverTime.toIso8601String(),
    };

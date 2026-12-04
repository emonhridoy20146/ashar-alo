// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_sync_push_response_results_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSyncPushResponseResultsInner _$MfSyncPushResponseResultsInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfSyncPushResponseResultsInner', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['mutationId', 'status']);
  final val = MfSyncPushResponseResultsInner(
    mutationId: $checkedConvert('mutationId', (v) => v as String),
    status: $checkedConvert(
      'status',
      (v) => $enumDecode(_$MfSyncPushResponseResultsInnerStatusEnumEnumMap, v),
    ),
    entityId: $checkedConvert('entityId', (v) => v as String?),
    code: $checkedConvert('code', (v) => v as String?),
    message: $checkedConvert('message', (v) => v as String?),
    data: $checkedConvert(
      'data',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfSyncPushResponseResultsInnerToJson(
  MfSyncPushResponseResultsInner instance,
) => <String, dynamic>{
  'mutationId': instance.mutationId,
  'status': _$MfSyncPushResponseResultsInnerStatusEnumEnumMap[instance.status]!,
  'entityId': ?instance.entityId,
  'code': ?instance.code,
  'message': ?instance.message,
  'data': ?instance.data,
};

const _$MfSyncPushResponseResultsInnerStatusEnumEnumMap = {
  MfSyncPushResponseResultsInnerStatusEnum.applied: 'applied',
  MfSyncPushResponseResultsInnerStatusEnum.replayed: 'replayed',
  MfSyncPushResponseResultsInnerStatusEnum.conflict: 'conflict',
  MfSyncPushResponseResultsInnerStatusEnum.rejected: 'rejected',
};

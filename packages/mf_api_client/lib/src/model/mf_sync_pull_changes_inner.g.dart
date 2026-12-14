// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_sync_pull_changes_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSyncPullChangesInner _$MfSyncPullChangesInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfSyncPullChangesInner', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['seq', 'entity', 'op', 'id']);
  final val = MfSyncPullChangesInner(
    seq: $checkedConvert('seq', (v) => (v as num).toInt()),
    entity: $checkedConvert(
      'entity',
      (v) => $enumDecode(_$MfSyncItemEntityEnumMap, v),
    ),
    op: $checkedConvert(
      'op',
      (v) => $enumDecode(_$MfSyncPullChangesInnerOpEnumEnumMap, v),
    ),
    id: $checkedConvert('id', (v) => v as String),
    data: $checkedConvert(
      'data',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfSyncPullChangesInnerToJson(
  MfSyncPullChangesInner instance,
) => <String, dynamic>{
  'seq': instance.seq,
  'entity': _$MfSyncItemEntityEnumMap[instance.entity]!,
  'op': _$MfSyncPullChangesInnerOpEnumEnumMap[instance.op]!,
  'id': instance.id,
  'data': ?instance.data,
};

const _$MfSyncItemEntityEnumMap = {
  MfSyncItemEntity.customer: 'customer',
  MfSyncItemEntity.loan: 'loan',
  MfSyncItemEntity.collection: 'collection',
  MfSyncItemEntity.visit: 'visit',
  MfSyncItemEntity.note: 'note',
  MfSyncItemEntity.promise: 'promise',
  MfSyncItemEntity.pinProposal: 'pin_proposal',
  MfSyncItemEntity.attendanceDay: 'attendance_day',
  MfSyncItemEntity.leaveRequest: 'leave_request',
  MfSyncItemEntity.notice: 'notice',
  MfSyncItemEntity.notification: 'notification',
  MfSyncItemEntity.branch: 'branch',
  MfSyncItemEntity.samity: 'samity',
  MfSyncItemEntity.staff: 'staff',
  MfSyncItemEntity.shift: 'shift',
  MfSyncItemEntity.holiday: 'holiday',
  MfSyncItemEntity.place: 'place',
};

const _$MfSyncPullChangesInnerOpEnumEnumMap = {
  MfSyncPullChangesInnerOpEnum.upsert: 'upsert',
  MfSyncPullChangesInnerOpEnum.delete: 'delete',
};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_sync_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSyncItem _$MfSyncItemFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfSyncItem', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['entity', 'id']);
      final val = MfSyncItem(
        entity: $checkedConvert(
          'entity',
          (v) => $enumDecode(_$MfSyncItemEntityEnumMap, v),
        ),
        id: $checkedConvert('id', (v) => v as String),
        data: $checkedConvert(
          'data',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as Object),
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfSyncItemToJson(MfSyncItem instance) =>
    <String, dynamic>{
      'entity': _$MfSyncItemEntityEnumMap[instance.entity]!,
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

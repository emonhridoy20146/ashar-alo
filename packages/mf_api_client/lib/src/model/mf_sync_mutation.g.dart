// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_sync_mutation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSyncMutation _$MfSyncMutationFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfSyncMutation', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['mutationId', 'entity', 'op', 'payload', 'clientTime'],
  );
  final val = MfSyncMutation(
    mutationId: $checkedConvert('mutationId', (v) => v as String),
    entity: $checkedConvert(
      'entity',
      (v) => $enumDecode(_$MfSyncMutationEntityEnumMap, v),
    ),
    op: $checkedConvert('op', (v) => v as String),
    payload: $checkedConvert(
      'payload',
      (v) =>
          (v as Map<String, dynamic>).map((k, e) => MapEntry(k, e as Object)),
    ),
    clientTime: $checkedConvert(
      'clientTime',
      (v) => DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfSyncMutationToJson(MfSyncMutation instance) =>
    <String, dynamic>{
      'mutationId': instance.mutationId,
      'entity': _$MfSyncMutationEntityEnumMap[instance.entity]!,
      'op': instance.op,
      'payload': instance.payload,
      'clientTime': instance.clientTime.toIso8601String(),
    };

const _$MfSyncMutationEntityEnumMap = {
  MfSyncMutationEntity.collection: 'collection',
  MfSyncMutationEntity.visit: 'visit',
  MfSyncMutationEntity.visitCheckout: 'visit_checkout',
  MfSyncMutationEntity.note: 'note',
  MfSyncMutationEntity.promise: 'promise',
  MfSyncMutationEntity.promiseCancel: 'promise_cancel',
  MfSyncMutationEntity.pinProposal: 'pin_proposal',
  MfSyncMutationEntity.customerPhone: 'customer_phone',
  MfSyncMutationEntity.contactAttempt: 'contact_attempt',
  MfSyncMutationEntity.attendanceEvent: 'attendance_event',
  MfSyncMutationEntity.attendanceSelfie: 'attendance_selfie',
  MfSyncMutationEntity.mediaLink: 'media_link',
  MfSyncMutationEntity.noticeAck: 'notice_ack',
  MfSyncMutationEntity.leaveRequest: 'leave_request',
  MfSyncMutationEntity.place: 'place',
  MfSyncMutationEntity.placeEdit: 'place_edit',
};

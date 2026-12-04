// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_leave_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLeaveRequest _$MfLeaveRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfLeaveRequest', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['id', 'userId', 'from', 'to', 'status'],
      );
      final val = MfLeaveRequest(
        id: $checkedConvert('id', (v) => v as String),
        userId: $checkedConvert('userId', (v) => v as String),
        from: $checkedConvert('from', (v) => DateTime.parse(v as String)),
        to: $checkedConvert('to', (v) => DateTime.parse(v as String)),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(_$MfLeaveRequestStatusEnumEnumMap, v),
        ),
        reason: $checkedConvert('reason', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfLeaveRequestToJson(MfLeaveRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'from': instance.from.toIso8601String(),
      'to': instance.to.toIso8601String(),
      'status': _$MfLeaveRequestStatusEnumEnumMap[instance.status]!,
      'reason': ?instance.reason,
    };

const _$MfLeaveRequestStatusEnumEnumMap = {
  MfLeaveRequestStatusEnum.pending: 'pending',
  MfLeaveRequestStatusEnum.approved: 'approved',
  MfLeaveRequestStatusEnum.rejected: 'rejected',
  MfLeaveRequestStatusEnum.cancelled: 'cancelled',
};

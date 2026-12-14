// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_promise_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPromiseDetail _$MfPromiseDetailFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPromiseDetail', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['id', 'clientId']);
      final val = MfPromiseDetail(
        id: $checkedConvert('id', (v) => v as String),
        clientId: $checkedConvert('clientId', (v) => v as String),
        customerId: $checkedConvert('customerId', (v) => v as String?),
        loanId: $checkedConvert('loanId', (v) => v as String?),
        branchId: $checkedConvert('branchId', (v) => v as String?),
        createdBy: $checkedConvert(
          'createdBy',
          (v) =>
              v == null ? null : MfUserRef.fromJson(v as Map<String, dynamic>),
        ),
        customer: $checkedConvert(
          'customer',
          (v) => v == null
              ? null
              : MfPromiseCustomer.fromJson(v as Map<String, dynamic>),
        ),
        branch: $checkedConvert(
          'branch',
          (v) => v == null
              ? null
              : MfPromiseCustomer.fromJson(v as Map<String, dynamic>),
        ),
        promisedDate: $checkedConvert(
          'promisedDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        promisedAmountPoisha: $checkedConvert(
          'promisedAmountPoisha',
          (v) => (v as num?)?.toInt(),
        ),
        status: $checkedConvert(
          'status',
          (v) => $enumDecodeNullable(_$MfPromiseDetailStatusEnumEnumMap, v),
        ),
        paidTowardPoisha: $checkedConvert(
          'paidTowardPoisha',
          (v) => (v as num?)?.toInt(),
        ),
        shortfallPoisha: $checkedConvert(
          'shortfallPoisha',
          (v) => (v as num?)?.toInt(),
        ),
        daysLate: $checkedConvert('daysLate', (v) => (v as num?)?.toInt()),
        followUpOf: $checkedConvert('followUpOf', (v) => v as String?),
        followUpId: $checkedConvert('followUpId', (v) => v as String?),
        chainRootId: $checkedConvert('chainRootId', (v) => v as String?),
        attempt: $checkedConvert('attempt', (v) => (v as num?)?.toInt()),
        note: $checkedConvert('note', (v) => v as String?),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        closedAt: $checkedConvert(
          'closedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        cancelReason: $checkedConvert('cancelReason', (v) => v as String?),
        reasonCode: $checkedConvert('reasonCode', (v) => v as String?),
        cancelledBy: $checkedConvert(
          'cancelledBy',
          (v) =>
              v == null ? null : MfUserRef.fromJson(v as Map<String, dynamic>),
        ),
        resolveNote: $checkedConvert('resolveNote', (v) => v as String?),
        resolvedBy: $checkedConvert(
          'resolvedBy',
          (v) =>
              v == null ? null : MfUserRef.fromJson(v as Map<String, dynamic>),
        ),
        resolvedAt: $checkedConvert(
          'resolvedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        resolvedFrom: $checkedConvert('resolvedFrom', (v) => v as String?),
        chain: $checkedConvert(
          'chain',
          (v) => (v as List<dynamic>?)
              ?.map((e) => MfPromise.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfPromiseDetailToJson(MfPromiseDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'clientId': instance.clientId,
      'customerId': ?instance.customerId,
      'loanId': ?instance.loanId,
      'branchId': ?instance.branchId,
      'createdBy': ?instance.createdBy?.toJson(),
      'customer': ?instance.customer?.toJson(),
      'branch': ?instance.branch?.toJson(),
      'promisedDate': ?instance.promisedDate?.toIso8601String(),
      'promisedAmountPoisha': ?instance.promisedAmountPoisha,
      'status': ?_$MfPromiseDetailStatusEnumEnumMap[instance.status],
      'paidTowardPoisha': ?instance.paidTowardPoisha,
      'shortfallPoisha': ?instance.shortfallPoisha,
      'daysLate': ?instance.daysLate,
      'followUpOf': ?instance.followUpOf,
      'followUpId': ?instance.followUpId,
      'chainRootId': ?instance.chainRootId,
      'attempt': ?instance.attempt,
      'note': ?instance.note,
      'createdAt': ?instance.createdAt?.toIso8601String(),
      'closedAt': ?instance.closedAt?.toIso8601String(),
      'cancelReason': ?instance.cancelReason,
      'reasonCode': ?instance.reasonCode,
      'cancelledBy': ?instance.cancelledBy?.toJson(),
      'resolveNote': ?instance.resolveNote,
      'resolvedBy': ?instance.resolvedBy?.toJson(),
      'resolvedAt': ?instance.resolvedAt?.toIso8601String(),
      'resolvedFrom': ?instance.resolvedFrom,
      'chain': ?instance.chain?.map((e) => e.toJson()).toList(),
    };

const _$MfPromiseDetailStatusEnumEnumMap = {
  MfPromiseDetailStatusEnum.open: 'open',
  MfPromiseDetailStatusEnum.kept: 'kept',
  MfPromiseDetailStatusEnum.partiallyKept: 'partially_kept',
  MfPromiseDetailStatusEnum.broken: 'broken',
  MfPromiseDetailStatusEnum.resolved: 'resolved',
  MfPromiseDetailStatusEnum.cancelled: 'cancelled',
  MfPromiseDetailStatusEnum.superseded: 'superseded',
};

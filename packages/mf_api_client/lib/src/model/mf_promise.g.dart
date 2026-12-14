// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_promise.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPromise _$MfPromiseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPromise', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['id', 'clientId']);
      final val = MfPromise(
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
          (v) => $enumDecodeNullable(_$MfPromiseStatusEnumEnumMap, v),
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
      );
      return val;
    });

Map<String, dynamic> _$MfPromiseToJson(MfPromise instance) => <String, dynamic>{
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
  'status': ?_$MfPromiseStatusEnumEnumMap[instance.status],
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
};

const _$MfPromiseStatusEnumEnumMap = {
  MfPromiseStatusEnum.open: 'open',
  MfPromiseStatusEnum.kept: 'kept',
  MfPromiseStatusEnum.partiallyKept: 'partially_kept',
  MfPromiseStatusEnum.broken: 'broken',
  MfPromiseStatusEnum.resolved: 'resolved',
  MfPromiseStatusEnum.cancelled: 'cancelled',
  MfPromiseStatusEnum.superseded: 'superseded',
};

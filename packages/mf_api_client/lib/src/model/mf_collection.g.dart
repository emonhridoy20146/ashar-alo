// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_collection.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCollection _$MfCollectionFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfCollection', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'id',
          'clientId',
          'customerId',
          'loanId',
          'branchId',
          'collector',
          'amountPoisha',
          'method',
          'receiptNo',
          'recordedAt',
          'deviceTime',
          'receivedAt',
          'businessDate',
          'status',
          'counted',
          'flags',
          'outstandingAfterPoisha',
        ],
      );
      final val = MfCollection(
        id: $checkedConvert('id', (v) => v as String),
        clientId: $checkedConvert('clientId', (v) => v as String),
        customerId: $checkedConvert('customerId', (v) => v as String),
        loanId: $checkedConvert('loanId', (v) => v as String),
        branchId: $checkedConvert('branchId', (v) => v as String),
        collector: $checkedConvert(
          'collector',
          (v) => MfUserRef.fromJson(v as Map<String, dynamic>),
        ),
        customer: $checkedConvert(
          'customer',
          (v) => v == null
              ? null
              : MfCollectionCustomer.fromJson(v as Map<String, dynamic>),
        ),
        amountPoisha: $checkedConvert(
          'amountPoisha',
          (v) => (v as num).toInt(),
        ),
        method: $checkedConvert('method', (v) => v as String),
        transactionRef: $checkedConvert('transactionRef', (v) => v as String?),
        payerName: $checkedConvert('payerName', (v) => v as String?),
        note: $checkedConvert('note', (v) => v as String?),
        receiptNo: $checkedConvert('receiptNo', (v) => v as String),
        physicalReceiptNo: $checkedConvert(
          'physicalReceiptNo',
          (v) => v as String?,
        ),
        recordedAt: $checkedConvert(
          'recordedAt',
          (v) => DateTime.parse(v as String),
        ),
        deviceTime: $checkedConvert(
          'deviceTime',
          (v) => DateTime.parse(v as String),
        ),
        receivedAt: $checkedConvert(
          'receivedAt',
          (v) => DateTime.parse(v as String),
        ),
        businessDate: $checkedConvert(
          'businessDate',
          (v) => DateTime.parse(v as String),
        ),
        geo: $checkedConvert(
          'geo',
          (v) =>
              v == null ? null : MfGeoFix.fromJson(v as Map<String, dynamic>),
        ),
        geoUnavailableReason: $checkedConvert(
          'geoUnavailableReason',
          (v) => v as String?,
        ),
        visitId: $checkedConvert('visitId', (v) => v as String?),
        photoMediaId: $checkedConvert('photoMediaId', (v) => v as String?),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(_$MfCollectionStatusEnumMap, v),
        ),
        counted: $checkedConvert('counted', (v) => v as bool),
        conflictCode: $checkedConvert(
          'conflictCode',
          (v) => $enumDecodeNullable(_$MfCollectionConflictCodeEnumEnumMap, v),
        ),
        resolution: $checkedConvert(
          'resolution',
          (v) => v == null
              ? null
              : MfCollectionResolution.fromJson(v as Map<String, dynamic>),
        ),
        flags: $checkedConvert(
          'flags',
          (v) => (v as List<dynamic>)
              .map((e) => $enumDecode(_$MfCollectionFlagEnumMap, e))
              .toList(),
        ),
        outstandingAfterPoisha: $checkedConvert(
          'outstandingAfterPoisha',
          (v) => (v as num).toInt(),
        ),
        void_: $checkedConvert(
          'void',
          (v) => v == null
              ? null
              : MfCollectionVoid.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    }, fieldKeyMap: const {'void_': 'void'});

Map<String, dynamic> _$MfCollectionToJson(
  MfCollection instance,
) => <String, dynamic>{
  'id': instance.id,
  'clientId': instance.clientId,
  'customerId': instance.customerId,
  'loanId': instance.loanId,
  'branchId': instance.branchId,
  'collector': instance.collector.toJson(),
  'customer': ?instance.customer?.toJson(),
  'amountPoisha': instance.amountPoisha,
  'method': instance.method,
  'transactionRef': ?instance.transactionRef,
  'payerName': ?instance.payerName,
  'note': ?instance.note,
  'receiptNo': instance.receiptNo,
  'physicalReceiptNo': ?instance.physicalReceiptNo,
  'recordedAt': instance.recordedAt.toIso8601String(),
  'deviceTime': instance.deviceTime.toIso8601String(),
  'receivedAt': instance.receivedAt.toIso8601String(),
  'businessDate': instance.businessDate.toIso8601String(),
  'geo': ?instance.geo?.toJson(),
  'geoUnavailableReason': ?instance.geoUnavailableReason,
  'visitId': ?instance.visitId,
  'photoMediaId': ?instance.photoMediaId,
  'status': _$MfCollectionStatusEnumMap[instance.status]!,
  'counted': instance.counted,
  'conflictCode': ?_$MfCollectionConflictCodeEnumEnumMap[instance.conflictCode],
  'resolution': ?instance.resolution?.toJson(),
  'flags': instance.flags.map((e) => _$MfCollectionFlagEnumMap[e]!).toList(),
  'outstandingAfterPoisha': instance.outstandingAfterPoisha,
  'void': ?instance.void_?.toJson(),
};

const _$MfCollectionStatusEnumMap = {
  MfCollectionStatus.received: 'received',
  MfCollectionStatus.verified: 'verified',
  MfCollectionStatus.voided: 'voided',
  MfCollectionStatus.conflict: 'conflict',
  MfCollectionStatus.resolvedApplied: 'resolved_applied',
  MfCollectionStatus.resolvedRefunded: 'resolved_refunded',
  MfCollectionStatus.resolvedVoided: 'resolved_voided',
};

const _$MfCollectionConflictCodeEnumEnumMap = {
  MfCollectionConflictCodeEnum.LOAN_CLOSED: 'LOAN_CLOSED',
  MfCollectionConflictCodeEnum.LOAN_NOT_FOUND: 'LOAN_NOT_FOUND',
  MfCollectionConflictCodeEnum.CUSTOMER_CLOSED: 'CUSTOMER_CLOSED',
  MfCollectionConflictCodeEnum.NOT_IN_SCOPE_AT_RECORD_TIME:
      'NOT_IN_SCOPE_AT_RECORD_TIME',
};

const _$MfCollectionFlagEnumMap = {
  MfCollectionFlag.farFromPin: 'far_from_pin',
  MfCollectionFlag.mockLocation: 'mock_location',
  MfCollectionFlag.noLocation: 'no_location',
  MfCollectionFlag.clockSkew: 'clock_skew',
  MfCollectionFlag.lateSync: 'late_sync',
  MfCollectionFlag.duplicateTxnRef: 'duplicate_txn_ref',
  MfCollectionFlag.largeAmount: 'large_amount',
  MfCollectionFlag.sameDayRepeat: 'same_day_repeat',
  MfCollectionFlag.overpaid: 'overpaid',
};

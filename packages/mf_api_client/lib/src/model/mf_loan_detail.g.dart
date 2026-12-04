// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_loan_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLoanDetail _$MfLoanDetailFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfLoanDetail', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'id',
          'loanNo',
          'customerId',
          'branchId',
          'openingReceivablePoisha',
          'receivableAsOf',
          'takenOn',
          'maturityDate',
          'adjustmentsPoisha',
          'paidPoisha',
          'outstandingPoisha',
          'arrearsPoisha',
          'missedCount',
          'daysOverdue',
          'dueToday',
          'matured',
          'maturedUnpaid',
          'status',
          'version',
          'adjustments',
          'collections',
        ],
      );
      final val = MfLoanDetail(
        id: $checkedConvert('id', (v) => v as String),
        loanNo: $checkedConvert('loanNo', (v) => v as String),
        bookLoanNo: $checkedConvert('bookLoanNo', (v) => v as String?),
        customerId: $checkedConvert('customerId', (v) => v as String),
        branchId: $checkedConvert('branchId', (v) => v as String),
        openingReceivablePoisha: $checkedConvert(
          'openingReceivablePoisha',
          (v) => (v as num).toInt(),
        ),
        receivableAsOf: $checkedConvert(
          'receivableAsOf',
          (v) => DateTime.parse(v as String),
        ),
        principalPoisha: $checkedConvert(
          'principalPoisha',
          (v) => (v as num?)?.toInt(),
        ),
        takenOn: $checkedConvert('takenOn', (v) => DateTime.parse(v as String)),
        maturityDate: $checkedConvert(
          'maturityDate',
          (v) => DateTime.parse(v as String),
        ),
        plan: $checkedConvert(
          'plan',
          (v) =>
              v == null ? null : MfLoanPlan.fromJson(v as Map<String, dynamic>),
        ),
        lines: $checkedConvert(
          'lines',
          (v) => (v as List<dynamic>?)
              ?.map((e) => MfLoanLinesInner.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        adjustmentsPoisha: $checkedConvert(
          'adjustmentsPoisha',
          (v) => (v as num).toInt(),
        ),
        paidPoisha: $checkedConvert('paidPoisha', (v) => (v as num).toInt()),
        outstandingPoisha: $checkedConvert(
          'outstandingPoisha',
          (v) => (v as num).toInt(),
        ),
        arrearsPoisha: $checkedConvert(
          'arrearsPoisha',
          (v) => (v as num).toInt(),
        ),
        missedCount: $checkedConvert('missedCount', (v) => (v as num).toInt()),
        daysOverdue: $checkedConvert('daysOverdue', (v) => (v as num).toInt()),
        dueToday: $checkedConvert('dueToday', (v) => v as bool),
        matured: $checkedConvert('matured', (v) => v as bool),
        maturedUnpaid: $checkedConvert('maturedUnpaid', (v) => v as bool),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(_$MfLoanDetailStatusEnumEnumMap, v),
        ),
        statusReason: $checkedConvert('statusReason', (v) => v as String?),
        writtenOffPoisha: $checkedConvert(
          'writtenOffPoisha',
          (v) => (v as num?)?.toInt(),
        ),
        lastCollectionAt: $checkedConvert(
          'lastCollectionAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        version: $checkedConvert('version', (v) => (v as num).toInt()),
        adjustments: $checkedConvert(
          'adjustments',
          (v) => (v as List<dynamic>)
              .map((e) => MfAdjustment.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        collections: $checkedConvert(
          'collections',
          (v) => (v as List<dynamic>)
              .map((e) => MfCollection.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfLoanDetailToJson(MfLoanDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'loanNo': instance.loanNo,
      'bookLoanNo': ?instance.bookLoanNo,
      'customerId': instance.customerId,
      'branchId': instance.branchId,
      'openingReceivablePoisha': instance.openingReceivablePoisha,
      'receivableAsOf': instance.receivableAsOf.toIso8601String(),
      'principalPoisha': ?instance.principalPoisha,
      'takenOn': instance.takenOn.toIso8601String(),
      'maturityDate': instance.maturityDate.toIso8601String(),
      'plan': ?instance.plan?.toJson(),
      'lines': ?instance.lines?.map((e) => e.toJson()).toList(),
      'adjustmentsPoisha': instance.adjustmentsPoisha,
      'paidPoisha': instance.paidPoisha,
      'outstandingPoisha': instance.outstandingPoisha,
      'arrearsPoisha': instance.arrearsPoisha,
      'missedCount': instance.missedCount,
      'daysOverdue': instance.daysOverdue,
      'dueToday': instance.dueToday,
      'matured': instance.matured,
      'maturedUnpaid': instance.maturedUnpaid,
      'status': _$MfLoanDetailStatusEnumEnumMap[instance.status]!,
      'statusReason': ?instance.statusReason,
      'writtenOffPoisha': ?instance.writtenOffPoisha,
      'lastCollectionAt': ?instance.lastCollectionAt?.toIso8601String(),
      'version': instance.version,
      'adjustments': instance.adjustments.map((e) => e.toJson()).toList(),
      'collections': instance.collections.map((e) => e.toJson()).toList(),
    };

const _$MfLoanDetailStatusEnumEnumMap = {
  MfLoanDetailStatusEnum.active: 'active',
  MfLoanDetailStatusEnum.paidOff: 'paid_off',
  MfLoanDetailStatusEnum.closed: 'closed',
  MfLoanDetailStatusEnum.writtenOff: 'written_off',
  MfLoanDetailStatusEnum.cancelled: 'cancelled',
};

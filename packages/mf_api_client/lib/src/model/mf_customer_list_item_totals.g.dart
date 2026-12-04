// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_customer_list_item_totals.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCustomerListItemTotals _$MfCustomerListItemTotalsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfCustomerListItemTotals', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'activeLoans',
      'outstandingPoisha',
      'arrearsPoisha',
      'daysOverdue',
      'maturedUnpaid',
      'dueTodayPoisha',
    ],
  );
  final val = MfCustomerListItemTotals(
    activeLoans: $checkedConvert('activeLoans', (v) => (v as num).toInt()),
    outstandingPoisha: $checkedConvert(
      'outstandingPoisha',
      (v) => (v as num).toInt(),
    ),
    arrearsPoisha: $checkedConvert('arrearsPoisha', (v) => (v as num).toInt()),
    daysOverdue: $checkedConvert('daysOverdue', (v) => (v as num).toInt()),
    maturedUnpaid: $checkedConvert('maturedUnpaid', (v) => v as bool),
    nextDueDate: $checkedConvert(
      'nextDueDate',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    dueTodayPoisha: $checkedConvert(
      'dueTodayPoisha',
      (v) => (v as num).toInt(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfCustomerListItemTotalsToJson(
  MfCustomerListItemTotals instance,
) => <String, dynamic>{
  'activeLoans': instance.activeLoans,
  'outstandingPoisha': instance.outstandingPoisha,
  'arrearsPoisha': instance.arrearsPoisha,
  'daysOverdue': instance.daysOverdue,
  'maturedUnpaid': instance.maturedUnpaid,
  'nextDueDate': ?instance.nextDueDate?.toIso8601String(),
  'dueTodayPoisha': instance.dueTodayPoisha,
};

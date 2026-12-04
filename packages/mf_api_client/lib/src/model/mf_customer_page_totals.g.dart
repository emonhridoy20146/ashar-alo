// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_customer_page_totals.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCustomerPageTotals _$MfCustomerPageTotalsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfCustomerPageTotals', json, ($checkedConvert) {
  final val = MfCustomerPageTotals(
    outstandingPoisha: $checkedConvert(
      'outstandingPoisha',
      (v) => (v as num?)?.toInt(),
    ),
    arrearsPoisha: $checkedConvert(
      'arrearsPoisha',
      (v) => (v as num?)?.toInt(),
    ),
    customers: $checkedConvert('customers', (v) => (v as num?)?.toInt()),
  );
  return val;
});

Map<String, dynamic> _$MfCustomerPageTotalsToJson(
  MfCustomerPageTotals instance,
) => <String, dynamic>{
  'outstandingPoisha': ?instance.outstandingPoisha,
  'arrearsPoisha': ?instance.arrearsPoisha,
  'customers': ?instance.customers,
};

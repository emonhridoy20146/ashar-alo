// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_customer_create_loan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCustomerCreateLoan _$MfCustomerCreateLoanFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfCustomerCreateLoan', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['openingReceivablePoisha', 'takenOn', 'maturityDate'],
  );
  final val = MfCustomerCreateLoan(
    openingReceivablePoisha: $checkedConvert(
      'openingReceivablePoisha',
      (v) => (v as num).toInt(),
    ),
    receivableAsOf: $checkedConvert(
      'receivableAsOf',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    takenOn: $checkedConvert('takenOn', (v) => DateTime.parse(v as String)),
    maturityDate: $checkedConvert(
      'maturityDate',
      (v) => DateTime.parse(v as String),
    ),
    principalPoisha: $checkedConvert(
      'principalPoisha',
      (v) => (v as num?)?.toInt(),
    ),
    plan: $checkedConvert(
      'plan',
      (v) => v == null
          ? null
          : MfLoanPlanInput.fromJson(v as Map<String, dynamic>),
    ),
    bookLoanNo: $checkedConvert('bookLoanNo', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$MfCustomerCreateLoanToJson(
  MfCustomerCreateLoan instance,
) => <String, dynamic>{
  'openingReceivablePoisha': instance.openingReceivablePoisha,
  'receivableAsOf': ?instance.receivableAsOf?.toIso8601String(),
  'takenOn': instance.takenOn.toIso8601String(),
  'maturityDate': instance.maturityDate.toIso8601String(),
  'principalPoisha': ?instance.principalPoisha,
  'plan': ?instance.plan?.toJson(),
  'bookLoanNo': ?instance.bookLoanNo,
};

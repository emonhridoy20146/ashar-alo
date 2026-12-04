// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_loan_list_item_all_of_customer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLoanListItemAllOfCustomer _$MfLoanListItemAllOfCustomerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfLoanListItemAllOfCustomer', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['id', 'name', 'fatherName', 'code']);
  final val = MfLoanListItemAllOfCustomer(
    id: $checkedConvert('id', (v) => v as String),
    name: $checkedConvert(
      'name',
      (v) => MfName.fromJson(v as Map<String, dynamic>),
    ),
    fatherName: $checkedConvert('fatherName', (v) => v as String),
    code: $checkedConvert('code', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$MfLoanListItemAllOfCustomerToJson(
  MfLoanListItemAllOfCustomer instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name.toJson(),
  'fatherName': instance.fatherName,
  'code': instance.code,
};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_collection_customer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCollectionCustomer _$MfCollectionCustomerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfCollectionCustomer', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['id', 'name', 'code']);
  final val = MfCollectionCustomer(
    id: $checkedConvert('id', (v) => v as String),
    name: $checkedConvert(
      'name',
      (v) => MfName.fromJson(v as Map<String, dynamic>),
    ),
    code: $checkedConvert('code', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$MfCollectionCustomerToJson(
  MfCollectionCustomer instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name.toJson(),
  'code': instance.code,
};

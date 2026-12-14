// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_promise_customer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPromiseCustomer _$MfPromiseCustomerFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPromiseCustomer', json, ($checkedConvert) {
      final val = MfPromiseCustomer(
        id: $checkedConvert('id', (v) => v as String?),
        name: $checkedConvert(
          'name',
          (v) => v == null ? null : MfName.fromJson(v as Map<String, dynamic>),
        ),
        code: $checkedConvert('code', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfPromiseCustomerToJson(MfPromiseCustomer instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'name': ?instance.name?.toJson(),
      'code': ?instance.code,
    };

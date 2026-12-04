// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_customer_phones_add200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCustomerPhonesAdd200Response _$MfCustomerPhonesAdd200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfCustomerPhonesAdd200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['phones']);
  final val = MfCustomerPhonesAdd200Response(
    phones: $checkedConvert(
      'phones',
      (v) => (v as List<dynamic>)
          .map((e) => MfPhone.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfCustomerPhonesAdd200ResponseToJson(
  MfCustomerPhonesAdd200Response instance,
) => <String, dynamic>{
  'phones': instance.phones.map((e) => e.toJson()).toList(),
};

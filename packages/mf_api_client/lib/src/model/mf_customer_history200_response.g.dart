// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_customer_history200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCustomerHistory200Response _$MfCustomerHistory200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfCustomerHistory200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfCustomerHistory200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MfAuditEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfCustomerHistory200ResponseToJson(
  MfCustomerHistory200Response instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

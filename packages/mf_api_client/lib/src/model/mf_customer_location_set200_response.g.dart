// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_customer_location_set200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCustomerLocationSet200Response _$MfCustomerLocationSet200ResponseFromJson(
  Map<String, dynamic> json,
) =>
    $checkedCreate('MfCustomerLocationSet200Response', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['location']);
      final val = MfCustomerLocationSet200Response(
        location: $checkedConvert(
          'location',
          (v) => MfPoint.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfCustomerLocationSet200ResponseToJson(
  MfCustomerLocationSet200Response instance,
) => <String, dynamic>{'location': instance.location.toJson()};

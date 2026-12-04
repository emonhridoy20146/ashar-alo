// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_customer_list_item_location.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCustomerListItemLocation _$MfCustomerListItemLocationFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfCustomerListItemLocation', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['status']);
  final val = MfCustomerListItemLocation(
    status: $checkedConvert(
      'status',
      (v) => $enumDecode(_$MfCustomerListItemLocationStatusEnumEnumMap, v),
    ),
    point: $checkedConvert(
      'point',
      (v) => v == null ? null : MfPoint.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfCustomerListItemLocationToJson(
  MfCustomerListItemLocation instance,
) => <String, dynamic>{
  'status': _$MfCustomerListItemLocationStatusEnumEnumMap[instance.status]!,
  'point': ?instance.point?.toJson(),
};

const _$MfCustomerListItemLocationStatusEnumEnumMap = {
  MfCustomerListItemLocationStatusEnum.ok: 'ok',
  MfCustomerListItemLocationStatusEnum.missing: 'missing',
};

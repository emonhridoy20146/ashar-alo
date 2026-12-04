// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_rbac_effective200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfRbacEffective200Response _$MfRbacEffective200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfRbacEffective200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfRbacEffective200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MfEffectivePermission.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfRbacEffective200ResponseToJson(
  MfRbacEffective200Response instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

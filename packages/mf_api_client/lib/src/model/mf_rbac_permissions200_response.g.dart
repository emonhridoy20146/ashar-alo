// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_rbac_permissions200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfRbacPermissions200Response _$MfRbacPermissions200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfRbacPermissions200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfRbacPermissions200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MfPermissionDef.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfRbacPermissions200ResponseToJson(
  MfRbacPermissions200Response instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

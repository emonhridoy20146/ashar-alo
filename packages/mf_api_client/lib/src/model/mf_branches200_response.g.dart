// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_branches200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfBranches200Response _$MfBranches200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfBranches200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfBranches200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MfBranch.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfBranches200ResponseToJson(
  MfBranches200Response instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

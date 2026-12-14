// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_rbac_overrides_branch_list200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfRbacOverridesBranchList200Response
_$MfRbacOverridesBranchList200ResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfRbacOverridesBranchList200Response', json, (
      $checkedConvert,
    ) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = MfRbacOverridesBranchList200Response(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map(
                (e) => MfRbacOverridesBranchList200ResponseItemsInner.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfRbacOverridesBranchList200ResponseToJson(
  MfRbacOverridesBranchList200Response instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

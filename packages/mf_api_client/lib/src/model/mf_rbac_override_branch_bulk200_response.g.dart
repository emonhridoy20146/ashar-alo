// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_rbac_override_branch_bulk200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfRbacOverrideBranchBulk200Response
_$MfRbacOverrideBranchBulk200ResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfRbacOverrideBranchBulk200Response', json, (
      $checkedConvert,
    ) {
      $checkKeys(json, requiredKeys: const ['applied']);
      final val = MfRbacOverrideBranchBulk200Response(
        applied: $checkedConvert('applied', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$MfRbacOverrideBranchBulk200ResponseToJson(
  MfRbacOverrideBranchBulk200Response instance,
) => <String, dynamic>{'applied': instance.applied};

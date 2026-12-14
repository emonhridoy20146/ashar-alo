// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_rbac_overrides_branch_list200_response_items_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfRbacOverridesBranchList200ResponseItemsInner
_$MfRbacOverridesBranchList200ResponseItemsInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfRbacOverridesBranchList200ResponseItemsInner', json, (
  $checkedConvert,
) {
  $checkKeys(json, requiredKeys: const ['branchId', 'key', 'effect']);
  final val = MfRbacOverridesBranchList200ResponseItemsInner(
    branchId: $checkedConvert('branchId', (v) => v as String),
    role: $checkedConvert('role', (v) => v as String?),
    key: $checkedConvert('key', (v) => v as String),
    effect: $checkedConvert(
      'effect',
      (v) => $enumDecode(
        _$MfRbacOverridesBranchList200ResponseItemsInnerEffectEnumEnumMap,
        v,
      ),
    ),
    reason: $checkedConvert('reason', (v) => v as String?),
    updatedBy: $checkedConvert(
      'updatedBy',
      (v) => v == null
          ? null
          : MfRbacOverridesBranchList200ResponseItemsInnerUpdatedBy.fromJson(
              v as Map<String, dynamic>,
            ),
    ),
    updatedAt: $checkedConvert(
      'updatedAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfRbacOverridesBranchList200ResponseItemsInnerToJson(
  MfRbacOverridesBranchList200ResponseItemsInner instance,
) => <String, dynamic>{
  'branchId': instance.branchId,
  'role': ?instance.role,
  'key': instance.key,
  'effect':
      _$MfRbacOverridesBranchList200ResponseItemsInnerEffectEnumEnumMap[instance
          .effect]!,
  'reason': ?instance.reason,
  'updatedBy': ?instance.updatedBy?.toJson(),
  'updatedAt': ?instance.updatedAt?.toIso8601String(),
};

const _$MfRbacOverridesBranchList200ResponseItemsInnerEffectEnumEnumMap = {
  MfRbacOverridesBranchList200ResponseItemsInnerEffectEnum.allow: 'allow',
  MfRbacOverridesBranchList200ResponseItemsInnerEffectEnum.deny: 'deny',
};

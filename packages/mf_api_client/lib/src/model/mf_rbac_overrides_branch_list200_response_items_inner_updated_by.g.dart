// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_rbac_overrides_branch_list200_response_items_inner_updated_by.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfRbacOverridesBranchList200ResponseItemsInnerUpdatedBy
_$MfRbacOverridesBranchList200ResponseItemsInnerUpdatedByFromJson(
  Map<String, dynamic> json,
) => $checkedCreate(
  'MfRbacOverridesBranchList200ResponseItemsInnerUpdatedBy',
  json,
  ($checkedConvert) {
    final val = MfRbacOverridesBranchList200ResponseItemsInnerUpdatedBy(
      id: $checkedConvert('id', (v) => v as String?),
      name: $checkedConvert(
        'name',
        (v) => v == null ? null : MfName.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
);

Map<String, dynamic>
_$MfRbacOverridesBranchList200ResponseItemsInnerUpdatedByToJson(
  MfRbacOverridesBranchList200ResponseItemsInnerUpdatedBy instance,
) => <String, dynamic>{'id': ?instance.id, 'name': ?instance.name?.toJson()};

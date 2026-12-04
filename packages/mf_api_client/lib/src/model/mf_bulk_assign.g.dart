// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_bulk_assign.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfBulkAssign _$MfBulkAssignFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfBulkAssign', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['customerIds', 'assigneeId']);
      final val = MfBulkAssign(
        customerIds: $checkedConvert(
          'customerIds',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        assigneeId: $checkedConvert('assigneeId', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfBulkAssignToJson(MfBulkAssign instance) =>
    <String, dynamic>{
      'customerIds': instance.customerIds,
      'assigneeId': instance.assigneeId,
    };

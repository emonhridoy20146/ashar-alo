// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_assignee.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAssignee _$MfAssigneeFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfAssignee', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['assigneeId']);
      final val = MfAssignee(
        assigneeId: $checkedConvert('assigneeId', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfAssigneeToJson(MfAssignee instance) =>
    <String, dynamic>{'assigneeId': instance.assigneeId};

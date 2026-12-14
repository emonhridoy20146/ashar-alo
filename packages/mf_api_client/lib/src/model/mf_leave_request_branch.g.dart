// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_leave_request_branch.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLeaveRequestBranch _$MfLeaveRequestBranchFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfLeaveRequestBranch', json, ($checkedConvert) {
  final val = MfLeaveRequestBranch(
    id: $checkedConvert('id', (v) => v as String?),
    code: $checkedConvert('code', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$MfLeaveRequestBranchToJson(
  MfLeaveRequestBranch instance,
) => <String, dynamic>{'id': ?instance.id, 'code': ?instance.code};

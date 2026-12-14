// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_user_patch.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfUserPatch _$MfUserPatchFromJson(Map<String, dynamic> json) => $checkedCreate(
  'MfUserPatch',
  json,
  ($checkedConvert) {
    final val = MfUserPatch(
      name: $checkedConvert(
        'name',
        (v) => v == null ? null : MfName.fromJson(v as Map<String, dynamic>),
      ),
      phone: $checkedConvert('phone', (v) => v as String?),
      username: $checkedConvert('username', (v) => v as String?),
      role: $checkedConvert('role', (v) => v as String?),
      branchIds: $checkedConvert(
        'branchIds',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
      ),
      samityIds: $checkedConvert(
        'samityIds',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
      ),
      employeeCode: $checkedConvert('employeeCode', (v) => v as String?),
      shiftId: $checkedConvert('shiftId', (v) => v as String?),
      weeklyOffDays: $checkedConvert(
        'weeklyOffDays',
        (v) => (v as List<dynamic>?)
            ?.map((e) => $enumDecode(_$MfEnumWeeklyOffDaysEnumMap, e))
            .toList(),
      ),
      linkedFosUserId: $checkedConvert('linkedFosUserId', (v) => v as String?),
    );
    return val;
  },
);

Map<String, dynamic> _$MfUserPatchToJson(MfUserPatch instance) =>
    <String, dynamic>{
      'name': ?instance.name?.toJson(),
      'phone': ?instance.phone,
      'username': ?instance.username,
      'role': ?instance.role,
      'branchIds': ?instance.branchIds,
      'samityIds': ?instance.samityIds,
      'employeeCode': ?instance.employeeCode,
      'shiftId': ?instance.shiftId,
      'weeklyOffDays': ?instance.weeklyOffDays
          ?.map((e) => _$MfEnumWeeklyOffDaysEnumMap[e]!)
          .toList(),
      'linkedFosUserId': ?instance.linkedFosUserId,
    };

const _$MfEnumWeeklyOffDaysEnumMap = {
  MfEnumWeeklyOffDays.sun: 'sun',
  MfEnumWeeklyOffDays.mon: 'mon',
  MfEnumWeeklyOffDays.tue: 'tue',
  MfEnumWeeklyOffDays.wed: 'wed',
  MfEnumWeeklyOffDays.thu: 'thu',
  MfEnumWeeklyOffDays.fri: 'fri',
  MfEnumWeeklyOffDays.sat: 'sat',
};

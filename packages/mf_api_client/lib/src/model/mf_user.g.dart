// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfUser _$MfUserFromJson(Map<String, dynamic> json) => $checkedCreate(
  'MfUser',
  json,
  ($checkedConvert) {
    $checkKeys(
      json,
      requiredKeys: const [
        'id',
        'name',
        'phone',
        'role',
        'branchIds',
        'employeeCode',
        'active',
      ],
    );
    final val = MfUser(
      id: $checkedConvert('id', (v) => v as String),
      name: $checkedConvert(
        'name',
        (v) => MfName.fromJson(v as Map<String, dynamic>),
      ),
      phone: $checkedConvert('phone', (v) => v as String),
      username: $checkedConvert('username', (v) => v as String?),
      role: $checkedConvert('role', (v) => v as String),
      branchIds: $checkedConvert(
        'branchIds',
        (v) => (v as List<dynamic>).map((e) => e as String).toList(),
      ),
      samityIds: $checkedConvert(
        'samityIds',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
      ),
      employeeCode: $checkedConvert('employeeCode', (v) => v as String),
      active: $checkedConvert('active', (v) => v as bool),
      linkedFosUserId: $checkedConvert('linkedFosUserId', (v) => v as String?),
      lastLoginAt: $checkedConvert(
        'lastLoginAt',
        (v) => v == null ? null : DateTime.parse(v as String),
      ),
      shiftId: $checkedConvert('shiftId', (v) => v as String?),
      weeklyOffDays: $checkedConvert(
        'weeklyOffDays',
        (v) => (v as List<dynamic>?)
            ?.map((e) => $enumDecode(_$MfEnumWeeklyOffDaysEnumMap, e))
            .toList(),
      ),
      device: $checkedConvert(
        'device',
        (v) =>
            v == null ? null : MfUserDevice.fromJson(v as Map<String, dynamic>),
      ),
    );
    return val;
  },
);

Map<String, dynamic> _$MfUserToJson(MfUser instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name.toJson(),
  'phone': instance.phone,
  'username': ?instance.username,
  'role': instance.role,
  'branchIds': instance.branchIds,
  'samityIds': ?instance.samityIds,
  'employeeCode': instance.employeeCode,
  'active': instance.active,
  'linkedFosUserId': ?instance.linkedFosUserId,
  'lastLoginAt': ?instance.lastLoginAt?.toIso8601String(),
  'shiftId': ?instance.shiftId,
  'weeklyOffDays': ?instance.weeklyOffDays
      ?.map((e) => _$MfEnumWeeklyOffDaysEnumMap[e]!)
      .toList(),
  'device': ?instance.device?.toJson(),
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

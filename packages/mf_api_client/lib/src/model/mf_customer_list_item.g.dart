// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_customer_list_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCustomerListItem _$MfCustomerListItemFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfCustomerListItem', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'code',
      'branch',
      'name',
      'fatherName',
      'phone',
      'status',
      'payState',
      'totals',
      'promiseCycle',
      'activity',
      'updatedAt',
    ],
  );
  final val = MfCustomerListItem(
    id: $checkedConvert('id', (v) => v as String),
    code: $checkedConvert('code', (v) => v as String),
    memberNo: $checkedConvert('memberNo', (v) => v as String?),
    branch: $checkedConvert(
      'branch',
      (v) => MfBranchRef.fromJson(v as Map<String, dynamic>),
    ),
    samityId: $checkedConvert('samityId', (v) => v as String?),
    samity: $checkedConvert(
      'samity',
      (v) => v == null ? null : MfSamityRef.fromJson(v as Map<String, dynamic>),
    ),
    name: $checkedConvert(
      'name',
      (v) => MfName.fromJson(v as Map<String, dynamic>),
    ),
    fatherName: $checkedConvert('fatherName', (v) => v as String),
    phone: $checkedConvert('phone', (v) => v as String),
    nidLast4: $checkedConvert('nidLast4', (v) => v as String?),
    location: $checkedConvert(
      'location',
      (v) => v == null
          ? null
          : MfCustomerListItemLocation.fromJson(v as Map<String, dynamic>),
    ),
    status: $checkedConvert(
      'status',
      (v) => $enumDecode(_$MfCustomerListItemStatusEnumEnumMap, v),
    ),
    payState: $checkedConvert(
      'payState',
      (v) => $enumDecode(_$MfPayStateEnumMap, v),
    ),
    totals: $checkedConvert(
      'totals',
      (v) => MfCustomerListItemTotals.fromJson(v as Map<String, dynamic>),
    ),
    promiseCycle: $checkedConvert(
      'promiseCycle',
      (v) => MfCustomerListItemPromiseCycle.fromJson(v as Map<String, dynamic>),
    ),
    activity: $checkedConvert(
      'activity',
      (v) => MfCustomerListItemActivity.fromJson(v as Map<String, dynamic>),
    ),
    assignee: $checkedConvert(
      'assignee',
      (v) => v == null ? null : MfUserRef.fromJson(v as Map<String, dynamic>),
    ),
    updatedAt: $checkedConvert('updatedAt', (v) => DateTime.parse(v as String)),
  );
  return val;
});

Map<String, dynamic> _$MfCustomerListItemToJson(MfCustomerListItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'memberNo': ?instance.memberNo,
      'branch': instance.branch.toJson(),
      'samityId': ?instance.samityId,
      'samity': ?instance.samity?.toJson(),
      'name': instance.name.toJson(),
      'fatherName': instance.fatherName,
      'phone': instance.phone,
      'nidLast4': ?instance.nidLast4,
      'location': ?instance.location?.toJson(),
      'status': _$MfCustomerListItemStatusEnumEnumMap[instance.status]!,
      'payState': _$MfPayStateEnumMap[instance.payState]!,
      'totals': instance.totals.toJson(),
      'promiseCycle': instance.promiseCycle.toJson(),
      'activity': instance.activity.toJson(),
      'assignee': ?instance.assignee?.toJson(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$MfCustomerListItemStatusEnumEnumMap = {
  MfCustomerListItemStatusEnum.active: 'active',
  MfCustomerListItemStatusEnum.inactive: 'inactive',
  MfCustomerListItemStatusEnum.closed: 'closed',
};

const _$MfPayStateEnumMap = {
  MfPayState.bad: 'bad',
  MfPayState.missedMany: 'missedMany',
  MfPayState.missedOne: 'missedOne',
  MfPayState.dueToday: 'dueToday',
  MfPayState.onTrack: 'onTrack',
  MfPayState.paidOff: 'paidOff',
};

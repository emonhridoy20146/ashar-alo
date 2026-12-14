// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_customer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCustomer _$MfCustomerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfCustomer', json, ($checkedConvert) {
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
      'motherName',
      'address',
      'phones',
      'guarantor',
      'loans',
      'version',
      'createdAt',
      'createdBy',
    ],
  );
  final val = MfCustomer(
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
      (v) => $enumDecode(_$MfCustomerStatusEnumEnumMap, v),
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
    motherName: $checkedConvert('motherName', (v) => v as String),
    address: $checkedConvert(
      'address',
      (v) => MfAddress.fromJson(v as Map<String, dynamic>),
    ),
    nid: $checkedConvert('nid', (v) => v as String?),
    phones: $checkedConvert(
      'phones',
      (v) => (v as List<dynamic>)
          .map((e) => MfPhone.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    guarantor: $checkedConvert(
      'guarantor',
      (v) => MfGuarantor.fromJson(v as Map<String, dynamic>),
    ),
    photo: $checkedConvert(
      'photo',
      (v) => v == null
          ? null
          : MfCustomerAllOfPhoto.fromJson(v as Map<String, dynamic>),
    ),
    note: $checkedConvert('note', (v) => v as String?),
    closedReason: $checkedConvert('closedReason', (v) => v as String?),
    loans: $checkedConvert(
      'loans',
      (v) => (v as List<dynamic>)
          .map((e) => MfLoan.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    version: $checkedConvert('version', (v) => (v as num).toInt()),
    createdAt: $checkedConvert('createdAt', (v) => DateTime.parse(v as String)),
    createdBy: $checkedConvert(
      'createdBy',
      (v) => MfUserRef.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfCustomerToJson(MfCustomer instance) =>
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
      'status': _$MfCustomerStatusEnumEnumMap[instance.status]!,
      'payState': _$MfPayStateEnumMap[instance.payState]!,
      'totals': instance.totals.toJson(),
      'promiseCycle': instance.promiseCycle.toJson(),
      'activity': instance.activity.toJson(),
      'assignee': ?instance.assignee?.toJson(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'motherName': instance.motherName,
      'address': instance.address.toJson(),
      'nid': ?instance.nid,
      'phones': instance.phones.map((e) => e.toJson()).toList(),
      'guarantor': instance.guarantor.toJson(),
      'photo': ?instance.photo?.toJson(),
      'note': ?instance.note,
      'closedReason': ?instance.closedReason,
      'loans': instance.loans.map((e) => e.toJson()).toList(),
      'version': instance.version,
      'createdAt': instance.createdAt.toIso8601String(),
      'createdBy': instance.createdBy.toJson(),
    };

const _$MfCustomerStatusEnumEnumMap = {
  MfCustomerStatusEnum.active: 'active',
  MfCustomerStatusEnum.inactive: 'inactive',
  MfCustomerStatusEnum.closed: 'closed',
};

const _$MfPayStateEnumMap = {
  MfPayState.bad: 'bad',
  MfPayState.missedMany: 'missedMany',
  MfPayState.missedOne: 'missedOne',
  MfPayState.dueToday: 'dueToday',
  MfPayState.onTrack: 'onTrack',
  MfPayState.paidOff: 'paidOff',
};

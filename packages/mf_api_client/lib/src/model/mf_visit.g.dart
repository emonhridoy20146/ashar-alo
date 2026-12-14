// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_visit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfVisit _$MfVisitFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfVisit', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'clientId',
      'customerId',
      'user',
      'checkInAt',
      'outcome',
      'geo',
    ],
  );
  final val = MfVisit(
    id: $checkedConvert('id', (v) => v as String),
    clientId: $checkedConvert('clientId', (v) => v as String),
    customerId: $checkedConvert('customerId', (v) => v as String),
    user: $checkedConvert(
      'user',
      (v) => MfUserRef.fromJson(v as Map<String, dynamic>),
    ),
    customer: $checkedConvert(
      'customer',
      (v) => v == null ? null : MfMemberRef.fromJson(v as Map<String, dynamic>),
    ),
    branch: $checkedConvert(
      'branch',
      (v) => v == null ? null : MfBranchRef.fromJson(v as Map<String, dynamic>),
    ),
    checkInAt: $checkedConvert('checkInAt', (v) => DateTime.parse(v as String)),
    checkOutAt: $checkedConvert(
      'checkOutAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    outcome: $checkedConvert('outcome', (v) => v as String),
    note: $checkedConvert('note', (v) => v as String?),
    geo: $checkedConvert(
      'geo',
      (v) => MfGeoFix.fromJson(v as Map<String, dynamic>),
    ),
    distanceToPinM: $checkedConvert('distanceToPinM', (v) => v as num?),
    flags: $checkedConvert(
      'flags',
      (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
    ),
    photos: $checkedConvert(
      'photos',
      (v) => (v as List<dynamic>?)
          ?.map((e) => MfCustomerAllOfPhoto.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfVisitToJson(MfVisit instance) => <String, dynamic>{
  'id': instance.id,
  'clientId': instance.clientId,
  'customerId': instance.customerId,
  'user': instance.user.toJson(),
  'customer': ?instance.customer?.toJson(),
  'branch': ?instance.branch?.toJson(),
  'checkInAt': instance.checkInAt.toIso8601String(),
  'checkOutAt': ?instance.checkOutAt?.toIso8601String(),
  'outcome': instance.outcome,
  'note': ?instance.note,
  'geo': instance.geo.toJson(),
  'distanceToPinM': ?instance.distanceToPinM,
  'flags': ?instance.flags,
  'photos': ?instance.photos?.map((e) => e.toJson()).toList(),
};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_pin_proposal.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPinProposal _$MfPinProposalFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfPinProposal', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['id', 'customerId', 'status', 'method', 'point'],
  );
  final val = MfPinProposal(
    id: $checkedConvert('id', (v) => v as String),
    customerId: $checkedConvert('customerId', (v) => v as String),
    customer: $checkedConvert(
      'customer',
      (v) => v == null ? null : MfMemberRef.fromJson(v as Map<String, dynamic>),
    ),
    branch: $checkedConvert(
      'branch',
      (v) => v == null ? null : MfBranchRef.fromJson(v as Map<String, dynamic>),
    ),
    status: $checkedConvert(
      'status',
      (v) => $enumDecode(_$MfPinProposalStatusEnumEnumMap, v),
    ),
    method: $checkedConvert(
      'method',
      (v) => $enumDecode(_$MfPinProposalMethodEnumEnumMap, v),
    ),
    point: $checkedConvert(
      'point',
      (v) => MfPoint.fromJson(v as Map<String, dynamic>),
    ),
    accuracyM: $checkedConvert('accuracyM', (v) => v as num?),
    mock: $checkedConvert('mock', (v) => v as bool?),
    currentPoint: $checkedConvert(
      'currentPoint',
      (v) => v == null ? null : MfPoint.fromJson(v as Map<String, dynamic>),
    ),
    distanceM: $checkedConvert('distanceM', (v) => v as num?),
    proposedBy: $checkedConvert(
      'proposedBy',
      (v) => v == null ? null : MfUserRef.fromJson(v as Map<String, dynamic>),
    ),
    createdAt: $checkedConvert(
      'createdAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    decidedBy: $checkedConvert(
      'decidedBy',
      (v) => v == null ? null : MfUserRef.fromJson(v as Map<String, dynamic>),
    ),
    decidedAt: $checkedConvert(
      'decidedAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    reason: $checkedConvert('reason', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$MfPinProposalToJson(MfPinProposal instance) =>
    <String, dynamic>{
      'id': instance.id,
      'customerId': instance.customerId,
      'customer': ?instance.customer?.toJson(),
      'branch': ?instance.branch?.toJson(),
      'status': _$MfPinProposalStatusEnumEnumMap[instance.status]!,
      'method': _$MfPinProposalMethodEnumEnumMap[instance.method]!,
      'point': instance.point.toJson(),
      'accuracyM': ?instance.accuracyM,
      'mock': ?instance.mock,
      'currentPoint': ?instance.currentPoint?.toJson(),
      'distanceM': ?instance.distanceM,
      'proposedBy': ?instance.proposedBy?.toJson(),
      'createdAt': ?instance.createdAt?.toIso8601String(),
      'decidedBy': ?instance.decidedBy?.toJson(),
      'decidedAt': ?instance.decidedAt?.toIso8601String(),
      'reason': ?instance.reason,
    };

const _$MfPinProposalStatusEnumEnumMap = {
  MfPinProposalStatusEnum.pending: 'pending',
  MfPinProposalStatusEnum.approved: 'approved',
  MfPinProposalStatusEnum.rejected: 'rejected',
  MfPinProposalStatusEnum.superseded: 'superseded',
};

const _$MfPinProposalMethodEnumEnumMap = {
  MfPinProposalMethodEnum.gps: 'gps',
  MfPinProposalMethodEnum.map: 'map',
};

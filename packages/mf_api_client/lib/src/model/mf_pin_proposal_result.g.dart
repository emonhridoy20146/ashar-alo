// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_pin_proposal_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPinProposalResult _$MfPinProposalResultFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPinProposalResult', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['proposal', 'applied', 'direct']);
      final val = MfPinProposalResult(
        proposal: $checkedConvert(
          'proposal',
          (v) => MfPinProposal.fromJson(v as Map<String, dynamic>),
        ),
        applied: $checkedConvert('applied', (v) => v as bool),
        direct: $checkedConvert('direct', (v) => v as bool),
      );
      return val;
    });

Map<String, dynamic> _$MfPinProposalResultToJson(
  MfPinProposalResult instance,
) => <String, dynamic>{
  'proposal': instance.proposal.toJson(),
  'applied': instance.applied,
  'direct': instance.direct,
};

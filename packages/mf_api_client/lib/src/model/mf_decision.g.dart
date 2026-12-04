// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_decision.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfDecision _$MfDecisionFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfDecision', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['decision']);
      final val = MfDecision(
        decision: $checkedConvert(
          'decision',
          (v) => $enumDecode(_$MfDecisionDecisionEnumEnumMap, v),
        ),
        reason: $checkedConvert('reason', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfDecisionToJson(MfDecision instance) =>
    <String, dynamic>{
      'decision': _$MfDecisionDecisionEnumEnumMap[instance.decision]!,
      'reason': ?instance.reason,
    };

const _$MfDecisionDecisionEnumEnumMap = {
  MfDecisionDecisionEnum.approve: 'approve',
  MfDecisionDecisionEnum.reject: 'reject',
};

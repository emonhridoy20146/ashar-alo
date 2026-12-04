// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_pin_decision.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPinDecision _$MfPinDecisionFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPinDecision', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['decision']);
      final val = MfPinDecision(
        decision: $checkedConvert(
          'decision',
          (v) => $enumDecode(_$MfPinDecisionDecisionEnumEnumMap, v),
        ),
        reason: $checkedConvert('reason', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfPinDecisionToJson(MfPinDecision instance) =>
    <String, dynamic>{
      'decision': _$MfPinDecisionDecisionEnumEnumMap[instance.decision]!,
      'reason': ?instance.reason,
    };

const _$MfPinDecisionDecisionEnumEnumMap = {
  MfPinDecisionDecisionEnum.approve: 'approve',
  MfPinDecisionDecisionEnum.reject: 'reject',
};

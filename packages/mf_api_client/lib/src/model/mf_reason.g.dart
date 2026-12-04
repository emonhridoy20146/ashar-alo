// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_reason.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfReason _$MfReasonFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfReason', json, ($checkedConvert) {
      final val = MfReason(
        reason: $checkedConvert('reason', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfReasonToJson(MfReason instance) => <String, dynamic>{
  'reason': ?instance.reason,
};

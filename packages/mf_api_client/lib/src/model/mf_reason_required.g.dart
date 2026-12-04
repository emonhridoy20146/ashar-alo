// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_reason_required.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfReasonRequired _$MfReasonRequiredFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfReasonRequired', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['reason']);
      final val = MfReasonRequired(
        reason: $checkedConvert('reason', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$MfReasonRequiredToJson(MfReasonRequired instance) =>
    <String, dynamic>{'reason': instance.reason};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_adjustment_create.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAdjustmentCreate _$MfAdjustmentCreateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfAdjustmentCreate', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['amountPoisha', 'kind', 'reason']);
      final val = MfAdjustmentCreate(
        amountPoisha: $checkedConvert(
          'amountPoisha',
          (v) => (v as num).toInt(),
        ),
        kind: $checkedConvert('kind', (v) => v as String),
        reason: $checkedConvert('reason', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$MfAdjustmentCreateToJson(MfAdjustmentCreate instance) =>
    <String, dynamic>{
      'amountPoisha': instance.amountPoisha,
      'kind': instance.kind,
      'reason': instance.reason,
    };

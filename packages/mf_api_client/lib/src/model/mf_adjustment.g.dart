// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_adjustment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAdjustment _$MfAdjustmentFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfAdjustment', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['id', 'amountPoisha', 'kind', 'reason', 'by', 'at'],
  );
  final val = MfAdjustment(
    id: $checkedConvert('id', (v) => v as String),
    amountPoisha: $checkedConvert('amountPoisha', (v) => (v as num).toInt()),
    kind: $checkedConvert('kind', (v) => v as String),
    reason: $checkedConvert('reason', (v) => v as String),
    by: $checkedConvert(
      'by',
      (v) => MfUserRef.fromJson(v as Map<String, dynamic>),
    ),
    at: $checkedConvert('at', (v) => DateTime.parse(v as String)),
  );
  return val;
});

Map<String, dynamic> _$MfAdjustmentToJson(MfAdjustment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'amountPoisha': instance.amountPoisha,
      'kind': instance.kind,
      'reason': instance.reason,
      'by': instance.by.toJson(),
      'at': instance.at.toIso8601String(),
    };

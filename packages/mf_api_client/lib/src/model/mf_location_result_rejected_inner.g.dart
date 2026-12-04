// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_location_result_rejected_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLocationResultRejectedInner _$MfLocationResultRejectedInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfLocationResultRejectedInner', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['index', 'reason']);
  final val = MfLocationResultRejectedInner(
    index: $checkedConvert('index', (v) => (v as num).toInt()),
    reason: $checkedConvert('reason', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$MfLocationResultRejectedInnerToJson(
  MfLocationResultRejectedInner instance,
) => <String, dynamic>{'index': instance.index, 'reason': instance.reason};

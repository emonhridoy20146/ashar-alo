// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_receipt_block_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfReceiptBlockRequest _$MfReceiptBlockRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfReceiptBlockRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['deviceId', 'businessDate']);
  final val = MfReceiptBlockRequest(
    deviceId: $checkedConvert('deviceId', (v) => v as String),
    businessDate: $checkedConvert(
      'businessDate',
      (v) => DateTime.parse(v as String),
    ),
    size: $checkedConvert('size', (v) => (v as num?)?.toInt() ?? 100),
  );
  return val;
});

Map<String, dynamic> _$MfReceiptBlockRequestToJson(
  MfReceiptBlockRequest instance,
) => <String, dynamic>{
  'deviceId': instance.deviceId,
  'businessDate': instance.businessDate.toIso8601String(),
  'size': ?instance.size,
};

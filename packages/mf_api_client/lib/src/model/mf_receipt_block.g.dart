// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_receipt_block.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfReceiptBlock _$MfReceiptBlockFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfReceiptBlock', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['prefix', 'fromSeq', 'toSeq']);
      final val = MfReceiptBlock(
        prefix: $checkedConvert('prefix', (v) => v as String),
        fromSeq: $checkedConvert('fromSeq', (v) => (v as num).toInt()),
        toSeq: $checkedConvert('toSeq', (v) => (v as num).toInt()),
      );
      return val;
    });

Map<String, dynamic> _$MfReceiptBlockToJson(MfReceiptBlock instance) =>
    <String, dynamic>{
      'prefix': instance.prefix,
      'fromSeq': instance.fromSeq,
      'toSeq': instance.toSeq,
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_transfer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfTransfer _$MfTransferFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfTransfer', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['toBranchId', 'reason']);
      final val = MfTransfer(
        toBranchId: $checkedConvert('toBranchId', (v) => v as String),
        reason: $checkedConvert('reason', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$MfTransferToJson(MfTransfer instance) =>
    <String, dynamic>{
      'toBranchId': instance.toBranchId,
      'reason': instance.reason,
    };

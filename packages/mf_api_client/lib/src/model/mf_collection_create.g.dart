// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_collection_create.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCollectionCreate _$MfCollectionCreateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfCollectionCreate', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'clientId',
          'customerId',
          'amountPoisha',
          'method',
          'receiptNo',
          'recordedAt',
          'deviceTime',
        ],
      );
      final val = MfCollectionCreate(
        clientId: $checkedConvert('clientId', (v) => v as String),
        customerId: $checkedConvert('customerId', (v) => v as String),
        loanId: $checkedConvert('loanId', (v) => v as String?),
        amountPoisha: $checkedConvert(
          'amountPoisha',
          (v) => (v as num).toInt(),
        ),
        method: $checkedConvert('method', (v) => v as String),
        transactionRef: $checkedConvert('transactionRef', (v) => v as String?),
        payerName: $checkedConvert('payerName', (v) => v as String?),
        note: $checkedConvert('note', (v) => v as String?),
        receiptNo: $checkedConvert('receiptNo', (v) => v as String),
        physicalReceiptNo: $checkedConvert(
          'physicalReceiptNo',
          (v) => v as String?,
        ),
        recordedAt: $checkedConvert(
          'recordedAt',
          (v) => DateTime.parse(v as String),
        ),
        deviceTime: $checkedConvert(
          'deviceTime',
          (v) => DateTime.parse(v as String),
        ),
        geo: $checkedConvert(
          'geo',
          (v) =>
              v == null ? null : MfGeoFix.fromJson(v as Map<String, dynamic>),
        ),
        geoUnavailableReason: $checkedConvert(
          'geoUnavailableReason',
          (v) => $enumDecodeNullable(
            _$MfCollectionCreateGeoUnavailableReasonEnumEnumMap,
            v,
          ),
        ),
        visitClientId: $checkedConvert('visitClientId', (v) => v as String?),
        photoMediaId: $checkedConvert('photoMediaId', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfCollectionCreateToJson(MfCollectionCreate instance) =>
    <String, dynamic>{
      'clientId': instance.clientId,
      'customerId': instance.customerId,
      'loanId': ?instance.loanId,
      'amountPoisha': instance.amountPoisha,
      'method': instance.method,
      'transactionRef': ?instance.transactionRef,
      'payerName': ?instance.payerName,
      'note': ?instance.note,
      'receiptNo': instance.receiptNo,
      'physicalReceiptNo': ?instance.physicalReceiptNo,
      'recordedAt': instance.recordedAt.toIso8601String(),
      'deviceTime': instance.deviceTime.toIso8601String(),
      'geo': ?instance.geo?.toJson(),
      'geoUnavailableReason':
          ?_$MfCollectionCreateGeoUnavailableReasonEnumEnumMap[instance
              .geoUnavailableReason],
      'visitClientId': ?instance.visitClientId,
      'photoMediaId': ?instance.photoMediaId,
    };

const _$MfCollectionCreateGeoUnavailableReasonEnumEnumMap = {
  MfCollectionCreateGeoUnavailableReasonEnum.permissionDenied:
      'permission_denied',
  MfCollectionCreateGeoUnavailableReasonEnum.locationOff: 'location_off',
  MfCollectionCreateGeoUnavailableReasonEnum.timeout: 'timeout',
  MfCollectionCreateGeoUnavailableReasonEnum.noFix: 'no_fix',
};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_promise_create.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPromiseCreate _$MfPromiseCreateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPromiseCreate', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'clientId',
          'customerId',
          'loanId',
          'promisedDate',
          'promisedAmountPoisha',
        ],
      );
      final val = MfPromiseCreate(
        clientId: $checkedConvert('clientId', (v) => v as String),
        customerId: $checkedConvert('customerId', (v) => v as String),
        loanId: $checkedConvert('loanId', (v) => v as String),
        promisedDate: $checkedConvert(
          'promisedDate',
          (v) => DateTime.parse(v as String),
        ),
        promisedAmountPoisha: $checkedConvert(
          'promisedAmountPoisha',
          (v) => (v as num).toInt(),
        ),
        note: $checkedConvert('note', (v) => v as String?),
        followUpOf: $checkedConvert('followUpOf', (v) => v as String?),
        geo: $checkedConvert(
          'geo',
          (v) =>
              v == null ? null : MfGeoFix.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfPromiseCreateToJson(MfPromiseCreate instance) =>
    <String, dynamic>{
      'clientId': instance.clientId,
      'customerId': instance.customerId,
      'loanId': instance.loanId,
      'promisedDate': instance.promisedDate.toIso8601String(),
      'promisedAmountPoisha': instance.promisedAmountPoisha,
      'note': ?instance.note,
      'followUpOf': ?instance.followUpOf,
      'geo': ?instance.geo?.toJson(),
    };

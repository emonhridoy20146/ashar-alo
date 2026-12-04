// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_promise.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPromise _$MfPromiseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPromise', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'id',
          'clientId',
          'customerId',
          'loanId',
          'promisedDate',
          'promisedAmountPoisha',
          'status',
          'paidTowardPoisha',
          'attempt',
        ],
      );
      final val = MfPromise(
        id: $checkedConvert('id', (v) => v as String),
        clientId: $checkedConvert('clientId', (v) => v as String),
        customerId: $checkedConvert('customerId', (v) => v as String),
        loanId: $checkedConvert('loanId', (v) => v as String),
        createdBy: $checkedConvert(
          'createdBy',
          (v) =>
              v == null ? null : MfUserRef.fromJson(v as Map<String, dynamic>),
        ),
        promisedDate: $checkedConvert(
          'promisedDate',
          (v) => DateTime.parse(v as String),
        ),
        promisedAmountPoisha: $checkedConvert(
          'promisedAmountPoisha',
          (v) => (v as num).toInt(),
        ),
        status: $checkedConvert('status', (v) => v as String),
        paidTowardPoisha: $checkedConvert(
          'paidTowardPoisha',
          (v) => (v as num).toInt(),
        ),
        followUpOf: $checkedConvert('followUpOf', (v) => v as String?),
        attempt: $checkedConvert('attempt', (v) => (v as num).toInt()),
        note: $checkedConvert('note', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfPromiseToJson(MfPromise instance) => <String, dynamic>{
  'id': instance.id,
  'clientId': instance.clientId,
  'customerId': instance.customerId,
  'loanId': instance.loanId,
  'createdBy': ?instance.createdBy?.toJson(),
  'promisedDate': instance.promisedDate.toIso8601String(),
  'promisedAmountPoisha': instance.promisedAmountPoisha,
  'status': instance.status,
  'paidTowardPoisha': instance.paidTowardPoisha,
  'followUpOf': ?instance.followUpOf,
  'attempt': instance.attempt,
  'note': ?instance.note,
};

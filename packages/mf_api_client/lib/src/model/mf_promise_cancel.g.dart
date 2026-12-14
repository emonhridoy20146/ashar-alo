// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_promise_cancel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPromiseCancel _$MfPromiseCancelFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPromiseCancel', json, ($checkedConvert) {
      final val = MfPromiseCancel(
        reason: $checkedConvert('reason', (v) => v as String?),
        reasonCode: $checkedConvert(
          'reasonCode',
          (v) => $enumDecodeNullable(_$MfPromiseCancelReasonCodeEnumEnumMap, v),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfPromiseCancelToJson(
  MfPromiseCancel instance,
) => <String, dynamic>{
  'reason': ?instance.reason,
  'reasonCode': ?_$MfPromiseCancelReasonCodeEnumEnumMap[instance.reasonCode],
};

const _$MfPromiseCancelReasonCodeEnumEnumMap = {
  MfPromiseCancelReasonCodeEnum.customerAsked: 'customer_asked',
  MfPromiseCancelReasonCodeEnum.wrongAmount: 'wrong_amount',
  MfPromiseCancelReasonCodeEnum.wrongDate: 'wrong_date',
  MfPromiseCancelReasonCodeEnum.memberUnreachable: 'member_unreachable',
  MfPromiseCancelReasonCodeEnum.enteredByMistake: 'entered_by_mistake',
  MfPromiseCancelReasonCodeEnum.other: 'other',
};

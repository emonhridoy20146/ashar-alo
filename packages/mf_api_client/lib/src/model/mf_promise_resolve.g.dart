// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_promise_resolve.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPromiseResolve _$MfPromiseResolveFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPromiseResolve', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['note']);
      final val = MfPromiseResolve(
        note: $checkedConvert('note', (v) => v as String),
        reasonCode: $checkedConvert(
          'reasonCode',
          (v) =>
              $enumDecodeNullable(_$MfPromiseResolveReasonCodeEnumEnumMap, v),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfPromiseResolveToJson(
  MfPromiseResolve instance,
) => <String, dynamic>{
  'note': instance.note,
  'reasonCode': ?_$MfPromiseResolveReasonCodeEnumEnumMap[instance.reasonCode],
};

const _$MfPromiseResolveReasonCodeEnumEnumMap = {
  MfPromiseResolveReasonCodeEnum.paidOutsideApp: 'paid_outside_app',
  MfPromiseResolveReasonCodeEnum.rescheduled: 'rescheduled',
  MfPromiseResolveReasonCodeEnum.memberUnreachable: 'member_unreachable',
  MfPromiseResolveReasonCodeEnum.waived: 'waived',
  MfPromiseResolveReasonCodeEnum.other: 'other',
};

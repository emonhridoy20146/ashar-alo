// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_customer_list_item_promise_cycle.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCustomerListItemPromiseCycle _$MfCustomerListItemPromiseCycleFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfCustomerListItemPromiseCycle', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['state']);
  final val = MfCustomerListItemPromiseCycle(
    state: $checkedConvert(
      'state',
      (v) => $enumDecode(_$MfCustomerListItemPromiseCycleStateEnumEnumMap, v),
    ),
    promiseId: $checkedConvert('promiseId', (v) => v as String?),
    promisedDate: $checkedConvert(
      'promisedDate',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    promisedAmountPoisha: $checkedConvert(
      'promisedAmountPoisha',
      (v) => (v as num?)?.toInt(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfCustomerListItemPromiseCycleToJson(
  MfCustomerListItemPromiseCycle instance,
) => <String, dynamic>{
  'state': _$MfCustomerListItemPromiseCycleStateEnumEnumMap[instance.state]!,
  'promiseId': ?instance.promiseId,
  'promisedDate': ?instance.promisedDate?.toIso8601String(),
  'promisedAmountPoisha': ?instance.promisedAmountPoisha,
};

const _$MfCustomerListItemPromiseCycleStateEnumEnumMap = {
  MfCustomerListItemPromiseCycleStateEnum.none: 'none',
  MfCustomerListItemPromiseCycleStateEnum.open: 'open',
  MfCustomerListItemPromiseCycleStateEnum.broken: 'broken',
  MfCustomerListItemPromiseCycleStateEnum.partial: 'partial',
  MfCustomerListItemPromiseCycleStateEnum.resolved: 'resolved',
};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_customer_list_item_activity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCustomerListItemActivity _$MfCustomerListItemActivityFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfCustomerListItemActivity', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['visitedToday', 'paidThisMonthPoisha']);
  final val = MfCustomerListItemActivity(
    visitedToday: $checkedConvert('visitedToday', (v) => v as bool),
    lastVisitAt: $checkedConvert(
      'lastVisitAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    lastVisitByName: $checkedConvert('lastVisitByName', (v) => v as String?),
    paidThisMonthPoisha: $checkedConvert(
      'paidThisMonthPoisha',
      (v) => (v as num).toInt(),
    ),
    lastPaidDate: $checkedConvert(
      'lastPaidDate',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    lastPaidByName: $checkedConvert('lastPaidByName', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$MfCustomerListItemActivityToJson(
  MfCustomerListItemActivity instance,
) => <String, dynamic>{
  'visitedToday': instance.visitedToday,
  'lastVisitAt': ?instance.lastVisitAt?.toIso8601String(),
  'lastVisitByName': ?instance.lastVisitByName,
  'paidThisMonthPoisha': instance.paidThisMonthPoisha,
  'lastPaidDate': ?instance.lastPaidDate?.toIso8601String(),
  'lastPaidByName': ?instance.lastPaidByName,
};

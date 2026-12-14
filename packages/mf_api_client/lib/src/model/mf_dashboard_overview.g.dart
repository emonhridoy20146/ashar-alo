// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_dashboard_overview.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfDashboardOverview _$MfDashboardOverviewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfDashboardOverview', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['collections', 'portfolio']);
  final val = MfDashboardOverview(
    collections: $checkedConvert(
      'collections',
      (v) =>
          (v as Map<String, dynamic>).map((k, e) => MapEntry(k, e as Object)),
    ),
    portfolio: $checkedConvert(
      'portfolio',
      (v) =>
          (v as Map<String, dynamic>).map((k, e) => MapEntry(k, e as Object)),
    ),
    dueToday: $checkedConvert(
      'dueToday',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
    promises: $checkedConvert(
      'promises',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
    visits: $checkedConvert(
      'visits',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
    attendance: $checkedConvert(
      'attendance',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
    pinsWaiting: $checkedConvert('pinsWaiting', (v) => (v as num?)?.toInt()),
    conflicts: $checkedConvert('conflicts', (v) => (v as num?)?.toInt()),
    collectionRate: $checkedConvert(
      'collectionRate',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
    payStates: $checkedConvert(
      'payStates',
      (v) => (v as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
    ),
    pending: $checkedConvert(
      'pending',
      (v) => (v as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
    ),
    trackingIssues: $checkedConvert(
      'trackingIssues',
      (v) => (v as num?)?.toInt(),
    ),
    topStaff: $checkedConvert(
      'topStaff',
      (v) => (v as List<dynamic>?)
          ?.map(
            (e) => (e as Map<String, dynamic>).map(
              (k, e) => MapEntry(k, e as Object),
            ),
          )
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfDashboardOverviewToJson(
  MfDashboardOverview instance,
) => <String, dynamic>{
  'collections': instance.collections,
  'portfolio': instance.portfolio,
  'dueToday': ?instance.dueToday,
  'promises': ?instance.promises,
  'visits': ?instance.visits,
  'attendance': ?instance.attendance,
  'pinsWaiting': ?instance.pinsWaiting,
  'conflicts': ?instance.conflicts,
  'collectionRate': ?instance.collectionRate,
  'payStates': ?instance.payStates,
  'pending': ?instance.pending,
  'trackingIssues': ?instance.trackingIssues,
  'topStaff': ?instance.topStaff,
};

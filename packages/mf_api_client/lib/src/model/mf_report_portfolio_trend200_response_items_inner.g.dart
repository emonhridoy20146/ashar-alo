// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_report_portfolio_trend200_response_items_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfReportPortfolioTrend200ResponseItemsInner
_$MfReportPortfolioTrend200ResponseItemsInnerFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfReportPortfolioTrend200ResponseItemsInner', json, (
  $checkedConvert,
) {
  final val = MfReportPortfolioTrend200ResponseItemsInner(
    date: $checkedConvert('date', (v) => v as String?),
    outstandingPoisha: $checkedConvert(
      'outstandingPoisha',
      (v) => (v as num?)?.toInt(),
    ),
    arrearsPoisha: $checkedConvert(
      'arrearsPoisha',
      (v) => (v as num?)?.toInt(),
    ),
    activeLoans: $checkedConvert('activeLoans', (v) => (v as num?)?.toInt()),
    membersInArrears: $checkedConvert(
      'membersInArrears',
      (v) => (v as num?)?.toInt(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfReportPortfolioTrend200ResponseItemsInnerToJson(
  MfReportPortfolioTrend200ResponseItemsInner instance,
) => <String, dynamic>{
  'date': ?instance.date,
  'outstandingPoisha': ?instance.outstandingPoisha,
  'arrearsPoisha': ?instance.arrearsPoisha,
  'activeLoans': ?instance.activeLoans,
  'membersInArrears': ?instance.membersInArrears,
};

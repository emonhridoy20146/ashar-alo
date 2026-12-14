// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_report_portfolio_trend200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfReportPortfolioTrend200Response _$MfReportPortfolioTrend200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfReportPortfolioTrend200Response', json, (
  $checkedConvert,
) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfReportPortfolioTrend200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map(
            (e) => MfReportPortfolioTrend200ResponseItemsInner.fromJson(
              e as Map<String, dynamic>,
            ),
          )
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfReportPortfolioTrend200ResponseToJson(
  MfReportPortfolioTrend200Response instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

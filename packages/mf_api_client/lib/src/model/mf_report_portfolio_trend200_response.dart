//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_report_portfolio_trend200_response_items_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_report_portfolio_trend200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfReportPortfolioTrend200Response {
  /// Returns a new [MfReportPortfolioTrend200Response] instance.
  MfReportPortfolioTrend200Response({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfReportPortfolioTrend200ResponseItemsInner> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfReportPortfolioTrend200Response &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory MfReportPortfolioTrend200Response.fromJson(Map<String, dynamic> json) => _$MfReportPortfolioTrend200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfReportPortfolioTrend200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


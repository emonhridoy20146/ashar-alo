//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_report_portfolio_trend200_response_items_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfReportPortfolioTrend200ResponseItemsInner {
  /// Returns a new [MfReportPortfolioTrend200ResponseItemsInner] instance.
  MfReportPortfolioTrend200ResponseItemsInner({

     this.date,

     this.outstandingPoisha,

     this.arrearsPoisha,

     this.activeLoans,

     this.membersInArrears,
  });

  @JsonKey(
    
    name: r'date',
    required: false,
    includeIfNull: false,
  )


  final String? date;



  @JsonKey(
    
    name: r'outstandingPoisha',
    required: false,
    includeIfNull: false,
  )


  final int? outstandingPoisha;



  @JsonKey(
    
    name: r'arrearsPoisha',
    required: false,
    includeIfNull: false,
  )


  final int? arrearsPoisha;



  @JsonKey(
    
    name: r'activeLoans',
    required: false,
    includeIfNull: false,
  )


  final int? activeLoans;



  @JsonKey(
    
    name: r'membersInArrears',
    required: false,
    includeIfNull: false,
  )


  final int? membersInArrears;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfReportPortfolioTrend200ResponseItemsInner &&
      other.date == date &&
      other.outstandingPoisha == outstandingPoisha &&
      other.arrearsPoisha == arrearsPoisha &&
      other.activeLoans == activeLoans &&
      other.membersInArrears == membersInArrears;

    @override
    int get hashCode =>
        date.hashCode +
        outstandingPoisha.hashCode +
        arrearsPoisha.hashCode +
        activeLoans.hashCode +
        membersInArrears.hashCode;

  factory MfReportPortfolioTrend200ResponseItemsInner.fromJson(Map<String, dynamic> json) => _$MfReportPortfolioTrend200ResponseItemsInnerFromJson(json);

  Map<String, dynamic> toJson() => _$MfReportPortfolioTrend200ResponseItemsInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


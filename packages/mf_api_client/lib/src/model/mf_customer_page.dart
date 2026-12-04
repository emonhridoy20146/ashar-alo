//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_customer_page_totals.dart';
import 'package:mf_api_client/src/model/mf_customer_list_item.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_customer_page.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCustomerPage {
  /// Returns a new [MfCustomerPage] instance.
  MfCustomerPage({

    required  this.items,

     this.nextCursor,

     this.total,

     this.totals,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfCustomerListItem> items;



  @JsonKey(
    
    name: r'nextCursor',
    required: false,
    includeIfNull: false,
  )


  final String? nextCursor;



  @JsonKey(
    
    name: r'total',
    required: false,
    includeIfNull: false,
  )


  final int? total;



  @JsonKey(
    
    name: r'totals',
    required: false,
    includeIfNull: false,
  )


  final MfCustomerPageTotals? totals;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCustomerPage &&
      other.items == items &&
      other.nextCursor == nextCursor &&
      other.total == total &&
      other.totals == totals;

    @override
    int get hashCode =>
        items.hashCode +
        (nextCursor == null ? 0 : nextCursor.hashCode) +
        total.hashCode +
        totals.hashCode;

  factory MfCustomerPage.fromJson(Map<String, dynamic> json) => _$MfCustomerPageFromJson(json);

  Map<String, dynamic> toJson() => _$MfCustomerPageToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_user_ref.dart';
import 'package:mf_api_client/src/model/mf_customer_list_item.dart';
import 'package:mf_api_client/src/model/mf_collection.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_search_result.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSearchResult {
  /// Returns a new [MfSearchResult] instance.
  MfSearchResult({

    required  this.customers,

    required  this.staff,

    required  this.receipts,
  });

  @JsonKey(
    
    name: r'customers',
    required: true,
    includeIfNull: false,
  )


  final List<MfCustomerListItem> customers;



  @JsonKey(
    
    name: r'staff',
    required: true,
    includeIfNull: false,
  )


  final List<MfUserRef> staff;



  @JsonKey(
    
    name: r'receipts',
    required: true,
    includeIfNull: false,
  )


  final List<MfCollection> receipts;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSearchResult &&
      other.customers == customers &&
      other.staff == staff &&
      other.receipts == receipts;

    @override
    int get hashCode =>
        customers.hashCode +
        staff.hashCode +
        receipts.hashCode;

  factory MfSearchResult.fromJson(Map<String, dynamic> json) => _$MfSearchResultFromJson(json);

  Map<String, dynamic> toJson() => _$MfSearchResultToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


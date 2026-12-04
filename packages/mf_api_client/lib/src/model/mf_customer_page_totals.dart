//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_customer_page_totals.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCustomerPageTotals {
  /// Returns a new [MfCustomerPageTotals] instance.
  MfCustomerPageTotals({

     this.outstandingPoisha,

     this.arrearsPoisha,

     this.customers,
  });

      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'outstandingPoisha',
    required: false,
    includeIfNull: false,
  )


  final int? outstandingPoisha;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'arrearsPoisha',
    required: false,
    includeIfNull: false,
  )


  final int? arrearsPoisha;



  @JsonKey(
    
    name: r'customers',
    required: false,
    includeIfNull: false,
  )


  final int? customers;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCustomerPageTotals &&
      other.outstandingPoisha == outstandingPoisha &&
      other.arrearsPoisha == arrearsPoisha &&
      other.customers == customers;

    @override
    int get hashCode =>
        outstandingPoisha.hashCode +
        arrearsPoisha.hashCode +
        customers.hashCode;

  factory MfCustomerPageTotals.fromJson(Map<String, dynamic> json) => _$MfCustomerPageTotalsFromJson(json);

  Map<String, dynamic> toJson() => _$MfCustomerPageTotalsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


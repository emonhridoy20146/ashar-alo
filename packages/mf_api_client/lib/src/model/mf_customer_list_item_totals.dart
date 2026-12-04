//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_customer_list_item_totals.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCustomerListItemTotals {
  /// Returns a new [MfCustomerListItemTotals] instance.
  MfCustomerListItemTotals({

    required  this.activeLoans,

    required  this.outstandingPoisha,

    required  this.arrearsPoisha,

    required  this.daysOverdue,

    required  this.maturedUnpaid,

     this.nextDueDate,

    required  this.dueTodayPoisha,
  });

  @JsonKey(
    
    name: r'activeLoans',
    required: true,
    includeIfNull: false,
  )


  final int activeLoans;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'outstandingPoisha',
    required: true,
    includeIfNull: false,
  )


  final int outstandingPoisha;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'arrearsPoisha',
    required: true,
    includeIfNull: false,
  )


  final int arrearsPoisha;



  @JsonKey(
    
    name: r'daysOverdue',
    required: true,
    includeIfNull: false,
  )


  final int daysOverdue;



  @JsonKey(
    
    name: r'maturedUnpaid',
    required: true,
    includeIfNull: false,
  )


  final bool maturedUnpaid;



  @JsonKey(
    
    name: r'nextDueDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? nextDueDate;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'dueTodayPoisha',
    required: true,
    includeIfNull: false,
  )


  final int dueTodayPoisha;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCustomerListItemTotals &&
      other.activeLoans == activeLoans &&
      other.outstandingPoisha == outstandingPoisha &&
      other.arrearsPoisha == arrearsPoisha &&
      other.daysOverdue == daysOverdue &&
      other.maturedUnpaid == maturedUnpaid &&
      other.nextDueDate == nextDueDate &&
      other.dueTodayPoisha == dueTodayPoisha;

    @override
    int get hashCode =>
        activeLoans.hashCode +
        outstandingPoisha.hashCode +
        arrearsPoisha.hashCode +
        daysOverdue.hashCode +
        maturedUnpaid.hashCode +
        (nextDueDate == null ? 0 : nextDueDate.hashCode) +
        dueTodayPoisha.hashCode;

  factory MfCustomerListItemTotals.fromJson(Map<String, dynamic> json) => _$MfCustomerListItemTotalsFromJson(json);

  Map<String, dynamic> toJson() => _$MfCustomerListItemTotalsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


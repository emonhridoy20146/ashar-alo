//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_customer_list_item_activity.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCustomerListItemActivity {
  /// Returns a new [MfCustomerListItemActivity] instance.
  MfCustomerListItemActivity({

    required  this.visitedToday,

     this.lastVisitAt,

     this.lastVisitByName,

    required  this.paidThisMonthPoisha,

     this.lastPaidDate,

     this.lastPaidByName,
  });

  @JsonKey(
    
    name: r'visitedToday',
    required: true,
    includeIfNull: false,
  )


  final bool visitedToday;



  @JsonKey(
    
    name: r'lastVisitAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? lastVisitAt;



  @JsonKey(
    
    name: r'lastVisitByName',
    required: false,
    includeIfNull: false,
  )


  final String? lastVisitByName;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'paidThisMonthPoisha',
    required: true,
    includeIfNull: false,
  )


  final int paidThisMonthPoisha;



  @JsonKey(
    
    name: r'lastPaidDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? lastPaidDate;



  @JsonKey(
    
    name: r'lastPaidByName',
    required: false,
    includeIfNull: false,
  )


  final String? lastPaidByName;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCustomerListItemActivity &&
      other.visitedToday == visitedToday &&
      other.lastVisitAt == lastVisitAt &&
      other.lastVisitByName == lastVisitByName &&
      other.paidThisMonthPoisha == paidThisMonthPoisha &&
      other.lastPaidDate == lastPaidDate &&
      other.lastPaidByName == lastPaidByName;

    @override
    int get hashCode =>
        visitedToday.hashCode +
        lastVisitAt.hashCode +
        lastVisitByName.hashCode +
        paidThisMonthPoisha.hashCode +
        lastPaidDate.hashCode +
        lastPaidByName.hashCode;

  factory MfCustomerListItemActivity.fromJson(Map<String, dynamic> json) => _$MfCustomerListItemActivityFromJson(json);

  Map<String, dynamic> toJson() => _$MfCustomerListItemActivityToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


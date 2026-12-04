//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_customer_list_item_promise_cycle.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCustomerListItemPromiseCycle {
  /// Returns a new [MfCustomerListItemPromiseCycle] instance.
  MfCustomerListItemPromiseCycle({

    required  this.state,

     this.promiseId,

     this.promisedDate,

     this.promisedAmountPoisha,
  });

  @JsonKey(
    
    name: r'state',
    required: true,
    includeIfNull: false,
  )


  final MfCustomerListItemPromiseCycleStateEnum state;



  @JsonKey(
    
    name: r'promiseId',
    required: false,
    includeIfNull: false,
  )


  final String? promiseId;



  @JsonKey(
    
    name: r'promisedDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? promisedDate;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'promisedAmountPoisha',
    required: false,
    includeIfNull: false,
  )


  final int? promisedAmountPoisha;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCustomerListItemPromiseCycle &&
      other.state == state &&
      other.promiseId == promiseId &&
      other.promisedDate == promisedDate &&
      other.promisedAmountPoisha == promisedAmountPoisha;

    @override
    int get hashCode =>
        state.hashCode +
        promiseId.hashCode +
        promisedDate.hashCode +
        promisedAmountPoisha.hashCode;

  factory MfCustomerListItemPromiseCycle.fromJson(Map<String, dynamic> json) => _$MfCustomerListItemPromiseCycleFromJson(json);

  Map<String, dynamic> toJson() => _$MfCustomerListItemPromiseCycleToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfCustomerListItemPromiseCycleStateEnum {
@JsonValue(r'none')
none(r'none'),
@JsonValue(r'open')
open(r'open'),
@JsonValue(r'broken')
broken(r'broken'),
@JsonValue(r'partial')
partial(r'partial'),
@JsonValue(r'resolved')
resolved(r'resolved');

const MfCustomerListItemPromiseCycleStateEnum(this.value);

final String value;

@override
String toString() => value;
}



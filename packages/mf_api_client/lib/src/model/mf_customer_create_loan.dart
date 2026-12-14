//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_loan_plan_input.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_customer_create_loan.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCustomerCreateLoan {
  /// Returns a new [MfCustomerCreateLoan] instance.
  MfCustomerCreateLoan({

    required  this.openingReceivablePoisha,

     this.receivableAsOf,

    required  this.takenOn,

    required  this.maturityDate,

     this.principalPoisha,

     this.plan,

     this.bookLoanNo,
  });

      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'openingReceivablePoisha',
    required: true,
    includeIfNull: false,
  )


  final int openingReceivablePoisha;



  @JsonKey(
    
    name: r'receivableAsOf',
    required: false,
    includeIfNull: false,
  )


  final DateTime? receivableAsOf;



  @JsonKey(
    
    name: r'takenOn',
    required: true,
    includeIfNull: false,
  )


  final DateTime takenOn;



  @JsonKey(
    
    name: r'maturityDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime maturityDate;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'principalPoisha',
    required: false,
    includeIfNull: false,
  )


  final int? principalPoisha;



  @JsonKey(
    
    name: r'plan',
    required: false,
    includeIfNull: false,
  )


  final MfLoanPlanInput? plan;



  @JsonKey(
    
    name: r'bookLoanNo',
    required: false,
    includeIfNull: false,
  )


  final String? bookLoanNo;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCustomerCreateLoan &&
      other.openingReceivablePoisha == openingReceivablePoisha &&
      other.receivableAsOf == receivableAsOf &&
      other.takenOn == takenOn &&
      other.maturityDate == maturityDate &&
      other.principalPoisha == principalPoisha &&
      other.plan == plan &&
      other.bookLoanNo == bookLoanNo;

    @override
    int get hashCode =>
        openingReceivablePoisha.hashCode +
        receivableAsOf.hashCode +
        takenOn.hashCode +
        maturityDate.hashCode +
        principalPoisha.hashCode +
        plan.hashCode +
        bookLoanNo.hashCode;

  factory MfCustomerCreateLoan.fromJson(Map<String, dynamic> json) => _$MfCustomerCreateLoanFromJson(json);

  Map<String, dynamic> toJson() => _$MfCustomerCreateLoanToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_loan_plan_input.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_loan_create.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLoanCreate {
  /// Returns a new [MfLoanCreate] instance.
  MfLoanCreate({

    required  this.customerId,

    required  this.openingReceivablePoisha,

     this.receivableAsOf,

    required  this.takenOn,

    required  this.maturityDate,

     this.principalPoisha,

     this.plan,

     this.bookLoanNo,

     this.note,
  });

  @JsonKey(
    
    name: r'customerId',
    required: true,
    includeIfNull: false,
  )


  final String customerId;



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



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLoanCreate &&
      other.customerId == customerId &&
      other.openingReceivablePoisha == openingReceivablePoisha &&
      other.receivableAsOf == receivableAsOf &&
      other.takenOn == takenOn &&
      other.maturityDate == maturityDate &&
      other.principalPoisha == principalPoisha &&
      other.plan == plan &&
      other.bookLoanNo == bookLoanNo &&
      other.note == note;

    @override
    int get hashCode =>
        customerId.hashCode +
        openingReceivablePoisha.hashCode +
        receivableAsOf.hashCode +
        takenOn.hashCode +
        maturityDate.hashCode +
        principalPoisha.hashCode +
        plan.hashCode +
        bookLoanNo.hashCode +
        note.hashCode;

  factory MfLoanCreate.fromJson(Map<String, dynamic> json) => _$MfLoanCreateFromJson(json);

  Map<String, dynamic> toJson() => _$MfLoanCreateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


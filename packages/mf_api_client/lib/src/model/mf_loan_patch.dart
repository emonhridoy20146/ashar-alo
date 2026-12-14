//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_loan_plan_input.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_loan_patch.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLoanPatch {
  /// Returns a new [MfLoanPatch] instance.
  MfLoanPatch({

     this.maturityDate,

     this.plan,

     this.bookLoanNo,

     this.note,

    required  this.reason,
  });

  @JsonKey(
    
    name: r'maturityDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? maturityDate;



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



  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final String reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLoanPatch &&
      other.maturityDate == maturityDate &&
      other.plan == plan &&
      other.bookLoanNo == bookLoanNo &&
      other.note == note &&
      other.reason == reason;

    @override
    int get hashCode =>
        maturityDate.hashCode +
        plan.hashCode +
        bookLoanNo.hashCode +
        note.hashCode +
        reason.hashCode;

  factory MfLoanPatch.fromJson(Map<String, dynamic> json) => _$MfLoanPatchFromJson(json);

  Map<String, dynamic> toJson() => _$MfLoanPatchToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


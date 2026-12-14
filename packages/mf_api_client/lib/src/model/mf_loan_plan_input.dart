//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_loan_plan_input.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLoanPlanInput {
  /// Returns a new [MfLoanPlanInput] instance.
  MfLoanPlanInput({

    required  this.instalmentAmountPoisha,

    required  this.frequency,

     this.firstDueDate,

     this.weeklyDay,
  });

      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'instalmentAmountPoisha',
    required: true,
    includeIfNull: false,
  )


  final int instalmentAmountPoisha;



  @JsonKey(
    
    name: r'frequency',
    required: true,
    includeIfNull: false,
  )


  final MfLoanPlanInputFrequencyEnum frequency;



  @JsonKey(
    
    name: r'firstDueDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? firstDueDate;



  @JsonKey(
    
    name: r'weeklyDay',
    required: false,
    includeIfNull: false,
  )


  final MfLoanPlanInputWeeklyDayEnum? weeklyDay;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLoanPlanInput &&
      other.instalmentAmountPoisha == instalmentAmountPoisha &&
      other.frequency == frequency &&
      other.firstDueDate == firstDueDate &&
      other.weeklyDay == weeklyDay;

    @override
    int get hashCode =>
        instalmentAmountPoisha.hashCode +
        frequency.hashCode +
        firstDueDate.hashCode +
        weeklyDay.hashCode;

  factory MfLoanPlanInput.fromJson(Map<String, dynamic> json) => _$MfLoanPlanInputFromJson(json);

  Map<String, dynamic> toJson() => _$MfLoanPlanInputToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfLoanPlanInputFrequencyEnum {
@JsonValue(r'daily')
daily(r'daily'),
@JsonValue(r'weekly')
weekly(r'weekly'),
@JsonValue(r'monthly')
monthly(r'monthly');

const MfLoanPlanInputFrequencyEnum(this.value);

final String value;

@override
String toString() => value;
}



enum MfLoanPlanInputWeeklyDayEnum {
@JsonValue(r'sat')
sat(r'sat'),
@JsonValue(r'sun')
sun(r'sun'),
@JsonValue(r'mon')
mon(r'mon'),
@JsonValue(r'tue')
tue(r'tue'),
@JsonValue(r'wed')
wed(r'wed'),
@JsonValue(r'thu')
thu(r'thu'),
@JsonValue(r'fri')
fri(r'fri');

const MfLoanPlanInputWeeklyDayEnum(this.value);

final String value;

@override
String toString() => value;
}



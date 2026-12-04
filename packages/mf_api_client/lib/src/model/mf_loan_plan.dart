//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_loan_plan.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLoanPlan {
  /// Returns a new [MfLoanPlan] instance.
  MfLoanPlan({

    required  this.instalmentAmountPoisha,

    required  this.frequency,

    required  this.firstDueDate,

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


  final MfLoanPlanFrequencyEnum frequency;



  @JsonKey(
    
    name: r'firstDueDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime firstDueDate;



  @JsonKey(
    
    name: r'weeklyDay',
    required: false,
    includeIfNull: false,
  )


  final MfLoanPlanWeeklyDayEnum? weeklyDay;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLoanPlan &&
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

  factory MfLoanPlan.fromJson(Map<String, dynamic> json) => _$MfLoanPlanFromJson(json);

  Map<String, dynamic> toJson() => _$MfLoanPlanToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfLoanPlanFrequencyEnum {
@JsonValue(r'daily')
daily(r'daily'),
@JsonValue(r'weekly')
weekly(r'weekly'),
@JsonValue(r'monthly')
monthly(r'monthly');

const MfLoanPlanFrequencyEnum(this.value);

final String value;

@override
String toString() => value;
}



enum MfLoanPlanWeeklyDayEnum {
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

const MfLoanPlanWeeklyDayEnum(this.value);

final String value;

@override
String toString() => value;
}



// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_loan_plan_input.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLoanPlanInput _$MfLoanPlanInputFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfLoanPlanInput', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['instalmentAmountPoisha', 'frequency'],
      );
      final val = MfLoanPlanInput(
        instalmentAmountPoisha: $checkedConvert(
          'instalmentAmountPoisha',
          (v) => (v as num).toInt(),
        ),
        frequency: $checkedConvert(
          'frequency',
          (v) => $enumDecode(_$MfLoanPlanInputFrequencyEnumEnumMap, v),
        ),
        firstDueDate: $checkedConvert(
          'firstDueDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        weeklyDay: $checkedConvert(
          'weeklyDay',
          (v) => $enumDecodeNullable(_$MfLoanPlanInputWeeklyDayEnumEnumMap, v),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfLoanPlanInputToJson(MfLoanPlanInput instance) =>
    <String, dynamic>{
      'instalmentAmountPoisha': instance.instalmentAmountPoisha,
      'frequency': _$MfLoanPlanInputFrequencyEnumEnumMap[instance.frequency]!,
      'firstDueDate': ?instance.firstDueDate?.toIso8601String(),
      'weeklyDay': ?_$MfLoanPlanInputWeeklyDayEnumEnumMap[instance.weeklyDay],
    };

const _$MfLoanPlanInputFrequencyEnumEnumMap = {
  MfLoanPlanInputFrequencyEnum.daily: 'daily',
  MfLoanPlanInputFrequencyEnum.weekly: 'weekly',
  MfLoanPlanInputFrequencyEnum.monthly: 'monthly',
};

const _$MfLoanPlanInputWeeklyDayEnumEnumMap = {
  MfLoanPlanInputWeeklyDayEnum.sat: 'sat',
  MfLoanPlanInputWeeklyDayEnum.sun: 'sun',
  MfLoanPlanInputWeeklyDayEnum.mon: 'mon',
  MfLoanPlanInputWeeklyDayEnum.tue: 'tue',
  MfLoanPlanInputWeeklyDayEnum.wed: 'wed',
  MfLoanPlanInputWeeklyDayEnum.thu: 'thu',
  MfLoanPlanInputWeeklyDayEnum.fri: 'fri',
};

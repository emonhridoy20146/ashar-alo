// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_loan_plan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLoanPlan _$MfLoanPlanFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfLoanPlan', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'instalmentAmountPoisha',
          'frequency',
          'firstDueDate',
        ],
      );
      final val = MfLoanPlan(
        instalmentAmountPoisha: $checkedConvert(
          'instalmentAmountPoisha',
          (v) => (v as num).toInt(),
        ),
        frequency: $checkedConvert(
          'frequency',
          (v) => $enumDecode(_$MfLoanPlanFrequencyEnumEnumMap, v),
        ),
        firstDueDate: $checkedConvert(
          'firstDueDate',
          (v) => DateTime.parse(v as String),
        ),
        weeklyDay: $checkedConvert(
          'weeklyDay',
          (v) => $enumDecodeNullable(_$MfLoanPlanWeeklyDayEnumEnumMap, v),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfLoanPlanToJson(MfLoanPlan instance) =>
    <String, dynamic>{
      'instalmentAmountPoisha': instance.instalmentAmountPoisha,
      'frequency': _$MfLoanPlanFrequencyEnumEnumMap[instance.frequency]!,
      'firstDueDate': instance.firstDueDate.toIso8601String(),
      'weeklyDay': ?_$MfLoanPlanWeeklyDayEnumEnumMap[instance.weeklyDay],
    };

const _$MfLoanPlanFrequencyEnumEnumMap = {
  MfLoanPlanFrequencyEnum.daily: 'daily',
  MfLoanPlanFrequencyEnum.weekly: 'weekly',
  MfLoanPlanFrequencyEnum.monthly: 'monthly',
};

const _$MfLoanPlanWeeklyDayEnumEnumMap = {
  MfLoanPlanWeeklyDayEnum.sat: 'sat',
  MfLoanPlanWeeklyDayEnum.sun: 'sun',
  MfLoanPlanWeeklyDayEnum.mon: 'mon',
  MfLoanPlanWeeklyDayEnum.tue: 'tue',
  MfLoanPlanWeeklyDayEnum.wed: 'wed',
  MfLoanPlanWeeklyDayEnum.thu: 'thu',
  MfLoanPlanWeeklyDayEnum.fri: 'fri',
};

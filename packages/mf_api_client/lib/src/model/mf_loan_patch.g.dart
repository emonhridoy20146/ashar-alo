// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_loan_patch.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLoanPatch _$MfLoanPatchFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfLoanPatch', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['reason']);
      final val = MfLoanPatch(
        maturityDate: $checkedConvert(
          'maturityDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        plan: $checkedConvert(
          'plan',
          (v) => v == null
              ? null
              : MfLoanPlanInput.fromJson(v as Map<String, dynamic>),
        ),
        bookLoanNo: $checkedConvert('bookLoanNo', (v) => v as String?),
        note: $checkedConvert('note', (v) => v as String?),
        reason: $checkedConvert('reason', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$MfLoanPatchToJson(MfLoanPatch instance) =>
    <String, dynamic>{
      'maturityDate': ?instance.maturityDate?.toIso8601String(),
      'plan': ?instance.plan?.toJson(),
      'bookLoanNo': ?instance.bookLoanNo,
      'note': ?instance.note,
      'reason': instance.reason,
    };

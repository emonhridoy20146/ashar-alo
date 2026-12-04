// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_loan_lines_inner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLoanLinesInner _$MfLoanLinesInnerFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfLoanLinesInner', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'seq',
          'dueDate',
          'amountPoisha',
          'paidPoisha',
          'status',
        ],
      );
      final val = MfLoanLinesInner(
        seq: $checkedConvert('seq', (v) => (v as num).toInt()),
        dueDate: $checkedConvert('dueDate', (v) => DateTime.parse(v as String)),
        amountPoisha: $checkedConvert(
          'amountPoisha',
          (v) => (v as num).toInt(),
        ),
        paidPoisha: $checkedConvert('paidPoisha', (v) => (v as num).toInt()),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(_$MfLoanLinesInnerStatusEnumEnumMap, v),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfLoanLinesInnerToJson(MfLoanLinesInner instance) =>
    <String, dynamic>{
      'seq': instance.seq,
      'dueDate': instance.dueDate.toIso8601String(),
      'amountPoisha': instance.amountPoisha,
      'paidPoisha': instance.paidPoisha,
      'status': _$MfLoanLinesInnerStatusEnumEnumMap[instance.status]!,
    };

const _$MfLoanLinesInnerStatusEnumEnumMap = {
  MfLoanLinesInnerStatusEnum.paid: 'paid',
  MfLoanLinesInnerStatusEnum.partial: 'partial',
  MfLoanLinesInnerStatusEnum.due: 'due',
  MfLoanLinesInnerStatusEnum.overdue: 'overdue',
  MfLoanLinesInnerStatusEnum.upcoming: 'upcoming',
};

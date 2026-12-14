// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_promise_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPromiseSummary _$MfPromiseSummaryFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPromiseSummary', json, ($checkedConvert) {
      final val = MfPromiseSummary(
        counts: $checkedConvert(
          'counts',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ),
        ),
        total: $checkedConvert('total', (v) => (v as num?)?.toInt()),
        openToday: $checkedConvert('openToday', (v) => (v as num?)?.toInt()),
        dueThisWeek: $checkedConvert(
          'dueThisWeek',
          (v) => (v as num?)?.toInt(),
        ),
        noFollowUp: $checkedConvert('noFollowUp', (v) => (v as num?)?.toInt()),
        keptRatePct: $checkedConvert('keptRatePct', (v) => v as num?),
        judgedPromisedPoisha: $checkedConvert(
          'judgedPromisedPoisha',
          (v) => (v as num?)?.toInt(),
        ),
        judgedCollectedPoisha: $checkedConvert(
          'judgedCollectedPoisha',
          (v) => (v as num?)?.toInt(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfPromiseSummaryToJson(MfPromiseSummary instance) =>
    <String, dynamic>{
      'counts': ?instance.counts,
      'total': ?instance.total,
      'openToday': ?instance.openToday,
      'dueThisWeek': ?instance.dueThisWeek,
      'noFollowUp': ?instance.noFollowUp,
      'keptRatePct': ?instance.keptRatePct,
      'judgedPromisedPoisha': ?instance.judgedPromisedPoisha,
      'judgedCollectedPoisha': ?instance.judgedCollectedPoisha,
    };

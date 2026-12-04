// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_report_rows.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfReportRows _$MfReportRowsFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfReportRows', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['rows']);
      final val = MfReportRows(
        rows: $checkedConvert(
          'rows',
          (v) => (v as List<dynamic>)
              .map(
                (e) => (e as Map<String, dynamic>).map(
                  (k, e) => MapEntry(k, e as Object),
                ),
              )
              .toList(),
        ),
        totals: $checkedConvert(
          'totals',
          (v) => (v as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as Object),
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfReportRowsToJson(MfReportRows instance) =>
    <String, dynamic>{'rows': instance.rows, 'totals': ?instance.totals};

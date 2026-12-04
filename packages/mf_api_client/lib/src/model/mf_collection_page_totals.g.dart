// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_collection_page_totals.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCollectionPageTotals _$MfCollectionPageTotalsFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfCollectionPageTotals', json, ($checkedConvert) {
  final val = MfCollectionPageTotals(
    countedPoisha: $checkedConvert(
      'countedPoisha',
      (v) => (v as num?)?.toInt(),
    ),
    byMethod: $checkedConvert(
      'byMethod',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
    byCollector: $checkedConvert(
      'byCollector',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfCollectionPageTotalsToJson(
  MfCollectionPageTotals instance,
) => <String, dynamic>{
  'countedPoisha': ?instance.countedPoisha,
  'byMethod': ?instance.byMethod,
  'byCollector': ?instance.byCollector,
};

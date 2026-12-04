// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_collection_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCollectionPage _$MfCollectionPageFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfCollectionPage', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = MfCollectionPage(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => MfCollection.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        nextCursor: $checkedConvert('nextCursor', (v) => v as String?),
        totals: $checkedConvert(
          'totals',
          (v) => v == null
              ? null
              : MfCollectionPageTotals.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfCollectionPageToJson(MfCollectionPage instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': ?instance.nextCursor,
      'totals': ?instance.totals?.toJson(),
    };

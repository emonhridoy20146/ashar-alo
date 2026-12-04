// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_customer_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCustomerPage _$MfCustomerPageFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfCustomerPage', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = MfCustomerPage(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map(
                (e) => MfCustomerListItem.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        ),
        nextCursor: $checkedConvert('nextCursor', (v) => v as String?),
        total: $checkedConvert('total', (v) => (v as num?)?.toInt()),
        totals: $checkedConvert(
          'totals',
          (v) => v == null
              ? null
              : MfCustomerPageTotals.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfCustomerPageToJson(MfCustomerPage instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': ?instance.nextCursor,
      'total': ?instance.total,
      'totals': ?instance.totals?.toJson(),
    };

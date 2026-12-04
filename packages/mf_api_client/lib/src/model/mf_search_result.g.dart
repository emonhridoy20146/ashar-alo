// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_search_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSearchResult _$MfSearchResultFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfSearchResult', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['customers', 'staff', 'receipts']);
      final val = MfSearchResult(
        customers: $checkedConvert(
          'customers',
          (v) => (v as List<dynamic>)
              .map(
                (e) => MfCustomerListItem.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        ),
        staff: $checkedConvert(
          'staff',
          (v) => (v as List<dynamic>)
              .map((e) => MfUserRef.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        receipts: $checkedConvert(
          'receipts',
          (v) => (v as List<dynamic>)
              .map((e) => MfCollection.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfSearchResultToJson(MfSearchResult instance) =>
    <String, dynamic>{
      'customers': instance.customers.map((e) => e.toJson()).toList(),
      'staff': instance.staff.map((e) => e.toJson()).toList(),
      'receipts': instance.receipts.map((e) => e.toJson()).toList(),
    };

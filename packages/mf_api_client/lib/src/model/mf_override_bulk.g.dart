// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_override_bulk.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfOverrideBulk _$MfOverrideBulkFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfOverrideBulk', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['reason', 'items']);
      final val = MfOverrideBulk(
        reason: $checkedConvert('reason', (v) => v as String),
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map(
                (e) => MfOverrideBulkItemsInner.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfOverrideBulkToJson(MfOverrideBulk instance) =>
    <String, dynamic>{
      'reason': instance.reason,
      'items': instance.items.map((e) => e.toJson()).toList(),
    };

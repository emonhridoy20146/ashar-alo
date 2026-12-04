// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_collection_void.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCollectionVoid _$MfCollectionVoidFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfCollectionVoid', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['by', 'at', 'reason']);
      final val = MfCollectionVoid(
        by: $checkedConvert(
          'by',
          (v) => MfUserRef.fromJson(v as Map<String, dynamic>),
        ),
        at: $checkedConvert('at', (v) => DateTime.parse(v as String)),
        reason: $checkedConvert('reason', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$MfCollectionVoidToJson(MfCollectionVoid instance) =>
    <String, dynamic>{
      'by': instance.by.toJson(),
      'at': instance.at.toIso8601String(),
      'reason': instance.reason,
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_collection_resolution.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCollectionResolution _$MfCollectionResolutionFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfCollectionResolution', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['action', 'by', 'at']);
  final val = MfCollectionResolution(
    action: $checkedConvert('action', (v) => v as String),
    by: $checkedConvert(
      'by',
      (v) => MfUserRef.fromJson(v as Map<String, dynamic>),
    ),
    at: $checkedConvert('at', (v) => DateTime.parse(v as String)),
    note: $checkedConvert('note', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$MfCollectionResolutionToJson(
  MfCollectionResolution instance,
) => <String, dynamic>{
  'action': instance.action,
  'by': instance.by.toJson(),
  'at': instance.at.toIso8601String(),
  'note': ?instance.note,
};

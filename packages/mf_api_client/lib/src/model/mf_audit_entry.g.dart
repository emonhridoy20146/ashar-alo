// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_audit_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAuditEntry _$MfAuditEntryFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfAuditEntry', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['id', 'at', 'action', 'entity']);
  final val = MfAuditEntry(
    id: $checkedConvert('id', (v) => v as String),
    at: $checkedConvert('at', (v) => DateTime.parse(v as String)),
    actor: $checkedConvert(
      'actor',
      (v) => v == null ? null : MfUserRef.fromJson(v as Map<String, dynamic>),
    ),
    action: $checkedConvert('action', (v) => v as String),
    entity: $checkedConvert('entity', (v) => v as String),
    entityId: $checkedConvert('entityId', (v) => v as String?),
    before: $checkedConvert(
      'before',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
    after: $checkedConvert(
      'after',
      (v) =>
          (v as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as Object)),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfAuditEntryToJson(MfAuditEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'at': instance.at.toIso8601String(),
      'actor': ?instance.actor?.toJson(),
      'action': instance.action,
      'entity': instance.entity,
      'entityId': ?instance.entityId,
      'before': ?instance.before,
      'after': ?instance.after,
    };

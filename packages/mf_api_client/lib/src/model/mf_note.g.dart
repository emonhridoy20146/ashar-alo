// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_note.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfNote _$MfNoteFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfNote', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'id',
          'clientId',
          'customerId',
          'category',
          'text',
          'createdAt',
        ],
      );
      final val = MfNote(
        id: $checkedConvert('id', (v) => v as String),
        clientId: $checkedConvert('clientId', (v) => v as String),
        customerId: $checkedConvert('customerId', (v) => v as String),
        category: $checkedConvert('category', (v) => v as String),
        text: $checkedConvert('text', (v) => v as String),
        createdBy: $checkedConvert(
          'createdBy',
          (v) =>
              v == null ? null : MfUserRef.fromJson(v as Map<String, dynamic>),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfNoteToJson(MfNote instance) => <String, dynamic>{
  'id': instance.id,
  'clientId': instance.clientId,
  'customerId': instance.customerId,
  'category': instance.category,
  'text': instance.text,
  'createdBy': ?instance.createdBy?.toJson(),
  'createdAt': instance.createdAt.toIso8601String(),
};

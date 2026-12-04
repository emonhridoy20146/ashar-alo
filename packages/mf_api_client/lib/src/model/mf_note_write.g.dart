// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_note_write.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfNoteWrite _$MfNoteWriteFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfNoteWrite', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['clientId', 'category', 'text']);
      final val = MfNoteWrite(
        clientId: $checkedConvert('clientId', (v) => v as String),
        category: $checkedConvert('category', (v) => v as String),
        text: $checkedConvert('text', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$MfNoteWriteToJson(MfNoteWrite instance) =>
    <String, dynamic>{
      'clientId': instance.clientId,
      'category': instance.category,
      'text': instance.text,
    };

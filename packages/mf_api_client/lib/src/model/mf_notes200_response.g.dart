// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_notes200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfNotes200Response _$MfNotes200ResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfNotes200Response', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = MfNotes200Response(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => MfNote.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        nextCursor: $checkedConvert('nextCursor', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfNotes200ResponseToJson(MfNotes200Response instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': ?instance.nextCursor,
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_inbox200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfInbox200Response _$MfInbox200ResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfInbox200Response', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = MfInbox200Response(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => MfInboxItem.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        nextCursor: $checkedConvert('nextCursor', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfInbox200ResponseToJson(MfInbox200Response instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': ?instance.nextCursor,
    };

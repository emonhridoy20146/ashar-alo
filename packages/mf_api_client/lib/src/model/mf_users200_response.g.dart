// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_users200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfUsers200Response _$MfUsers200ResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfUsers200Response', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = MfUsers200Response(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => MfUser.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        nextCursor: $checkedConvert('nextCursor', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfUsers200ResponseToJson(MfUsers200Response instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': ?instance.nextCursor,
    };

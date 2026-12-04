// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_visits200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfVisits200Response _$MfVisits200ResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfVisits200Response', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = MfVisits200Response(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => MfVisit.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        nextCursor: $checkedConvert('nextCursor', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfVisits200ResponseToJson(
  MfVisits200Response instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'nextCursor': ?instance.nextCursor,
};

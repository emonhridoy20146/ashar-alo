// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_collection_conflicts200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCollectionConflicts200Response _$MfCollectionConflicts200ResponseFromJson(
  Map<String, dynamic> json,
) =>
    $checkedCreate('MfCollectionConflicts200Response', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = MfCollectionConflicts200Response(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => MfCollection.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        nextCursor: $checkedConvert('nextCursor', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfCollectionConflicts200ResponseToJson(
  MfCollectionConflicts200Response instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'nextCursor': ?instance.nextCursor,
};

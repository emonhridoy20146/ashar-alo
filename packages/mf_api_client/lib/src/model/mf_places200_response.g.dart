// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_places200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPlaces200Response _$MfPlaces200ResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPlaces200Response', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = MfPlaces200Response(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => MfPlace.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfPlaces200ResponseToJson(
  MfPlaces200Response instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

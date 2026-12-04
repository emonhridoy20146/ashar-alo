// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_promises200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPromises200Response _$MfPromises200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfPromises200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfPromises200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MfPromise.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    nextCursor: $checkedConvert('nextCursor', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$MfPromises200ResponseToJson(
  MfPromises200Response instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'nextCursor': ?instance.nextCursor,
};

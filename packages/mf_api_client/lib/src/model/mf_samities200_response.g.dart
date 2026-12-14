// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_samities200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSamities200Response _$MfSamities200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfSamities200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfSamities200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MfSamity.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    nextCursor: $checkedConvert('nextCursor', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$MfSamities200ResponseToJson(
  MfSamities200Response instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'nextCursor': ?instance.nextCursor,
};

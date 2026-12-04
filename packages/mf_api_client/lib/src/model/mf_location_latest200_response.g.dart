// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_location_latest200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLocationLatest200Response _$MfLocationLatest200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfLocationLatest200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfLocationLatest200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map(
            (e) => (e as Map<String, dynamic>).map(
              (k, e) => MapEntry(k, e as Object),
            ),
          )
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfLocationLatest200ResponseToJson(
  MfLocationLatest200Response instance,
) => <String, dynamic>{'items': instance.items};

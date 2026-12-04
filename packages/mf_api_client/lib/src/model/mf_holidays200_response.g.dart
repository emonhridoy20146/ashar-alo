// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_holidays200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfHolidays200Response _$MfHolidays200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfHolidays200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfHolidays200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MfHoliday.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfHolidays200ResponseToJson(
  MfHolidays200Response instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

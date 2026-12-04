// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_notices200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfNotices200Response _$MfNotices200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfNotices200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfNotices200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MfNotice.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfNotices200ResponseToJson(
  MfNotices200Response instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

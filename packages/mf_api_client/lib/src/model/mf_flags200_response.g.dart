// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_flags200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfFlags200Response _$MfFlags200ResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfFlags200Response', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = MfFlags200Response(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => MfFlag.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfFlags200ResponseToJson(MfFlags200Response instance) =>
    <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

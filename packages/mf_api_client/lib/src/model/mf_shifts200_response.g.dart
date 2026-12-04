// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_shifts200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfShifts200Response _$MfShifts200ResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfShifts200Response', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = MfShifts200Response(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => MfShift.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfShifts200ResponseToJson(
  MfShifts200Response instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

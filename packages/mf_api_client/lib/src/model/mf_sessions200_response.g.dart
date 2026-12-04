// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_sessions200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfSessions200Response _$MfSessions200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfSessions200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items']);
  final val = MfSessions200Response(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MfSession.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$MfSessions200ResponseToJson(
  MfSessions200Response instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};

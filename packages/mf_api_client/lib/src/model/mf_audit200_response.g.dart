// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_audit200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAudit200Response _$MfAudit200ResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfAudit200Response', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = MfAudit200Response(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => MfAuditEntry.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        nextCursor: $checkedConvert('nextCursor', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfAudit200ResponseToJson(MfAudit200Response instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'nextCursor': ?instance.nextCursor,
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_leave_create.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfLeaveCreate _$MfLeaveCreateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfLeaveCreate', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['from', 'to']);
      final val = MfLeaveCreate(
        from: $checkedConvert('from', (v) => DateTime.parse(v as String)),
        to: $checkedConvert('to', (v) => DateTime.parse(v as String)),
        reason: $checkedConvert('reason', (v) => v as String?),
        clientId: $checkedConvert('clientId', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfLeaveCreateToJson(MfLeaveCreate instance) =>
    <String, dynamic>{
      'from': instance.from.toIso8601String(),
      'to': instance.to.toIso8601String(),
      'reason': ?instance.reason,
      'clientId': ?instance.clientId,
    };

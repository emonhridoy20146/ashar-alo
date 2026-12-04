// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_inbox_snooze.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfInboxSnooze _$MfInboxSnoozeFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfInboxSnooze', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['until']);
      final val = MfInboxSnooze(
        until: $checkedConvert('until', (v) => DateTime.parse(v as String)),
      );
      return val;
    });

Map<String, dynamic> _$MfInboxSnoozeToJson(MfInboxSnooze instance) =>
    <String, dynamic>{'until': instance.until.toIso8601String()};

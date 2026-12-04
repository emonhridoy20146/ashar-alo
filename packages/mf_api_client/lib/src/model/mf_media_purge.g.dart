// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_media_purge.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfMediaPurge _$MfMediaPurgeFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfMediaPurge', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['month', 'confirm']);
      final val = MfMediaPurge(
        month: $checkedConvert('month', (v) => v as String),
        confirm: $checkedConvert('confirm', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$MfMediaPurgeToJson(MfMediaPurge instance) =>
    <String, dynamic>{'month': instance.month, 'confirm': instance.confirm};

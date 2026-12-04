// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_password_change.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfPasswordChange _$MfPasswordChangeFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfPasswordChange', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['current', 'next']);
      final val = MfPasswordChange(
        current: $checkedConvert('current', (v) => v as String),
        next: $checkedConvert('next', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$MfPasswordChangeToJson(MfPasswordChange instance) =>
    <String, dynamic>{'current': instance.current, 'next': instance.next};

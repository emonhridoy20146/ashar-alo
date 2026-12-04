// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_temporary_password.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfTemporaryPassword _$MfTemporaryPasswordFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfTemporaryPassword', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['temporaryPassword']);
      final val = MfTemporaryPassword(
        temporaryPassword: $checkedConvert(
          'temporaryPassword',
          (v) => v as String,
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfTemporaryPasswordToJson(
  MfTemporaryPassword instance,
) => <String, dynamic>{'temporaryPassword': instance.temporaryPassword};

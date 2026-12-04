// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_user_create201_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfUserCreate201Response _$MfUserCreate201ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfUserCreate201Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['user', 'temporaryPassword']);
  final val = MfUserCreate201Response(
    user: $checkedConvert(
      'user',
      (v) => MfUser.fromJson(v as Map<String, dynamic>),
    ),
    temporaryPassword: $checkedConvert('temporaryPassword', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$MfUserCreate201ResponseToJson(
  MfUserCreate201Response instance,
) => <String, dynamic>{
  'user': instance.user.toJson(),
  'temporaryPassword': instance.temporaryPassword,
};

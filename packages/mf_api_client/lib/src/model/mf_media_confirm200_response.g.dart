// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_media_confirm200_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfMediaConfirm200Response _$MfMediaConfirm200ResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfMediaConfirm200Response', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['ok']);
  final val = MfMediaConfirm200Response(
    ok: $checkedConvert('ok', (v) => v as bool),
  );
  return val;
});

Map<String, dynamic> _$MfMediaConfirm200ResponseToJson(
  MfMediaConfirm200Response instance,
) => <String, dynamic>{'ok': instance.ok};

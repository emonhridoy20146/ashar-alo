// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_customer_all_of_photo.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCustomerAllOfPhoto _$MfCustomerAllOfPhotoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MfCustomerAllOfPhoto', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['mediaId']);
  final val = MfCustomerAllOfPhoto(
    mediaId: $checkedConvert('mediaId', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$MfCustomerAllOfPhotoToJson(
  MfCustomerAllOfPhoto instance,
) => <String, dynamic>{'mediaId': instance.mediaId};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_app_config_org.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfAppConfigOrg _$MfAppConfigOrgFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfAppConfigOrg', json, ($checkedConvert) {
      final val = MfAppConfigOrg(
        nameBn: $checkedConvert('nameBn', (v) => v as String?),
        nameEn: $checkedConvert('nameEn', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfAppConfigOrgToJson(MfAppConfigOrg instance) =>
    <String, dynamic>{'nameBn': ?instance.nameBn, 'nameEn': ?instance.nameEn};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_duplicates_check.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfDuplicatesCheck _$MfDuplicatesCheckFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfDuplicatesCheck', json, ($checkedConvert) {
      final val = MfDuplicatesCheck(
        nid: $checkedConvert('nid', (v) => v as String?),
        phone: $checkedConvert('phone', (v) => v as String?),
        guarantorPhone: $checkedConvert('guarantorPhone', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfDuplicatesCheckToJson(MfDuplicatesCheck instance) =>
    <String, dynamic>{
      'nid': ?instance.nid,
      'phone': ?instance.phone,
      'guarantorPhone': ?instance.guarantorPhone,
    };

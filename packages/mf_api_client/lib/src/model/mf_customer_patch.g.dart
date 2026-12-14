// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_customer_patch.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCustomerPatch _$MfCustomerPatchFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfCustomerPatch', json, ($checkedConvert) {
      final val = MfCustomerPatch(
        name: $checkedConvert(
          'name',
          (v) => v == null ? null : MfName.fromJson(v as Map<String, dynamic>),
        ),
        fatherName: $checkedConvert('fatherName', (v) => v as String?),
        motherName: $checkedConvert('motherName', (v) => v as String?),
        phone: $checkedConvert('phone', (v) => v as String?),
        address: $checkedConvert(
          'address',
          (v) =>
              v == null ? null : MfAddress.fromJson(v as Map<String, dynamic>),
        ),
        nid: $checkedConvert('nid', (v) => v as String?),
        guarantor: $checkedConvert(
          'guarantor',
          (v) => v == null
              ? null
              : MfGuarantor.fromJson(v as Map<String, dynamic>),
        ),
        memberNo: $checkedConvert('memberNo', (v) => v as String?),
        note: $checkedConvert('note', (v) => v as String?),
        samityId: $checkedConvert('samityId', (v) => v as String?),
        reason: $checkedConvert('reason', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$MfCustomerPatchToJson(MfCustomerPatch instance) =>
    <String, dynamic>{
      'name': ?instance.name?.toJson(),
      'fatherName': ?instance.fatherName,
      'motherName': ?instance.motherName,
      'phone': ?instance.phone,
      'address': ?instance.address?.toJson(),
      'nid': ?instance.nid,
      'guarantor': ?instance.guarantor?.toJson(),
      'memberNo': ?instance.memberNo,
      'note': ?instance.note,
      'samityId': ?instance.samityId,
      'reason': ?instance.reason,
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mf_customer_create.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MfCustomerCreate _$MfCustomerCreateFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MfCustomerCreate', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'branchId',
          'name',
          'fatherName',
          'motherName',
          'phone',
          'address',
          'guarantor',
          'loan',
        ],
      );
      final val = MfCustomerCreate(
        branchId: $checkedConvert('branchId', (v) => v as String),
        name: $checkedConvert(
          'name',
          (v) => MfName.fromJson(v as Map<String, dynamic>),
        ),
        fatherName: $checkedConvert('fatherName', (v) => v as String),
        motherName: $checkedConvert('motherName', (v) => v as String),
        phone: $checkedConvert('phone', (v) => v as String),
        address: $checkedConvert(
          'address',
          (v) => MfAddress.fromJson(v as Map<String, dynamic>),
        ),
        nid: $checkedConvert('nid', (v) => v as String?),
        guarantor: $checkedConvert(
          'guarantor',
          (v) => MfGuarantor.fromJson(v as Map<String, dynamic>),
        ),
        memberNo: $checkedConvert('memberNo', (v) => v as String?),
        note: $checkedConvert('note', (v) => v as String?),
        assigneeId: $checkedConvert('assigneeId', (v) => v as String?),
        loan: $checkedConvert(
          'loan',
          (v) => MfCustomerCreateLoan.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MfCustomerCreateToJson(MfCustomerCreate instance) =>
    <String, dynamic>{
      'branchId': instance.branchId,
      'name': instance.name.toJson(),
      'fatherName': instance.fatherName,
      'motherName': instance.motherName,
      'phone': instance.phone,
      'address': instance.address.toJson(),
      'nid': ?instance.nid,
      'guarantor': instance.guarantor.toJson(),
      'memberNo': ?instance.memberNo,
      'note': ?instance.note,
      'assigneeId': ?instance.assigneeId,
      'loan': instance.loan.toJson(),
    };

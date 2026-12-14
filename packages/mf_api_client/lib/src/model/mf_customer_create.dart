//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_address.dart';
import 'package:mf_api_client/src/model/mf_guarantor.dart';
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:mf_api_client/src/model/mf_customer_create_loan.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_customer_create.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCustomerCreate {
  /// Returns a new [MfCustomerCreate] instance.
  MfCustomerCreate({

    required  this.branchId,

     this.samityId,

    required  this.name,

     this.fatherName,

     this.motherName,

    required  this.phone,

     this.address,

     this.nid,

     this.guarantor,

     this.memberNo,

     this.note,

     this.assigneeId,

    required  this.loan,
  });

  @JsonKey(
    
    name: r'branchId',
    required: true,
    includeIfNull: false,
  )


  final String branchId;



      /// Optional. Must be an active samity of `branchId` inside the caller's samity limit (else 400). Required (400) when `mf.customers.samityRequired` is on and the branch has an active samity, and always for a caller limited to some samities.
  @JsonKey(
    
    name: r'samityId',
    required: false,
    includeIfNull: false,
  )


  final String? samityId;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final MfName name;



  @JsonKey(
    
    name: r'fatherName',
    required: false,
    includeIfNull: false,
  )


  final String? fatherName;



  @JsonKey(
    
    name: r'motherName',
    required: false,
    includeIfNull: false,
  )


  final String? motherName;



  @JsonKey(
    
    name: r'phone',
    required: true,
    includeIfNull: false,
  )


  final String phone;



  @JsonKey(
    
    name: r'address',
    required: false,
    includeIfNull: false,
  )


  final MfAddress? address;



  @JsonKey(
    
    name: r'nid',
    required: false,
    includeIfNull: false,
  )


  final String? nid;



  @JsonKey(
    
    name: r'guarantor',
    required: false,
    includeIfNull: false,
  )


  final MfGuarantor? guarantor;



  @JsonKey(
    
    name: r'memberNo',
    required: false,
    includeIfNull: false,
  )


  final String? memberNo;



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;



  @JsonKey(
    
    name: r'assigneeId',
    required: false,
    includeIfNull: false,
  )


  final String? assigneeId;



  @JsonKey(
    
    name: r'loan',
    required: true,
    includeIfNull: false,
  )


  final MfCustomerCreateLoan loan;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCustomerCreate &&
      other.branchId == branchId &&
      other.samityId == samityId &&
      other.name == name &&
      other.fatherName == fatherName &&
      other.motherName == motherName &&
      other.phone == phone &&
      other.address == address &&
      other.nid == nid &&
      other.guarantor == guarantor &&
      other.memberNo == memberNo &&
      other.note == note &&
      other.assigneeId == assigneeId &&
      other.loan == loan;

    @override
    int get hashCode =>
        branchId.hashCode +
        (samityId == null ? 0 : samityId.hashCode) +
        name.hashCode +
        fatherName.hashCode +
        motherName.hashCode +
        phone.hashCode +
        address.hashCode +
        nid.hashCode +
        guarantor.hashCode +
        memberNo.hashCode +
        note.hashCode +
        assigneeId.hashCode +
        loan.hashCode;

  factory MfCustomerCreate.fromJson(Map<String, dynamic> json) => _$MfCustomerCreateFromJson(json);

  Map<String, dynamic> toJson() => _$MfCustomerCreateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


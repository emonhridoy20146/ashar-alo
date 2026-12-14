//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_address.dart';
import 'package:mf_api_client/src/model/mf_guarantor.dart';
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_customer_patch.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCustomerPatch {
  /// Returns a new [MfCustomerPatch] instance.
  MfCustomerPatch({

     this.name,

     this.fatherName,

     this.motherName,

     this.phone,

     this.address,

     this.nid,

     this.guarantor,

     this.memberNo,

     this.note,

     this.samityId,

     this.reason,
  });

  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final MfName? name;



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
    required: false,
    includeIfNull: false,
  )


  final String? phone;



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



      /// Move the member to another samity of the same branch (null = none; refused for a limited caller and when `mf.customers.samityRequired` applies). Copies on the member's loans, collections, promises, visits, pin proposals and notes follow; the audit and history keep the old and new samity (name and code).
  @JsonKey(
    
    name: r'samityId',
    required: false,
    includeIfNull: false,
  )


  final String? samityId;



      /// Required for name, father name and NID changes
  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCustomerPatch &&
      other.name == name &&
      other.fatherName == fatherName &&
      other.motherName == motherName &&
      other.phone == phone &&
      other.address == address &&
      other.nid == nid &&
      other.guarantor == guarantor &&
      other.memberNo == memberNo &&
      other.note == note &&
      other.samityId == samityId &&
      other.reason == reason;

    @override
    int get hashCode =>
        name.hashCode +
        fatherName.hashCode +
        motherName.hashCode +
        phone.hashCode +
        address.hashCode +
        nid.hashCode +
        guarantor.hashCode +
        memberNo.hashCode +
        note.hashCode +
        (samityId == null ? 0 : samityId.hashCode) +
        reason.hashCode;

  factory MfCustomerPatch.fromJson(Map<String, dynamic> json) => _$MfCustomerPatchFromJson(json);

  Map<String, dynamic> toJson() => _$MfCustomerPatchToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


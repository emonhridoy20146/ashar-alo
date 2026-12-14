//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_address.dart';
import 'package:mf_api_client/src/model/mf_user_ref.dart';
import 'package:mf_api_client/src/model/mf_pay_state.dart';
import 'package:mf_api_client/src/model/mf_customer_list_item_promise_cycle.dart';
import 'package:mf_api_client/src/model/mf_customer_list_item_totals.dart';
import 'package:mf_api_client/src/model/mf_branch_ref.dart';
import 'package:mf_api_client/src/model/mf_customer_all_of_photo.dart';
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:mf_api_client/src/model/mf_customer_list_item_location.dart';
import 'package:mf_api_client/src/model/mf_phone.dart';
import 'package:mf_api_client/src/model/mf_customer_list_item_activity.dart';
import 'package:mf_api_client/src/model/mf_guarantor.dart';
import 'package:mf_api_client/src/model/mf_loan.dart';
import 'package:mf_api_client/src/model/mf_samity_ref.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_customer.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCustomer {
  /// Returns a new [MfCustomer] instance.
  MfCustomer({

    required  this.id,

    required  this.code,

     this.memberNo,

    required  this.branch,

     this.samityId,

     this.samity,

    required  this.name,

    required  this.fatherName,

    required  this.phone,

     this.nidLast4,

     this.location,

    required  this.status,

    required  this.payState,

    required  this.totals,

    required  this.promiseCycle,

    required  this.activity,

     this.assignee,

    required  this.updatedAt,

    required  this.motherName,

    required  this.address,

     this.nid,

    required  this.phones,

    required  this.guarantor,

     this.photo,

     this.note,

     this.closedReason,

    required  this.loans,

    required  this.version,

    required  this.createdAt,

    required  this.createdBy,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'code',
    required: true,
    includeIfNull: false,
  )


  final String code;



  @JsonKey(
    
    name: r'memberNo',
    required: false,
    includeIfNull: false,
  )


  final String? memberNo;



  @JsonKey(
    
    name: r'branch',
    required: true,
    includeIfNull: false,
  )


  final MfBranchRef branch;



  @JsonKey(
    
    name: r'samityId',
    required: false,
    includeIfNull: false,
  )


  final String? samityId;



  @JsonKey(
    
    name: r'samity',
    required: false,
    includeIfNull: false,
  )


  final MfSamityRef? samity;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final MfName name;



  @JsonKey(
    
    name: r'fatherName',
    required: true,
    includeIfNull: false,
  )


  final String fatherName;



      /// +8801…; masked only in logs, never in the API
  @JsonKey(
    
    name: r'phone',
    required: true,
    includeIfNull: false,
  )


  final String phone;



  @JsonKey(
    
    name: r'nidLast4',
    required: false,
    includeIfNull: false,
  )


  final String? nidLast4;



  @JsonKey(
    
    name: r'location',
    required: false,
    includeIfNull: false,
  )


  final MfCustomerListItemLocation? location;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final MfCustomerStatusEnum status;



  @JsonKey(
    
    name: r'payState',
    required: true,
    includeIfNull: false,
  )


  final MfPayState payState;



  @JsonKey(
    
    name: r'totals',
    required: true,
    includeIfNull: false,
  )


  final MfCustomerListItemTotals totals;



  @JsonKey(
    
    name: r'promiseCycle',
    required: true,
    includeIfNull: false,
  )


  final MfCustomerListItemPromiseCycle promiseCycle;



  @JsonKey(
    
    name: r'activity',
    required: true,
    includeIfNull: false,
  )


  final MfCustomerListItemActivity activity;



  @JsonKey(
    
    name: r'assignee',
    required: false,
    includeIfNull: false,
  )


  final MfUserRef? assignee;



  @JsonKey(
    
    name: r'updatedAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime updatedAt;



  @JsonKey(
    
    name: r'motherName',
    required: true,
    includeIfNull: false,
  )


  final String motherName;



  @JsonKey(
    
    name: r'address',
    required: true,
    includeIfNull: false,
  )


  final MfAddress address;



      /// Full NID only with mf.customer.nid.view; null otherwise
  @JsonKey(
    
    name: r'nid',
    required: false,
    includeIfNull: false,
  )


  final String? nid;



  @JsonKey(
    
    name: r'phones',
    required: true,
    includeIfNull: false,
  )


  final List<MfPhone> phones;



  @JsonKey(
    
    name: r'guarantor',
    required: true,
    includeIfNull: false,
  )


  final MfGuarantor guarantor;



  @JsonKey(
    
    name: r'photo',
    required: false,
    includeIfNull: false,
  )


  final MfCustomerAllOfPhoto? photo;



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;



  @JsonKey(
    
    name: r'closedReason',
    required: false,
    includeIfNull: false,
  )


  final String? closedReason;



  @JsonKey(
    
    name: r'loans',
    required: true,
    includeIfNull: false,
  )


  final List<MfLoan> loans;



  @JsonKey(
    
    name: r'version',
    required: true,
    includeIfNull: false,
  )


  final int version;



  @JsonKey(
    
    name: r'createdAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;



  @JsonKey(
    
    name: r'createdBy',
    required: true,
    includeIfNull: false,
  )


  final MfUserRef createdBy;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCustomer &&
      other.id == id &&
      other.code == code &&
      other.memberNo == memberNo &&
      other.branch == branch &&
      other.samityId == samityId &&
      other.samity == samity &&
      other.name == name &&
      other.fatherName == fatherName &&
      other.phone == phone &&
      other.nidLast4 == nidLast4 &&
      other.location == location &&
      other.status == status &&
      other.payState == payState &&
      other.totals == totals &&
      other.promiseCycle == promiseCycle &&
      other.activity == activity &&
      other.assignee == assignee &&
      other.updatedAt == updatedAt &&
      other.motherName == motherName &&
      other.address == address &&
      other.nid == nid &&
      other.phones == phones &&
      other.guarantor == guarantor &&
      other.photo == photo &&
      other.note == note &&
      other.closedReason == closedReason &&
      other.loans == loans &&
      other.version == version &&
      other.createdAt == createdAt &&
      other.createdBy == createdBy;

    @override
    int get hashCode =>
        id.hashCode +
        code.hashCode +
        memberNo.hashCode +
        branch.hashCode +
        samityId.hashCode +
        samity.hashCode +
        name.hashCode +
        fatherName.hashCode +
        phone.hashCode +
        nidLast4.hashCode +
        location.hashCode +
        status.hashCode +
        payState.hashCode +
        totals.hashCode +
        promiseCycle.hashCode +
        activity.hashCode +
        assignee.hashCode +
        updatedAt.hashCode +
        motherName.hashCode +
        address.hashCode +
        (nid == null ? 0 : nid.hashCode) +
        phones.hashCode +
        guarantor.hashCode +
        photo.hashCode +
        note.hashCode +
        closedReason.hashCode +
        loans.hashCode +
        version.hashCode +
        createdAt.hashCode +
        createdBy.hashCode;

  factory MfCustomer.fromJson(Map<String, dynamic> json) => _$MfCustomerFromJson(json);

  Map<String, dynamic> toJson() => _$MfCustomerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfCustomerStatusEnum {
@JsonValue(r'active')
active(r'active'),
@JsonValue(r'inactive')
inactive(r'inactive'),
@JsonValue(r'closed')
closed(r'closed');

const MfCustomerStatusEnum(this.value);

final String value;

@override
String toString() => value;
}



//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_user_ref.dart';
import 'package:mf_api_client/src/model/mf_pay_state.dart';
import 'package:mf_api_client/src/model/mf_customer_list_item_promise_cycle.dart';
import 'package:mf_api_client/src/model/mf_customer_list_item_activity.dart';
import 'package:mf_api_client/src/model/mf_customer_list_item_totals.dart';
import 'package:mf_api_client/src/model/mf_branch_ref.dart';
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:mf_api_client/src/model/mf_customer_list_item_location.dart';
import 'package:mf_api_client/src/model/mf_samity_ref.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_customer_list_item.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCustomerListItem {
  /// Returns a new [MfCustomerListItem] instance.
  MfCustomerListItem({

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


  final MfCustomerListItemStatusEnum status;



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





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCustomerListItem &&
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
      other.updatedAt == updatedAt;

    @override
    int get hashCode =>
        id.hashCode +
        code.hashCode +
        memberNo.hashCode +
        branch.hashCode +
        (samityId == null ? 0 : samityId.hashCode) +
        (samity == null ? 0 : samity.hashCode) +
        name.hashCode +
        fatherName.hashCode +
        phone.hashCode +
        (nidLast4 == null ? 0 : nidLast4.hashCode) +
        location.hashCode +
        status.hashCode +
        payState.hashCode +
        totals.hashCode +
        promiseCycle.hashCode +
        activity.hashCode +
        assignee.hashCode +
        updatedAt.hashCode;

  factory MfCustomerListItem.fromJson(Map<String, dynamic> json) => _$MfCustomerListItemFromJson(json);

  Map<String, dynamic> toJson() => _$MfCustomerListItemToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfCustomerListItemStatusEnum {
@JsonValue(r'active')
active(r'active'),
@JsonValue(r'inactive')
inactive(r'inactive'),
@JsonValue(r'closed')
closed(r'closed');

const MfCustomerListItemStatusEnum(this.value);

final String value;

@override
String toString() => value;
}



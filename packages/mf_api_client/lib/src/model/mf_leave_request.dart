//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_user_ref.dart';
import 'package:mf_api_client/src/model/mf_leave_request_branch.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_leave_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLeaveRequest {
  /// Returns a new [MfLeaveRequest] instance.
  MfLeaveRequest({

    required  this.id,

    required  this.userId,

    required  this.from,

    required  this.to,

    required  this.status,

     this.reason,

     this.days,

     this.user,

     this.branch,

     this.approvedDaysThisYear,

     this.annualDays,

     this.createdAt,

     this.decidedAt,

     this.decisionReason,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'userId',
    required: true,
    includeIfNull: false,
  )


  final String userId;



  @JsonKey(
    
    name: r'from',
    required: true,
    includeIfNull: false,
  )


  final DateTime from;



  @JsonKey(
    
    name: r'to',
    required: true,
    includeIfNull: false,
  )


  final DateTime to;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final MfLeaveRequestStatusEnum status;



  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;



      /// Added in 1.73.0: calendar days asked, both ends included.
  @JsonKey(
    
    name: r'days',
    required: false,
    includeIfNull: false,
  )


  final int? days;



  @JsonKey(
    
    name: r'user',
    required: false,
    includeIfNull: false,
  )


  final MfUserRef? user;



  @JsonKey(
    
    name: r'branch',
    required: false,
    includeIfNull: false,
  )


  final MfLeaveRequestBranch? branch;



      /// Added in 1.73.0: days of approved leave of this person in the current Dhaka year.
  @JsonKey(
    
    name: r'approvedDaysThisYear',
    required: false,
    includeIfNull: false,
  )


  final int? approvedDaysThisYear;



      /// Added in 1.73.0: yearly allowance from setting mf.leave.annualDays; absent when none is set.
  @JsonKey(
    
    name: r'annualDays',
    required: false,
    includeIfNull: false,
  )


  final int? annualDays;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;



  @JsonKey(
    
    name: r'decidedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? decidedAt;



  @JsonKey(
    
    name: r'decisionReason',
    required: false,
    includeIfNull: false,
  )


  final String? decisionReason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLeaveRequest &&
      other.id == id &&
      other.userId == userId &&
      other.from == from &&
      other.to == to &&
      other.status == status &&
      other.reason == reason &&
      other.days == days &&
      other.user == user &&
      other.branch == branch &&
      other.approvedDaysThisYear == approvedDaysThisYear &&
      other.annualDays == annualDays &&
      other.createdAt == createdAt &&
      other.decidedAt == decidedAt &&
      other.decisionReason == decisionReason;

    @override
    int get hashCode =>
        id.hashCode +
        userId.hashCode +
        from.hashCode +
        to.hashCode +
        status.hashCode +
        reason.hashCode +
        days.hashCode +
        user.hashCode +
        branch.hashCode +
        approvedDaysThisYear.hashCode +
        (annualDays == null ? 0 : annualDays.hashCode) +
        createdAt.hashCode +
        decidedAt.hashCode +
        decisionReason.hashCode;

  factory MfLeaveRequest.fromJson(Map<String, dynamic> json) => _$MfLeaveRequestFromJson(json);

  Map<String, dynamic> toJson() => _$MfLeaveRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfLeaveRequestStatusEnum {
@JsonValue(r'pending')
pending(r'pending'),
@JsonValue(r'approved')
approved(r'approved'),
@JsonValue(r'rejected')
rejected(r'rejected'),
@JsonValue(r'cancelled')
cancelled(r'cancelled');

const MfLeaveRequestStatusEnum(this.value);

final String value;

@override
String toString() => value;
}



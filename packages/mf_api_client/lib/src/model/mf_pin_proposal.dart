//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_point.dart';
import 'package:mf_api_client/src/model/mf_user_ref.dart';
import 'package:mf_api_client/src/model/mf_branch_ref.dart';
import 'package:mf_api_client/src/model/mf_member_ref.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_pin_proposal.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPinProposal {
  /// Returns a new [MfPinProposal] instance.
  MfPinProposal({

    required  this.id,

    required  this.customerId,

     this.customer,

     this.branch,

    required  this.status,

    required  this.method,

    required  this.point,

     this.accuracyM,

     this.mock,

     this.currentPoint,

     this.distanceM,

     this.proposedBy,

     this.createdAt,

     this.decidedBy,

     this.decidedAt,

     this.reason,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'customerId',
    required: true,
    includeIfNull: false,
  )


  final String customerId;



  @JsonKey(
    
    name: r'customer',
    required: false,
    includeIfNull: false,
  )


  final MfMemberRef? customer;



  @JsonKey(
    
    name: r'branch',
    required: false,
    includeIfNull: false,
  )


  final MfBranchRef? branch;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final MfPinProposalStatusEnum status;



  @JsonKey(
    
    name: r'method',
    required: true,
    includeIfNull: false,
  )


  final MfPinProposalMethodEnum method;



  @JsonKey(
    
    name: r'point',
    required: true,
    includeIfNull: false,
  )


  final MfPoint point;



  @JsonKey(
    
    name: r'accuracyM',
    required: false,
    includeIfNull: false,
  )


  final num? accuracyM;



  @JsonKey(
    
    name: r'mock',
    required: false,
    includeIfNull: false,
  )


  final bool? mock;



  @JsonKey(
    
    name: r'currentPoint',
    required: false,
    includeIfNull: false,
  )


  final MfPoint? currentPoint;



  @JsonKey(
    
    name: r'distanceM',
    required: false,
    includeIfNull: false,
  )


  final num? distanceM;



  @JsonKey(
    
    name: r'proposedBy',
    required: false,
    includeIfNull: false,
  )


  final MfUserRef? proposedBy;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;



  @JsonKey(
    
    name: r'decidedBy',
    required: false,
    includeIfNull: false,
  )


  final MfUserRef? decidedBy;



  @JsonKey(
    
    name: r'decidedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? decidedAt;



  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPinProposal &&
      other.id == id &&
      other.customerId == customerId &&
      other.customer == customer &&
      other.branch == branch &&
      other.status == status &&
      other.method == method &&
      other.point == point &&
      other.accuracyM == accuracyM &&
      other.mock == mock &&
      other.currentPoint == currentPoint &&
      other.distanceM == distanceM &&
      other.proposedBy == proposedBy &&
      other.createdAt == createdAt &&
      other.decidedBy == decidedBy &&
      other.decidedAt == decidedAt &&
      other.reason == reason;

    @override
    int get hashCode =>
        id.hashCode +
        customerId.hashCode +
        customer.hashCode +
        branch.hashCode +
        status.hashCode +
        method.hashCode +
        point.hashCode +
        accuracyM.hashCode +
        mock.hashCode +
        (currentPoint == null ? 0 : currentPoint.hashCode) +
        distanceM.hashCode +
        proposedBy.hashCode +
        createdAt.hashCode +
        decidedBy.hashCode +
        decidedAt.hashCode +
        reason.hashCode;

  factory MfPinProposal.fromJson(Map<String, dynamic> json) => _$MfPinProposalFromJson(json);

  Map<String, dynamic> toJson() => _$MfPinProposalToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfPinProposalStatusEnum {
@JsonValue(r'pending')
pending(r'pending'),
@JsonValue(r'approved')
approved(r'approved'),
@JsonValue(r'rejected')
rejected(r'rejected'),
@JsonValue(r'superseded')
superseded(r'superseded');

const MfPinProposalStatusEnum(this.value);

final String value;

@override
String toString() => value;
}



enum MfPinProposalMethodEnum {
@JsonValue(r'gps')
gps(r'gps'),
@JsonValue(r'map')
map(r'map');

const MfPinProposalMethodEnum(this.value);

final String value;

@override
String toString() => value;
}



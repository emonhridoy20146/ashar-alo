//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_user_ref.dart';
import 'package:mf_api_client/src/model/mf_promise_customer.dart';
import 'package:mf_api_client/src/model/mf_promise.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_promise_detail.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPromiseDetail {
  /// Returns a new [MfPromiseDetail] instance.
  MfPromiseDetail({

    required  this.id,

    required  this.clientId,

     this.customerId,

     this.loanId,

     this.branchId,

     this.createdBy,

     this.customer,

     this.branch,

     this.promisedDate,

     this.promisedAmountPoisha,

     this.status,

     this.paidTowardPoisha,

     this.shortfallPoisha,

     this.daysLate,

     this.followUpOf,

     this.followUpId,

     this.chainRootId,

     this.attempt,

     this.note,

     this.createdAt,

     this.closedAt,

     this.cancelReason,

     this.reasonCode,

     this.cancelledBy,

     this.resolveNote,

     this.resolvedBy,

     this.resolvedAt,

     this.resolvedFrom,

     this.chain,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'clientId',
    required: true,
    includeIfNull: false,
  )


  final String clientId;



  @JsonKey(
    
    name: r'customerId',
    required: false,
    includeIfNull: false,
  )


  final String? customerId;



  @JsonKey(
    
    name: r'loanId',
    required: false,
    includeIfNull: false,
  )


  final String? loanId;



  @JsonKey(
    
    name: r'branchId',
    required: false,
    includeIfNull: false,
  )


  final String? branchId;



  @JsonKey(
    
    name: r'createdBy',
    required: false,
    includeIfNull: false,
  )


  final MfUserRef? createdBy;



  @JsonKey(
    
    name: r'customer',
    required: false,
    includeIfNull: false,
  )


  final MfPromiseCustomer? customer;



  @JsonKey(
    
    name: r'branch',
    required: false,
    includeIfNull: false,
  )


  final MfPromiseCustomer? branch;



  @JsonKey(
    
    name: r'promisedDate',
    required: false,
    includeIfNull: false,
  )


  final DateTime? promisedDate;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'promisedAmountPoisha',
    required: false,
    includeIfNull: false,
  )


  final int? promisedAmountPoisha;



  @JsonKey(
    
    name: r'status',
    required: false,
    includeIfNull: false,
  )


  final MfPromiseDetailStatusEnum? status;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'paidTowardPoisha',
    required: false,
    includeIfNull: false,
  )


  final int? paidTowardPoisha;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'shortfallPoisha',
    required: false,
    includeIfNull: false,
  )


  final int? shortfallPoisha;



      /// Days from the promised date to the day it was kept or resolved, or to today while it is unpaid; 0 for cancelled / superseded.
  @JsonKey(
    
    name: r'daysLate',
    required: false,
    includeIfNull: false,
  )


  final int? daysLate;



  @JsonKey(
    
    name: r'followUpOf',
    required: false,
    includeIfNull: false,
  )


  final String? followUpOf;



      /// The newest follow-up that is not cancelled; null = nobody followed up.
  @JsonKey(
    
    name: r'followUpId',
    required: false,
    includeIfNull: false,
  )


  final String? followUpId;



  @JsonKey(
    
    name: r'chainRootId',
    required: false,
    includeIfNull: false,
  )


  final String? chainRootId;



  @JsonKey(
    
    name: r'attempt',
    required: false,
    includeIfNull: false,
  )


  final int? attempt;



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;



  @JsonKey(
    
    name: r'createdAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? createdAt;



  @JsonKey(
    
    name: r'closedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? closedAt;



  @JsonKey(
    
    name: r'cancelReason',
    required: false,
    includeIfNull: false,
  )


  final String? cancelReason;



      /// Cancel: customer_asked, wrong_amount, wrong_date, member_unreachable, entered_by_mistake, other. Resolve: paid_outside_app, rescheduled, member_unreachable, waived, other.
  @JsonKey(
    
    name: r'reasonCode',
    required: false,
    includeIfNull: false,
  )


  final String? reasonCode;



  @JsonKey(
    
    name: r'cancelledBy',
    required: false,
    includeIfNull: false,
  )


  final MfUserRef? cancelledBy;



  @JsonKey(
    
    name: r'resolveNote',
    required: false,
    includeIfNull: false,
  )


  final String? resolveNote;



  @JsonKey(
    
    name: r'resolvedBy',
    required: false,
    includeIfNull: false,
  )


  final MfUserRef? resolvedBy;



  @JsonKey(
    
    name: r'resolvedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? resolvedAt;



      /// The status the office resolved it from: open, broken or partially_kept.
  @JsonKey(
    
    name: r'resolvedFrom',
    required: false,
    includeIfNull: false,
  )


  final String? resolvedFrom;



      /// Every promise of the chain, original first (attempt, then time).
  @JsonKey(
    
    name: r'chain',
    required: false,
    includeIfNull: false,
  )


  final List<MfPromise>? chain;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPromiseDetail &&
      other.id == id &&
      other.clientId == clientId &&
      other.customerId == customerId &&
      other.loanId == loanId &&
      other.branchId == branchId &&
      other.createdBy == createdBy &&
      other.customer == customer &&
      other.branch == branch &&
      other.promisedDate == promisedDate &&
      other.promisedAmountPoisha == promisedAmountPoisha &&
      other.status == status &&
      other.paidTowardPoisha == paidTowardPoisha &&
      other.shortfallPoisha == shortfallPoisha &&
      other.daysLate == daysLate &&
      other.followUpOf == followUpOf &&
      other.followUpId == followUpId &&
      other.chainRootId == chainRootId &&
      other.attempt == attempt &&
      other.note == note &&
      other.createdAt == createdAt &&
      other.closedAt == closedAt &&
      other.cancelReason == cancelReason &&
      other.reasonCode == reasonCode &&
      other.cancelledBy == cancelledBy &&
      other.resolveNote == resolveNote &&
      other.resolvedBy == resolvedBy &&
      other.resolvedAt == resolvedAt &&
      other.resolvedFrom == resolvedFrom &&
      other.chain == chain;

    @override
    int get hashCode =>
        id.hashCode +
        clientId.hashCode +
        customerId.hashCode +
        loanId.hashCode +
        branchId.hashCode +
        createdBy.hashCode +
        customer.hashCode +
        branch.hashCode +
        promisedDate.hashCode +
        promisedAmountPoisha.hashCode +
        status.hashCode +
        paidTowardPoisha.hashCode +
        shortfallPoisha.hashCode +
        daysLate.hashCode +
        followUpOf.hashCode +
        followUpId.hashCode +
        chainRootId.hashCode +
        attempt.hashCode +
        note.hashCode +
        createdAt.hashCode +
        closedAt.hashCode +
        cancelReason.hashCode +
        reasonCode.hashCode +
        cancelledBy.hashCode +
        resolveNote.hashCode +
        resolvedBy.hashCode +
        resolvedAt.hashCode +
        resolvedFrom.hashCode +
        chain.hashCode;

  factory MfPromiseDetail.fromJson(Map<String, dynamic> json) => _$MfPromiseDetailFromJson(json);

  Map<String, dynamic> toJson() => _$MfPromiseDetailToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfPromiseDetailStatusEnum {
@JsonValue(r'open')
open(r'open'),
@JsonValue(r'kept')
kept(r'kept'),
@JsonValue(r'partially_kept')
partiallyKept(r'partially_kept'),
@JsonValue(r'broken')
broken(r'broken'),
@JsonValue(r'resolved')
resolved(r'resolved'),
@JsonValue(r'cancelled')
cancelled(r'cancelled'),
@JsonValue(r'superseded')
superseded(r'superseded');

const MfPromiseDetailStatusEnum(this.value);

final String value;

@override
String toString() => value;
}



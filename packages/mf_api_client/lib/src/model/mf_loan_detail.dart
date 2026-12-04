//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_loan_plan.dart';
import 'package:mf_api_client/src/model/mf_adjustment.dart';
import 'package:mf_api_client/src/model/mf_collection.dart';
import 'package:mf_api_client/src/model/mf_loan_lines_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_loan_detail.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLoanDetail {
  /// Returns a new [MfLoanDetail] instance.
  MfLoanDetail({

    required  this.id,

    required  this.loanNo,

     this.bookLoanNo,

    required  this.customerId,

    required  this.branchId,

    required  this.openingReceivablePoisha,

    required  this.receivableAsOf,

     this.principalPoisha,

    required  this.takenOn,

    required  this.maturityDate,

     this.plan,

     this.lines,

    required  this.adjustmentsPoisha,

    required  this.paidPoisha,

    required  this.outstandingPoisha,

    required  this.arrearsPoisha,

    required  this.missedCount,

    required  this.daysOverdue,

    required  this.dueToday,

    required  this.matured,

    required  this.maturedUnpaid,

    required  this.status,

     this.statusReason,

     this.writtenOffPoisha,

     this.lastCollectionAt,

    required  this.version,

    required  this.adjustments,

    required  this.collections,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'loanNo',
    required: true,
    includeIfNull: false,
  )


  final String loanNo;



  @JsonKey(
    
    name: r'bookLoanNo',
    required: false,
    includeIfNull: false,
  )


  final String? bookLoanNo;



  @JsonKey(
    
    name: r'customerId',
    required: true,
    includeIfNull: false,
  )


  final String customerId;



  @JsonKey(
    
    name: r'branchId',
    required: true,
    includeIfNull: false,
  )


  final String branchId;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'openingReceivablePoisha',
    required: true,
    includeIfNull: false,
  )


  final int openingReceivablePoisha;



  @JsonKey(
    
    name: r'receivableAsOf',
    required: true,
    includeIfNull: false,
  )


  final DateTime receivableAsOf;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'principalPoisha',
    required: false,
    includeIfNull: false,
  )


  final int? principalPoisha;



  @JsonKey(
    
    name: r'takenOn',
    required: true,
    includeIfNull: false,
  )


  final DateTime takenOn;



  @JsonKey(
    
    name: r'maturityDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime maturityDate;



  @JsonKey(
    
    name: r'plan',
    required: false,
    includeIfNull: false,
  )


  final MfLoanPlan? plan;



  @JsonKey(
    
    name: r'lines',
    required: false,
    includeIfNull: false,
  )


  final List<MfLoanLinesInner>? lines;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'adjustmentsPoisha',
    required: true,
    includeIfNull: false,
  )


  final int adjustmentsPoisha;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'paidPoisha',
    required: true,
    includeIfNull: false,
  )


  final int paidPoisha;



      /// Official figure comes from the server; < 0 = advance
  @JsonKey(
    
    name: r'outstandingPoisha',
    required: true,
    includeIfNull: false,
  )


  final int outstandingPoisha;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'arrearsPoisha',
    required: true,
    includeIfNull: false,
  )


  final int arrearsPoisha;



  @JsonKey(
    
    name: r'missedCount',
    required: true,
    includeIfNull: false,
  )


  final int missedCount;



  @JsonKey(
    
    name: r'daysOverdue',
    required: true,
    includeIfNull: false,
  )


  final int daysOverdue;



  @JsonKey(
    
    name: r'dueToday',
    required: true,
    includeIfNull: false,
  )


  final bool dueToday;



  @JsonKey(
    
    name: r'matured',
    required: true,
    includeIfNull: false,
  )


  final bool matured;



  @JsonKey(
    
    name: r'maturedUnpaid',
    required: true,
    includeIfNull: false,
  )


  final bool maturedUnpaid;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final MfLoanDetailStatusEnum status;



  @JsonKey(
    
    name: r'statusReason',
    required: false,
    includeIfNull: false,
  )


  final String? statusReason;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'writtenOffPoisha',
    required: false,
    includeIfNull: false,
  )


  final int? writtenOffPoisha;



  @JsonKey(
    
    name: r'lastCollectionAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? lastCollectionAt;



  @JsonKey(
    
    name: r'version',
    required: true,
    includeIfNull: false,
  )


  final int version;



  @JsonKey(
    
    name: r'adjustments',
    required: true,
    includeIfNull: false,
  )


  final List<MfAdjustment> adjustments;



  @JsonKey(
    
    name: r'collections',
    required: true,
    includeIfNull: false,
  )


  final List<MfCollection> collections;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLoanDetail &&
      other.id == id &&
      other.loanNo == loanNo &&
      other.bookLoanNo == bookLoanNo &&
      other.customerId == customerId &&
      other.branchId == branchId &&
      other.openingReceivablePoisha == openingReceivablePoisha &&
      other.receivableAsOf == receivableAsOf &&
      other.principalPoisha == principalPoisha &&
      other.takenOn == takenOn &&
      other.maturityDate == maturityDate &&
      other.plan == plan &&
      other.lines == lines &&
      other.adjustmentsPoisha == adjustmentsPoisha &&
      other.paidPoisha == paidPoisha &&
      other.outstandingPoisha == outstandingPoisha &&
      other.arrearsPoisha == arrearsPoisha &&
      other.missedCount == missedCount &&
      other.daysOverdue == daysOverdue &&
      other.dueToday == dueToday &&
      other.matured == matured &&
      other.maturedUnpaid == maturedUnpaid &&
      other.status == status &&
      other.statusReason == statusReason &&
      other.writtenOffPoisha == writtenOffPoisha &&
      other.lastCollectionAt == lastCollectionAt &&
      other.version == version &&
      other.adjustments == adjustments &&
      other.collections == collections;

    @override
    int get hashCode =>
        id.hashCode +
        loanNo.hashCode +
        bookLoanNo.hashCode +
        customerId.hashCode +
        branchId.hashCode +
        openingReceivablePoisha.hashCode +
        receivableAsOf.hashCode +
        principalPoisha.hashCode +
        takenOn.hashCode +
        maturityDate.hashCode +
        plan.hashCode +
        lines.hashCode +
        adjustmentsPoisha.hashCode +
        paidPoisha.hashCode +
        outstandingPoisha.hashCode +
        arrearsPoisha.hashCode +
        missedCount.hashCode +
        daysOverdue.hashCode +
        dueToday.hashCode +
        matured.hashCode +
        maturedUnpaid.hashCode +
        status.hashCode +
        statusReason.hashCode +
        writtenOffPoisha.hashCode +
        lastCollectionAt.hashCode +
        version.hashCode +
        adjustments.hashCode +
        collections.hashCode;

  factory MfLoanDetail.fromJson(Map<String, dynamic> json) => _$MfLoanDetailFromJson(json);

  Map<String, dynamic> toJson() => _$MfLoanDetailToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfLoanDetailStatusEnum {
@JsonValue(r'active')
active(r'active'),
@JsonValue(r'paid_off')
paidOff(r'paid_off'),
@JsonValue(r'closed')
closed(r'closed'),
@JsonValue(r'written_off')
writtenOff(r'written_off'),
@JsonValue(r'cancelled')
cancelled(r'cancelled');

const MfLoanDetailStatusEnum(this.value);

final String value;

@override
String toString() => value;
}



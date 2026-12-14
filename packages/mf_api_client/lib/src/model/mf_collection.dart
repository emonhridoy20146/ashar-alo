//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_user_ref.dart';
import 'package:mf_api_client/src/model/mf_geo_fix.dart';
import 'package:mf_api_client/src/model/mf_collection_flag.dart';
import 'package:mf_api_client/src/model/mf_collection_status.dart';
import 'package:mf_api_client/src/model/mf_collection_customer.dart';
import 'package:mf_api_client/src/model/mf_collection_void.dart';
import 'package:mf_api_client/src/model/mf_collection_resolution.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_collection.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCollection {
  /// Returns a new [MfCollection] instance.
  MfCollection({

    required  this.id,

    required  this.clientId,

    required  this.customerId,

    required  this.loanId,

    required  this.branchId,

    required  this.collector,

     this.customer,

    required  this.amountPoisha,

    required  this.method,

     this.transactionRef,

     this.payerName,

     this.note,

    required  this.receiptNo,

     this.physicalReceiptNo,

    required  this.recordedAt,

    required  this.deviceTime,

    required  this.receivedAt,

    required  this.businessDate,

     this.geo,

     this.geoUnavailableReason,

     this.visitId,

     this.photoMediaId,

    required  this.status,

    required  this.counted,

     this.conflictCode,

     this.resolution,

    required  this.flags,

    required  this.outstandingAfterPoisha,

     this.void_,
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
    required: true,
    includeIfNull: false,
  )


  final String customerId;



  @JsonKey(
    
    name: r'loanId',
    required: true,
    includeIfNull: false,
  )


  final String loanId;



  @JsonKey(
    
    name: r'branchId',
    required: true,
    includeIfNull: false,
  )


  final String branchId;



  @JsonKey(
    
    name: r'collector',
    required: true,
    includeIfNull: false,
  )


  final MfUserRef collector;



  @JsonKey(
    
    name: r'customer',
    required: false,
    includeIfNull: false,
  )


  final MfCollectionCustomer? customer;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'amountPoisha',
    required: true,
    includeIfNull: false,
  )


  final int amountPoisha;



  @JsonKey(
    
    name: r'method',
    required: true,
    includeIfNull: false,
  )


  final String method;



  @JsonKey(
    
    name: r'transactionRef',
    required: false,
    includeIfNull: false,
  )


  final String? transactionRef;



  @JsonKey(
    
    name: r'payerName',
    required: false,
    includeIfNull: false,
  )


  final String? payerName;



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;



  @JsonKey(
    
    name: r'receiptNo',
    required: true,
    includeIfNull: false,
  )


  final String receiptNo;



  @JsonKey(
    
    name: r'physicalReceiptNo',
    required: false,
    includeIfNull: false,
  )


  final String? physicalReceiptNo;



  @JsonKey(
    
    name: r'recordedAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime recordedAt;



  @JsonKey(
    
    name: r'deviceTime',
    required: true,
    includeIfNull: false,
  )


  final DateTime deviceTime;



  @JsonKey(
    
    name: r'receivedAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime receivedAt;



  @JsonKey(
    
    name: r'businessDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime businessDate;



  @JsonKey(
    
    name: r'geo',
    required: false,
    includeIfNull: false,
  )


  final MfGeoFix? geo;



  @JsonKey(
    
    name: r'geoUnavailableReason',
    required: false,
    includeIfNull: false,
  )


  final String? geoUnavailableReason;



  @JsonKey(
    
    name: r'visitId',
    required: false,
    includeIfNull: false,
  )


  final String? visitId;



  @JsonKey(
    
    name: r'photoMediaId',
    required: false,
    includeIfNull: false,
  )


  final String? photoMediaId;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final MfCollectionStatus status;



  @JsonKey(
    
    name: r'counted',
    required: true,
    includeIfNull: false,
  )


  final bool counted;



  @JsonKey(
    
    name: r'conflictCode',
    required: false,
    includeIfNull: false,
  )


  final MfCollectionConflictCodeEnum? conflictCode;



  @JsonKey(
    
    name: r'resolution',
    required: false,
    includeIfNull: false,
  )


  final MfCollectionResolution? resolution;



  @JsonKey(
    
    name: r'flags',
    required: true,
    includeIfNull: false,
  )


  final List<MfCollectionFlag> flags;



      /// Estimate at record time; the official outstanding comes from the loan
  @JsonKey(
    
    name: r'outstandingAfterPoisha',
    required: true,
    includeIfNull: false,
  )


  final int outstandingAfterPoisha;



  @JsonKey(
    
    name: r'void',
    required: false,
    includeIfNull: false,
  )


  final MfCollectionVoid? void_;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCollection &&
      other.id == id &&
      other.clientId == clientId &&
      other.customerId == customerId &&
      other.loanId == loanId &&
      other.branchId == branchId &&
      other.collector == collector &&
      other.customer == customer &&
      other.amountPoisha == amountPoisha &&
      other.method == method &&
      other.transactionRef == transactionRef &&
      other.payerName == payerName &&
      other.note == note &&
      other.receiptNo == receiptNo &&
      other.physicalReceiptNo == physicalReceiptNo &&
      other.recordedAt == recordedAt &&
      other.deviceTime == deviceTime &&
      other.receivedAt == receivedAt &&
      other.businessDate == businessDate &&
      other.geo == geo &&
      other.geoUnavailableReason == geoUnavailableReason &&
      other.visitId == visitId &&
      other.photoMediaId == photoMediaId &&
      other.status == status &&
      other.counted == counted &&
      other.conflictCode == conflictCode &&
      other.resolution == resolution &&
      other.flags == flags &&
      other.outstandingAfterPoisha == outstandingAfterPoisha &&
      other.void_ == void_;

    @override
    int get hashCode =>
        id.hashCode +
        clientId.hashCode +
        customerId.hashCode +
        loanId.hashCode +
        branchId.hashCode +
        collector.hashCode +
        customer.hashCode +
        amountPoisha.hashCode +
        method.hashCode +
        transactionRef.hashCode +
        payerName.hashCode +
        note.hashCode +
        receiptNo.hashCode +
        physicalReceiptNo.hashCode +
        recordedAt.hashCode +
        deviceTime.hashCode +
        receivedAt.hashCode +
        businessDate.hashCode +
        geo.hashCode +
        geoUnavailableReason.hashCode +
        visitId.hashCode +
        photoMediaId.hashCode +
        status.hashCode +
        counted.hashCode +
        conflictCode.hashCode +
        resolution.hashCode +
        flags.hashCode +
        outstandingAfterPoisha.hashCode +
        void_.hashCode;

  factory MfCollection.fromJson(Map<String, dynamic> json) => _$MfCollectionFromJson(json);

  Map<String, dynamic> toJson() => _$MfCollectionToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfCollectionConflictCodeEnum {
@JsonValue(r'LOAN_CLOSED')
LOAN_CLOSED(r'LOAN_CLOSED'),
@JsonValue(r'LOAN_NOT_FOUND')
LOAN_NOT_FOUND(r'LOAN_NOT_FOUND'),
@JsonValue(r'CUSTOMER_CLOSED')
CUSTOMER_CLOSED(r'CUSTOMER_CLOSED'),
@JsonValue(r'NOT_IN_SCOPE_AT_RECORD_TIME')
NOT_IN_SCOPE_AT_RECORD_TIME(r'NOT_IN_SCOPE_AT_RECORD_TIME');

const MfCollectionConflictCodeEnum(this.value);

final String value;

@override
String toString() => value;
}



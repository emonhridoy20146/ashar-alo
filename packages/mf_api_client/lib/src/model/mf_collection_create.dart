//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_geo_fix.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_collection_create.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCollectionCreate {
  /// Returns a new [MfCollectionCreate] instance.
  MfCollectionCreate({

    required  this.clientId,

    required  this.customerId,

     this.loanId,

    required  this.amountPoisha,

    required  this.method,

     this.transactionRef,

     this.payerName,

     this.note,

    required  this.receiptNo,

     this.physicalReceiptNo,

    required  this.recordedAt,

    required  this.deviceTime,

     this.geo,

     this.geoUnavailableReason,

     this.visitClientId,

     this.photoMediaId,
  });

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
    required: false,
    includeIfNull: false,
  )


  final String? loanId;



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


  final MfCollectionCreateGeoUnavailableReasonEnum? geoUnavailableReason;



  @JsonKey(
    
    name: r'visitClientId',
    required: false,
    includeIfNull: false,
  )


  final String? visitClientId;



  @JsonKey(
    
    name: r'photoMediaId',
    required: false,
    includeIfNull: false,
  )


  final String? photoMediaId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCollectionCreate &&
      other.clientId == clientId &&
      other.customerId == customerId &&
      other.loanId == loanId &&
      other.amountPoisha == amountPoisha &&
      other.method == method &&
      other.transactionRef == transactionRef &&
      other.payerName == payerName &&
      other.note == note &&
      other.receiptNo == receiptNo &&
      other.physicalReceiptNo == physicalReceiptNo &&
      other.recordedAt == recordedAt &&
      other.deviceTime == deviceTime &&
      other.geo == geo &&
      other.geoUnavailableReason == geoUnavailableReason &&
      other.visitClientId == visitClientId &&
      other.photoMediaId == photoMediaId;

    @override
    int get hashCode =>
        clientId.hashCode +
        customerId.hashCode +
        loanId.hashCode +
        amountPoisha.hashCode +
        method.hashCode +
        transactionRef.hashCode +
        payerName.hashCode +
        note.hashCode +
        receiptNo.hashCode +
        physicalReceiptNo.hashCode +
        recordedAt.hashCode +
        deviceTime.hashCode +
        geo.hashCode +
        geoUnavailableReason.hashCode +
        visitClientId.hashCode +
        photoMediaId.hashCode;

  factory MfCollectionCreate.fromJson(Map<String, dynamic> json) => _$MfCollectionCreateFromJson(json);

  Map<String, dynamic> toJson() => _$MfCollectionCreateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfCollectionCreateGeoUnavailableReasonEnum {
@JsonValue(r'permission_denied')
permissionDenied(r'permission_denied'),
@JsonValue(r'location_off')
locationOff(r'location_off'),
@JsonValue(r'timeout')
timeout(r'timeout'),
@JsonValue(r'no_fix')
noFix(r'no_fix');

const MfCollectionCreateGeoUnavailableReasonEnum(this.value);

final String value;

@override
String toString() => value;
}



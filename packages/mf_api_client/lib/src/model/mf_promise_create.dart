//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_geo_fix.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_promise_create.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPromiseCreate {
  /// Returns a new [MfPromiseCreate] instance.
  MfPromiseCreate({

    required  this.clientId,

    required  this.customerId,

    required  this.loanId,

    required  this.promisedDate,

    required  this.promisedAmountPoisha,

     this.note,

     this.followUpOf,

     this.geo,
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
    required: true,
    includeIfNull: false,
  )


  final String loanId;



  @JsonKey(
    
    name: r'promisedDate',
    required: true,
    includeIfNull: false,
  )


  final DateTime promisedDate;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'promisedAmountPoisha',
    required: true,
    includeIfNull: false,
  )


  final int promisedAmountPoisha;



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;



  @JsonKey(
    
    name: r'followUpOf',
    required: false,
    includeIfNull: false,
  )


  final String? followUpOf;



  @JsonKey(
    
    name: r'geo',
    required: false,
    includeIfNull: false,
  )


  final MfGeoFix? geo;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPromiseCreate &&
      other.clientId == clientId &&
      other.customerId == customerId &&
      other.loanId == loanId &&
      other.promisedDate == promisedDate &&
      other.promisedAmountPoisha == promisedAmountPoisha &&
      other.note == note &&
      other.followUpOf == followUpOf &&
      other.geo == geo;

    @override
    int get hashCode =>
        clientId.hashCode +
        customerId.hashCode +
        loanId.hashCode +
        promisedDate.hashCode +
        promisedAmountPoisha.hashCode +
        note.hashCode +
        followUpOf.hashCode +
        geo.hashCode;

  factory MfPromiseCreate.fromJson(Map<String, dynamic> json) => _$MfPromiseCreateFromJson(json);

  Map<String, dynamic> toJson() => _$MfPromiseCreateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_user_ref.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_promise.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPromise {
  /// Returns a new [MfPromise] instance.
  MfPromise({

    required  this.id,

    required  this.clientId,

    required  this.customerId,

    required  this.loanId,

     this.createdBy,

    required  this.promisedDate,

    required  this.promisedAmountPoisha,

    required  this.status,

    required  this.paidTowardPoisha,

     this.followUpOf,

    required  this.attempt,

     this.note,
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
    
    name: r'createdBy',
    required: false,
    includeIfNull: false,
  )


  final MfUserRef? createdBy;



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
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final String status;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'paidTowardPoisha',
    required: true,
    includeIfNull: false,
  )


  final int paidTowardPoisha;



  @JsonKey(
    
    name: r'followUpOf',
    required: false,
    includeIfNull: false,
  )


  final String? followUpOf;



  @JsonKey(
    
    name: r'attempt',
    required: true,
    includeIfNull: false,
  )


  final int attempt;



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPromise &&
      other.id == id &&
      other.clientId == clientId &&
      other.customerId == customerId &&
      other.loanId == loanId &&
      other.createdBy == createdBy &&
      other.promisedDate == promisedDate &&
      other.promisedAmountPoisha == promisedAmountPoisha &&
      other.status == status &&
      other.paidTowardPoisha == paidTowardPoisha &&
      other.followUpOf == followUpOf &&
      other.attempt == attempt &&
      other.note == note;

    @override
    int get hashCode =>
        id.hashCode +
        clientId.hashCode +
        customerId.hashCode +
        loanId.hashCode +
        createdBy.hashCode +
        promisedDate.hashCode +
        promisedAmountPoisha.hashCode +
        status.hashCode +
        paidTowardPoisha.hashCode +
        followUpOf.hashCode +
        attempt.hashCode +
        note.hashCode;

  factory MfPromise.fromJson(Map<String, dynamic> json) => _$MfPromiseFromJson(json);

  Map<String, dynamic> toJson() => _$MfPromiseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


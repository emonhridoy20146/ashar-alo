//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_user_ref.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_adjustment.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfAdjustment {
  /// Returns a new [MfAdjustment] instance.
  MfAdjustment({

    required  this.id,

    required  this.amountPoisha,

    required  this.kind,

    required  this.reason,

    required  this.by,

    required  this.at,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



      /// Signed poisha
  @JsonKey(
    
    name: r'amountPoisha',
    required: true,
    includeIfNull: false,
  )


  final int amountPoisha;



  @JsonKey(
    
    name: r'kind',
    required: true,
    includeIfNull: false,
  )


  final String kind;



  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final String reason;



  @JsonKey(
    
    name: r'by',
    required: true,
    includeIfNull: false,
  )


  final MfUserRef by;



  @JsonKey(
    
    name: r'at',
    required: true,
    includeIfNull: false,
  )


  final DateTime at;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfAdjustment &&
      other.id == id &&
      other.amountPoisha == amountPoisha &&
      other.kind == kind &&
      other.reason == reason &&
      other.by == by &&
      other.at == at;

    @override
    int get hashCode =>
        id.hashCode +
        amountPoisha.hashCode +
        kind.hashCode +
        reason.hashCode +
        by.hashCode +
        at.hashCode;

  factory MfAdjustment.fromJson(Map<String, dynamic> json) => _$MfAdjustmentFromJson(json);

  Map<String, dynamic> toJson() => _$MfAdjustmentToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_adjustment_create.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfAdjustmentCreate {
  /// Returns a new [MfAdjustmentCreate] instance.
  MfAdjustmentCreate({

    required  this.amountPoisha,

    required  this.kind,

    required  this.reason,
  });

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





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfAdjustmentCreate &&
      other.amountPoisha == amountPoisha &&
      other.kind == kind &&
      other.reason == reason;

    @override
    int get hashCode =>
        amountPoisha.hashCode +
        kind.hashCode +
        reason.hashCode;

  factory MfAdjustmentCreate.fromJson(Map<String, dynamic> json) => _$MfAdjustmentCreateFromJson(json);

  Map<String, dynamic> toJson() => _$MfAdjustmentCreateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


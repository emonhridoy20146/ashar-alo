//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_flag_set.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfFlagSet {
  /// Returns a new [MfFlagSet] instance.
  MfFlagSet({

    required  this.enabled,

     this.branchId,

    required  this.reason,
  });

  @JsonKey(
    
    name: r'enabled',
    required: true,
    includeIfNull: false,
  )


  final bool enabled;



  @JsonKey(
    
    name: r'branchId',
    required: false,
    includeIfNull: false,
  )


  final String? branchId;



  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final String reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfFlagSet &&
      other.enabled == enabled &&
      other.branchId == branchId &&
      other.reason == reason;

    @override
    int get hashCode =>
        enabled.hashCode +
        branchId.hashCode +
        reason.hashCode;

  factory MfFlagSet.fromJson(Map<String, dynamic> json) => _$MfFlagSetFromJson(json);

  Map<String, dynamic> toJson() => _$MfFlagSetToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


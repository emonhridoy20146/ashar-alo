//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_flag.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfFlag {
  /// Returns a new [MfFlag] instance.
  MfFlag({

    required  this.key,

    required  this.enabled,

     this.branchId,

     this.updatedAt,
  });

  @JsonKey(
    
    name: r'key',
    required: true,
    includeIfNull: false,
  )


  final String key;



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
    
    name: r'updatedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? updatedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfFlag &&
      other.key == key &&
      other.enabled == enabled &&
      other.branchId == branchId &&
      other.updatedAt == updatedAt;

    @override
    int get hashCode =>
        key.hashCode +
        enabled.hashCode +
        (branchId == null ? 0 : branchId.hashCode) +
        updatedAt.hashCode;

  factory MfFlag.fromJson(Map<String, dynamic> json) => _$MfFlagFromJson(json);

  Map<String, dynamic> toJson() => _$MfFlagToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


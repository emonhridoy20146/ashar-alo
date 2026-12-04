//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_settings_branch_overrides_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSettingsBranchOverridesInner {
  /// Returns a new [MfSettingsBranchOverridesInner] instance.
  MfSettingsBranchOverridesInner({

    required  this.branchId,

    required  this.key,

    required  this.value,
  });

  @JsonKey(
    
    name: r'branchId',
    required: true,
    includeIfNull: false,
  )


  final String branchId;



  @JsonKey(
    
    name: r'key',
    required: true,
    includeIfNull: false,
  )


  final String key;



  @JsonKey(
    
    name: r'value',
    required: true,
    includeIfNull: true,
  )


  final Object? value;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSettingsBranchOverridesInner &&
      other.branchId == branchId &&
      other.key == key &&
      other.value == value;

    @override
    int get hashCode =>
        branchId.hashCode +
        key.hashCode +
        (value == null ? 0 : value.hashCode);

  factory MfSettingsBranchOverridesInner.fromJson(Map<String, dynamic> json) => _$MfSettingsBranchOverridesInnerFromJson(json);

  Map<String, dynamic> toJson() => _$MfSettingsBranchOverridesInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


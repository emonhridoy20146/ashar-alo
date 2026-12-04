//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_settings_branch_overrides_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_settings_patch.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSettingsPatch {
  /// Returns a new [MfSettingsPatch] instance.
  MfSettingsPatch({

     this.values,

     this.branchOverrides,

     this.reason,
  });

  @JsonKey(
    
    name: r'values',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? values;



  @JsonKey(
    
    name: r'branchOverrides',
    required: false,
    includeIfNull: false,
  )


  final List<MfSettingsBranchOverridesInner>? branchOverrides;



  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSettingsPatch &&
      other.values == values &&
      other.branchOverrides == branchOverrides &&
      other.reason == reason;

    @override
    int get hashCode =>
        values.hashCode +
        branchOverrides.hashCode +
        reason.hashCode;

  factory MfSettingsPatch.fromJson(Map<String, dynamic> json) => _$MfSettingsPatchFromJson(json);

  Map<String, dynamic> toJson() => _$MfSettingsPatchToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


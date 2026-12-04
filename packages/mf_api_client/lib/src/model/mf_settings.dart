//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_settings_branch_overrides_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_settings.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSettings {
  /// Returns a new [MfSettings] instance.
  MfSettings({

    required  this.values,

     this.branchOverrides,

    required  this.version,
  });

  @JsonKey(
    
    name: r'values',
    required: true,
    includeIfNull: false,
  )


  final Map<String, Object> values;



  @JsonKey(
    
    name: r'branchOverrides',
    required: false,
    includeIfNull: false,
  )


  final List<MfSettingsBranchOverridesInner>? branchOverrides;



  @JsonKey(
    
    name: r'version',
    required: true,
    includeIfNull: false,
  )


  final int version;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSettings &&
      other.values == values &&
      other.branchOverrides == branchOverrides &&
      other.version == version;

    @override
    int get hashCode =>
        values.hashCode +
        branchOverrides.hashCode +
        version.hashCode;

  factory MfSettings.fromJson(Map<String, dynamic> json) => _$MfSettingsFromJson(json);

  Map<String, dynamic> toJson() => _$MfSettingsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


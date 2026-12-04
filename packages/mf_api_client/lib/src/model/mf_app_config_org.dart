//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_app_config_org.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfAppConfigOrg {
  /// Returns a new [MfAppConfigOrg] instance.
  MfAppConfigOrg({

     this.nameBn,

     this.nameEn,
  });

  @JsonKey(
    
    name: r'nameBn',
    required: false,
    includeIfNull: false,
  )


  final String? nameBn;



  @JsonKey(
    
    name: r'nameEn',
    required: false,
    includeIfNull: false,
  )


  final String? nameEn;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfAppConfigOrg &&
      other.nameBn == nameBn &&
      other.nameEn == nameEn;

    @override
    int get hashCode =>
        nameBn.hashCode +
        nameEn.hashCode;

  factory MfAppConfigOrg.fromJson(Map<String, dynamic> json) => _$MfAppConfigOrgFromJson(json);

  Map<String, dynamic> toJson() => _$MfAppConfigOrgToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_permission_def.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPermissionDef {
  /// Returns a new [MfPermissionDef] instance.
  MfPermissionDef({

    required  this.key,

     this.description,

     this.defaults,

     this.neverFor,
  });

  @JsonKey(
    
    name: r'key',
    required: true,
    includeIfNull: false,
  )


  final String key;



  @JsonKey(
    
    name: r'description',
    required: false,
    includeIfNull: false,
  )


  final MfName? description;



  @JsonKey(
    
    name: r'defaults',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? defaults;



  @JsonKey(
    
    name: r'neverFor',
    required: false,
    includeIfNull: false,
  )


  final List<String>? neverFor;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPermissionDef &&
      other.key == key &&
      other.description == description &&
      other.defaults == defaults &&
      other.neverFor == neverFor;

    @override
    int get hashCode =>
        key.hashCode +
        description.hashCode +
        defaults.hashCode +
        neverFor.hashCode;

  factory MfPermissionDef.fromJson(Map<String, dynamic> json) => _$MfPermissionDefFromJson(json);

  Map<String, dynamic> toJson() => _$MfPermissionDefToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


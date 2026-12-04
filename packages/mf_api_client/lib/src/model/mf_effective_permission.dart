//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_effective_permission.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfEffectivePermission {
  /// Returns a new [MfEffectivePermission] instance.
  MfEffectivePermission({

    required  this.key,

    required  this.allowed,

    required  this.source_,
  });

  @JsonKey(
    
    name: r'key',
    required: true,
    includeIfNull: false,
  )


  final String key;



  @JsonKey(
    
    name: r'allowed',
    required: true,
    includeIfNull: false,
  )


  final bool allowed;



  @JsonKey(
    
    name: r'source',
    required: true,
    includeIfNull: false,
  )


  final MfEffectivePermissionSource_Enum source_;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfEffectivePermission &&
      other.key == key &&
      other.allowed == allowed &&
      other.source_ == source_;

    @override
    int get hashCode =>
        key.hashCode +
        allowed.hashCode +
        source_.hashCode;

  factory MfEffectivePermission.fromJson(Map<String, dynamic> json) => _$MfEffectivePermissionFromJson(json);

  Map<String, dynamic> toJson() => _$MfEffectivePermissionToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfEffectivePermissionSource_Enum {
@JsonValue(r'role')
role(r'role'),
@JsonValue(r'branch')
branch(r'branch'),
@JsonValue(r'user')
user(r'user'),
@JsonValue(r'neverFor')
neverFor(r'neverFor');

const MfEffectivePermissionSource_Enum(this.value);

final String value;

@override
String toString() => value;
}



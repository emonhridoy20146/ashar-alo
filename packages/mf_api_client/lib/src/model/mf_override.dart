//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_override.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfOverride {
  /// Returns a new [MfOverride] instance.
  MfOverride({

     this.role,

    required  this.key,

    required  this.effect,

    required  this.reason,
  });

  @JsonKey(
    
    name: r'role',
    required: false,
    includeIfNull: false,
  )


  final String? role;



  @JsonKey(
    
    name: r'key',
    required: true,
    includeIfNull: false,
  )


  final String key;



  @JsonKey(
    
    name: r'effect',
    required: true,
    includeIfNull: false,
  )


  final MfOverrideEffectEnum effect;



  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final String reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfOverride &&
      other.role == role &&
      other.key == key &&
      other.effect == effect &&
      other.reason == reason;

    @override
    int get hashCode =>
        role.hashCode +
        key.hashCode +
        effect.hashCode +
        reason.hashCode;

  factory MfOverride.fromJson(Map<String, dynamic> json) => _$MfOverrideFromJson(json);

  Map<String, dynamic> toJson() => _$MfOverrideToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfOverrideEffectEnum {
@JsonValue(r'allow')
allow(r'allow'),
@JsonValue(r'deny')
deny(r'deny'),
@JsonValue(r'inherit')
inherit(r'inherit');

const MfOverrideEffectEnum(this.value);

final String value;

@override
String toString() => value;
}



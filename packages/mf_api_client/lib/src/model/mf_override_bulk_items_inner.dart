//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_override_bulk_items_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfOverrideBulkItemsInner {
  /// Returns a new [MfOverrideBulkItemsInner] instance.
  MfOverrideBulkItemsInner({

     this.role,

    required  this.key,

    required  this.effect,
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


  final MfOverrideBulkItemsInnerEffectEnum effect;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfOverrideBulkItemsInner &&
      other.role == role &&
      other.key == key &&
      other.effect == effect;

    @override
    int get hashCode =>
        role.hashCode +
        key.hashCode +
        effect.hashCode;

  factory MfOverrideBulkItemsInner.fromJson(Map<String, dynamic> json) => _$MfOverrideBulkItemsInnerFromJson(json);

  Map<String, dynamic> toJson() => _$MfOverrideBulkItemsInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfOverrideBulkItemsInnerEffectEnum {
@JsonValue(r'allow')
allow(r'allow'),
@JsonValue(r'deny')
deny(r'deny'),
@JsonValue(r'inherit')
inherit(r'inherit');

const MfOverrideBulkItemsInnerEffectEnum(this.value);

final String value;

@override
String toString() => value;
}



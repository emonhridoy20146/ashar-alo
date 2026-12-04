//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_name.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfName {
  /// Returns a new [MfName] instance.
  MfName({

    required  this.bn,

     this.en,
  });

  @JsonKey(
    
    name: r'bn',
    required: true,
    includeIfNull: false,
  )


  final String bn;



  @JsonKey(
    
    name: r'en',
    required: false,
    includeIfNull: false,
  )


  final String? en;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfName &&
      other.bn == bn &&
      other.en == en;

    @override
    int get hashCode =>
        bn.hashCode +
        en.hashCode;

  factory MfName.fromJson(Map<String, dynamic> json) => _$MfNameFromJson(json);

  Map<String, dynamic> toJson() => _$MfNameToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


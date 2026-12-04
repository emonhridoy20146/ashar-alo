//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_temporary_password.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfTemporaryPassword {
  /// Returns a new [MfTemporaryPassword] instance.
  MfTemporaryPassword({

    required  this.temporaryPassword,
  });

  @JsonKey(
    
    name: r'temporaryPassword',
    required: true,
    includeIfNull: false,
  )


  final String temporaryPassword;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfTemporaryPassword &&
      other.temporaryPassword == temporaryPassword;

    @override
    int get hashCode =>
        temporaryPassword.hashCode;

  factory MfTemporaryPassword.fromJson(Map<String, dynamic> json) => _$MfTemporaryPasswordFromJson(json);

  Map<String, dynamic> toJson() => _$MfTemporaryPasswordToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


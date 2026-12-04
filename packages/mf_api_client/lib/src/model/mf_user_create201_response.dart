//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_user.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_user_create201_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfUserCreate201Response {
  /// Returns a new [MfUserCreate201Response] instance.
  MfUserCreate201Response({

    required  this.user,

    required  this.temporaryPassword,
  });

  @JsonKey(
    
    name: r'user',
    required: true,
    includeIfNull: false,
  )


  final MfUser user;



  @JsonKey(
    
    name: r'temporaryPassword',
    required: true,
    includeIfNull: false,
  )


  final String temporaryPassword;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfUserCreate201Response &&
      other.user == user &&
      other.temporaryPassword == temporaryPassword;

    @override
    int get hashCode =>
        user.hashCode +
        temporaryPassword.hashCode;

  factory MfUserCreate201Response.fromJson(Map<String, dynamic> json) => _$MfUserCreate201ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfUserCreate201ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


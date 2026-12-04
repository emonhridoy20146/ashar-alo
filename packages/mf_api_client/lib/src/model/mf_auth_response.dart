//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_me.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_auth_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfAuthResponse {
  /// Returns a new [MfAuthResponse] instance.
  MfAuthResponse({

    required  this.accessToken,

     this.refreshToken,

    required  this.expiresIn,

    required  this.user,
  });

  @JsonKey(
    
    name: r'accessToken',
    required: true,
    includeIfNull: false,
  )


  final String accessToken;



      /// App clients only; web uses the mf_rt cookie
  @JsonKey(
    
    name: r'refreshToken',
    required: false,
    includeIfNull: false,
  )


  final String? refreshToken;



  @JsonKey(
    
    name: r'expiresIn',
    required: true,
    includeIfNull: false,
  )


  final int expiresIn;



  @JsonKey(
    
    name: r'user',
    required: true,
    includeIfNull: false,
  )


  final MfMe user;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfAuthResponse &&
      other.accessToken == accessToken &&
      other.refreshToken == refreshToken &&
      other.expiresIn == expiresIn &&
      other.user == user;

    @override
    int get hashCode =>
        accessToken.hashCode +
        refreshToken.hashCode +
        expiresIn.hashCode +
        user.hashCode;

  factory MfAuthResponse.fromJson(Map<String, dynamic> json) => _$MfAuthResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfAuthResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_login_request_device.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_login_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLoginRequest {
  /// Returns a new [MfLoginRequest] instance.
  MfLoginRequest({

    required  this.login,

    required  this.password,

     this.deviceId,

     this.device,
  });

      /// Phone or username
  @JsonKey(
    
    name: r'login',
    required: true,
    includeIfNull: false,
  )


  final String login;



  @JsonKey(
    
    name: r'password',
    required: true,
    includeIfNull: false,
  )


  final String password;



  @JsonKey(
    
    name: r'deviceId',
    required: false,
    includeIfNull: false,
  )


  final String? deviceId;



  @JsonKey(
    
    name: r'device',
    required: false,
    includeIfNull: false,
  )


  final MfLoginRequestDevice? device;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLoginRequest &&
      other.login == login &&
      other.password == password &&
      other.deviceId == deviceId &&
      other.device == device;

    @override
    int get hashCode =>
        login.hashCode +
        password.hashCode +
        deviceId.hashCode +
        device.hashCode;

  factory MfLoginRequest.fromJson(Map<String, dynamic> json) => _$MfLoginRequestFromJson(json);

  Map<String, dynamic> toJson() => _$MfLoginRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


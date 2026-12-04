//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_push_token.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPushToken {
  /// Returns a new [MfPushToken] instance.
  MfPushToken({

    required  this.deviceId,

    required  this.fcmToken,
  });

  @JsonKey(
    
    name: r'deviceId',
    required: true,
    includeIfNull: false,
  )


  final String deviceId;



  @JsonKey(
    
    name: r'fcmToken',
    required: true,
    includeIfNull: false,
  )


  final String fcmToken;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPushToken &&
      other.deviceId == deviceId &&
      other.fcmToken == fcmToken;

    @override
    int get hashCode =>
        deviceId.hashCode +
        fcmToken.hashCode;

  factory MfPushToken.fromJson(Map<String, dynamic> json) => _$MfPushTokenFromJson(json);

  Map<String, dynamic> toJson() => _$MfPushTokenToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


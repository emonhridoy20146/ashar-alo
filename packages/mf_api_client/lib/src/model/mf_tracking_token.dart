//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_tracking_token.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfTrackingToken {
  /// Returns a new [MfTrackingToken] instance.
  MfTrackingToken({

    required  this.token,

    required  this.expiresAt,
  });

  @JsonKey(
    
    name: r'token',
    required: true,
    includeIfNull: false,
  )


  final String token;



  @JsonKey(
    
    name: r'expiresAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime expiresAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfTrackingToken &&
      other.token == token &&
      other.expiresAt == expiresAt;

    @override
    int get hashCode =>
        token.hashCode +
        expiresAt.hashCode;

  factory MfTrackingToken.fromJson(Map<String, dynamic> json) => _$MfTrackingTokenFromJson(json);

  Map<String, dynamic> toJson() => _$MfTrackingTokenToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_refresh_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfRefreshRequest {
  /// Returns a new [MfRefreshRequest] instance.
  MfRefreshRequest({

     this.refreshToken,
  });

  @JsonKey(
    
    name: r'refreshToken',
    required: false,
    includeIfNull: false,
  )


  final String? refreshToken;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfRefreshRequest &&
      other.refreshToken == refreshToken;

    @override
    int get hashCode =>
        refreshToken.hashCode;

  factory MfRefreshRequest.fromJson(Map<String, dynamic> json) => _$MfRefreshRequestFromJson(json);

  Map<String, dynamic> toJson() => _$MfRefreshRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


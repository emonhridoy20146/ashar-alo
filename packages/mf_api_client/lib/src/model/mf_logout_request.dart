//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_logout_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLogoutRequest {
  /// Returns a new [MfLogoutRequest] instance.
  MfLogoutRequest({

     this.revokeTracking,
  });

  @JsonKey(
    
    name: r'revokeTracking',
    required: false,
    includeIfNull: false,
  )


  final bool? revokeTracking;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLogoutRequest &&
      other.revokeTracking == revokeTracking;

    @override
    int get hashCode =>
        revokeTracking.hashCode;

  factory MfLogoutRequest.fromJson(Map<String, dynamic> json) => _$MfLogoutRequestFromJson(json);

  Map<String, dynamic> toJson() => _$MfLogoutRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


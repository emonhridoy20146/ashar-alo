//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_media_confirm200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfMediaConfirm200Response {
  /// Returns a new [MfMediaConfirm200Response] instance.
  MfMediaConfirm200Response({

    required  this.ok,
  });

  @JsonKey(
    
    name: r'ok',
    required: true,
    includeIfNull: false,
  )


  final bool ok;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfMediaConfirm200Response &&
      other.ok == ok;

    @override
    int get hashCode =>
        ok.hashCode;

  factory MfMediaConfirm200Response.fromJson(Map<String, dynamic> json) => _$MfMediaConfirm200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfMediaConfirm200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_session.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_sessions200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSessions200Response {
  /// Returns a new [MfSessions200Response] instance.
  MfSessions200Response({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfSession> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSessions200Response &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory MfSessions200Response.fromJson(Map<String, dynamic> json) => _$MfSessions200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfSessions200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


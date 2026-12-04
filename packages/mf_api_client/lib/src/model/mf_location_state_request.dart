//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_location_state_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLocationStateRequest {
  /// Returns a new [MfLocationStateRequest] instance.
  MfLocationStateRequest({

    required  this.states,
  });

  @JsonKey(
    
    name: r'states',
    required: true,
    includeIfNull: false,
  )


  final List<Map<String, Object>> states;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLocationStateRequest &&
      other.states == states;

    @override
    int get hashCode =>
        states.hashCode;

  factory MfLocationStateRequest.fromJson(Map<String, dynamic> json) => _$MfLocationStateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$MfLocationStateRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


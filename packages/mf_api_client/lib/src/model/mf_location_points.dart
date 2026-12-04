//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_location_points_points_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_location_points.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLocationPoints {
  /// Returns a new [MfLocationPoints] instance.
  MfLocationPoints({

    required  this.deviceId,

    required  this.points,

     this.states,
  });

  @JsonKey(
    
    name: r'deviceId',
    required: true,
    includeIfNull: false,
  )


  final String deviceId;



  @JsonKey(
    
    name: r'points',
    required: true,
    includeIfNull: false,
  )


  final List<MfLocationPointsPointsInner> points;



  @JsonKey(
    
    name: r'states',
    required: false,
    includeIfNull: false,
  )


  final List<Map<String, Object>>? states;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLocationPoints &&
      other.deviceId == deviceId &&
      other.points == points &&
      other.states == states;

    @override
    int get hashCode =>
        deviceId.hashCode +
        points.hashCode +
        states.hashCode;

  factory MfLocationPoints.fromJson(Map<String, dynamic> json) => _$MfLocationPointsFromJson(json);

  Map<String, dynamic> toJson() => _$MfLocationPointsToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


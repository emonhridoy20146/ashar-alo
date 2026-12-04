//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_geo_fix.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_attendance_event.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfAttendanceEvent {
  /// Returns a new [MfAttendanceEvent] instance.
  MfAttendanceEvent({

    required  this.id,

    required  this.userId,

    required  this.type,

    required  this.at,

     this.geo,

     this.flags,

     this.photoMediaId,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'userId',
    required: true,
    includeIfNull: false,
  )


  final String userId;



  @JsonKey(
    
    name: r'type',
    required: true,
    includeIfNull: false,
  )


  final String type;



  @JsonKey(
    
    name: r'at',
    required: true,
    includeIfNull: false,
  )


  final DateTime at;



  @JsonKey(
    
    name: r'geo',
    required: false,
    includeIfNull: false,
  )


  final MfGeoFix? geo;



  @JsonKey(
    
    name: r'flags',
    required: false,
    includeIfNull: false,
  )


  final List<String>? flags;



  @JsonKey(
    
    name: r'photoMediaId',
    required: false,
    includeIfNull: false,
  )


  final String? photoMediaId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfAttendanceEvent &&
      other.id == id &&
      other.userId == userId &&
      other.type == type &&
      other.at == at &&
      other.geo == geo &&
      other.flags == flags &&
      other.photoMediaId == photoMediaId;

    @override
    int get hashCode =>
        id.hashCode +
        userId.hashCode +
        type.hashCode +
        at.hashCode +
        geo.hashCode +
        flags.hashCode +
        photoMediaId.hashCode;

  factory MfAttendanceEvent.fromJson(Map<String, dynamic> json) => _$MfAttendanceEventFromJson(json);

  Map<String, dynamic> toJson() => _$MfAttendanceEventToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


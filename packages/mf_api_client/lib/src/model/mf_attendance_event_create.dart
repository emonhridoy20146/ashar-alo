//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_geo_fix.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_attendance_event_create.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfAttendanceEventCreate {
  /// Returns a new [MfAttendanceEventCreate] instance.
  MfAttendanceEventCreate({

    required  this.clientId,

    required  this.type,

    required  this.at,

    required  this.deviceTime,

     this.geo,

    required  this.mock,

     this.selfiePending,

     this.geoUnavailableReason,
  });

  @JsonKey(
    
    name: r'clientId',
    required: true,
    includeIfNull: false,
  )


  final String clientId;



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
    
    name: r'deviceTime',
    required: true,
    includeIfNull: false,
  )


  final DateTime deviceTime;



  @JsonKey(
    
    name: r'geo',
    required: false,
    includeIfNull: false,
  )


  final MfGeoFix? geo;



  @JsonKey(
    
    name: r'mock',
    required: true,
    includeIfNull: false,
  )


  final bool mock;



  @JsonKey(
    
    name: r'selfiePending',
    required: false,
    includeIfNull: false,
  )


  final bool? selfiePending;



  @JsonKey(
    
    name: r'geoUnavailableReason',
    required: false,
    includeIfNull: false,
  )


  final String? geoUnavailableReason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfAttendanceEventCreate &&
      other.clientId == clientId &&
      other.type == type &&
      other.at == at &&
      other.deviceTime == deviceTime &&
      other.geo == geo &&
      other.mock == mock &&
      other.selfiePending == selfiePending &&
      other.geoUnavailableReason == geoUnavailableReason;

    @override
    int get hashCode =>
        clientId.hashCode +
        type.hashCode +
        at.hashCode +
        deviceTime.hashCode +
        geo.hashCode +
        mock.hashCode +
        selfiePending.hashCode +
        geoUnavailableReason.hashCode;

  factory MfAttendanceEventCreate.fromJson(Map<String, dynamic> json) => _$MfAttendanceEventCreateFromJson(json);

  Map<String, dynamic> toJson() => _$MfAttendanceEventCreateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


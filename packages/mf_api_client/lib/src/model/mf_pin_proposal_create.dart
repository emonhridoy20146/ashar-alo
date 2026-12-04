//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_geo_fix.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_pin_proposal_create.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPinProposalCreate {
  /// Returns a new [MfPinProposalCreate] instance.
  MfPinProposalCreate({

    required  this.clientId,

    required  this.method,

    required  this.lat,

    required  this.lng,

     this.accuracyM,

    required  this.mock,

     this.deviceGeo,

     this.photoMediaId,

     this.note,
  });

  @JsonKey(
    
    name: r'clientId',
    required: true,
    includeIfNull: false,
  )


  final String clientId;



  @JsonKey(
    
    name: r'method',
    required: true,
    includeIfNull: false,
  )


  final MfPinProposalCreateMethodEnum method;



  @JsonKey(
    
    name: r'lat',
    required: true,
    includeIfNull: false,
  )


  final num lat;



  @JsonKey(
    
    name: r'lng',
    required: true,
    includeIfNull: false,
  )


  final num lng;



  @JsonKey(
    
    name: r'accuracyM',
    required: false,
    includeIfNull: false,
  )


  final num? accuracyM;



  @JsonKey(
    
    name: r'mock',
    required: true,
    includeIfNull: false,
  )


  final bool mock;



  @JsonKey(
    
    name: r'deviceGeo',
    required: false,
    includeIfNull: false,
  )


  final MfGeoFix? deviceGeo;



  @JsonKey(
    
    name: r'photoMediaId',
    required: false,
    includeIfNull: false,
  )


  final String? photoMediaId;



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPinProposalCreate &&
      other.clientId == clientId &&
      other.method == method &&
      other.lat == lat &&
      other.lng == lng &&
      other.accuracyM == accuracyM &&
      other.mock == mock &&
      other.deviceGeo == deviceGeo &&
      other.photoMediaId == photoMediaId &&
      other.note == note;

    @override
    int get hashCode =>
        clientId.hashCode +
        method.hashCode +
        lat.hashCode +
        lng.hashCode +
        accuracyM.hashCode +
        mock.hashCode +
        deviceGeo.hashCode +
        photoMediaId.hashCode +
        note.hashCode;

  factory MfPinProposalCreate.fromJson(Map<String, dynamic> json) => _$MfPinProposalCreateFromJson(json);

  Map<String, dynamic> toJson() => _$MfPinProposalCreateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfPinProposalCreateMethodEnum {
@JsonValue(r'gps')
gps(r'gps'),
@JsonValue(r'map')
map(r'map');

const MfPinProposalCreateMethodEnum(this.value);

final String value;

@override
String toString() => value;
}



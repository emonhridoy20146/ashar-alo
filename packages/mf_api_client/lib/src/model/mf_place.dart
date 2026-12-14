//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_point.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_place.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPlace {
  /// Returns a new [MfPlace] instance.
  MfPlace({

    required  this.id,

     this.clientId,

    required  this.name,

     this.note,

    required  this.icon,

    required  this.source_,

    required  this.location,

     this.version,

     this.createdBy,

     this.updatedAt,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'clientId',
    required: false,
    includeIfNull: false,
  )


  final String? clientId;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;



  @JsonKey(
    
    name: r'icon',
    required: true,
    includeIfNull: false,
  )


  final MfPlaceIconEnum icon;



  @JsonKey(
    
    name: r'source',
    required: true,
    includeIfNull: false,
  )


  final MfPlaceSource_Enum source_;



  @JsonKey(
    
    name: r'location',
    required: true,
    includeIfNull: false,
  )


  final MfPoint location;



  @JsonKey(
    
    name: r'version',
    required: false,
    includeIfNull: false,
  )


  final int? version;



  @JsonKey(
    
    name: r'createdBy',
    required: false,
    includeIfNull: false,
  )


  final String? createdBy;



  @JsonKey(
    
    name: r'updatedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? updatedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPlace &&
      other.id == id &&
      other.clientId == clientId &&
      other.name == name &&
      other.note == note &&
      other.icon == icon &&
      other.source_ == source_ &&
      other.location == location &&
      other.version == version &&
      other.createdBy == createdBy &&
      other.updatedAt == updatedAt;

    @override
    int get hashCode =>
        id.hashCode +
        clientId.hashCode +
        name.hashCode +
        note.hashCode +
        icon.hashCode +
        source_.hashCode +
        location.hashCode +
        version.hashCode +
        createdBy.hashCode +
        updatedAt.hashCode;

  factory MfPlace.fromJson(Map<String, dynamic> json) => _$MfPlaceFromJson(json);

  Map<String, dynamic> toJson() => _$MfPlaceToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfPlaceIconEnum {
@JsonValue(r'shop')
shop(r'shop'),
@JsonValue(r'market')
market(r'market'),
@JsonValue(r'mosque')
mosque(r'mosque'),
@JsonValue(r'school')
school(r'school'),
@JsonValue(r'bank')
bank(r'bank'),
@JsonValue(r'hospital')
hospital(r'hospital'),
@JsonValue(r'bus_stop')
busStop(r'bus_stop'),
@JsonValue(r'office')
office(r'office'),
@JsonValue(r'landmark')
landmark(r'landmark'),
@JsonValue(r'other')
other(r'other');

const MfPlaceIconEnum(this.value);

final String value;

@override
String toString() => value;
}



enum MfPlaceSource_Enum {
@JsonValue(r'mf')
mf(r'mf'),
@JsonValue(r'howlader')
howlader(r'howlader');

const MfPlaceSource_Enum(this.value);

final String value;

@override
String toString() => value;
}



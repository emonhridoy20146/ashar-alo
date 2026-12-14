//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_point.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_place_create.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPlaceCreate {
  /// Returns a new [MfPlaceCreate] instance.
  MfPlaceCreate({

     this.clientId,

    required  this.name,

     this.note,

    required  this.icon,

    required  this.location,
  });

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


  final String icon;



  @JsonKey(
    
    name: r'location',
    required: true,
    includeIfNull: false,
  )


  final MfPoint location;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPlaceCreate &&
      other.clientId == clientId &&
      other.name == name &&
      other.note == note &&
      other.icon == icon &&
      other.location == location;

    @override
    int get hashCode =>
        clientId.hashCode +
        name.hashCode +
        (note == null ? 0 : note.hashCode) +
        icon.hashCode +
        location.hashCode;

  factory MfPlaceCreate.fromJson(Map<String, dynamic> json) => _$MfPlaceCreateFromJson(json);

  Map<String, dynamic> toJson() => _$MfPlaceCreateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_point.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_place_patch.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPlacePatch {
  /// Returns a new [MfPlacePatch] instance.
  MfPlacePatch({

     this.name,

     this.note,

     this.icon,

     this.location,
  });

  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final String? name;



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;



  @JsonKey(
    
    name: r'icon',
    required: false,
    includeIfNull: false,
  )


  final String? icon;



  @JsonKey(
    
    name: r'location',
    required: false,
    includeIfNull: false,
  )


  final MfPoint? location;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPlacePatch &&
      other.name == name &&
      other.note == note &&
      other.icon == icon &&
      other.location == location;

    @override
    int get hashCode =>
        name.hashCode +
        (note == null ? 0 : note.hashCode) +
        icon.hashCode +
        location.hashCode;

  factory MfPlacePatch.fromJson(Map<String, dynamic> json) => _$MfPlacePatchFromJson(json);

  Map<String, dynamic> toJson() => _$MfPlacePatchToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


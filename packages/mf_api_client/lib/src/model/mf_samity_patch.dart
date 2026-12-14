//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_samity_patch.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSamityPatch {
  /// Returns a new [MfSamityPatch] instance.
  MfSamityPatch({

     this.name,

     this.note,

     this.active,
  });

  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final MfName? name;



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;



  @JsonKey(
    
    name: r'active',
    required: false,
    includeIfNull: false,
  )


  final bool? active;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSamityPatch &&
      other.name == name &&
      other.note == note &&
      other.active == active;

    @override
    int get hashCode =>
        name.hashCode +
        (note == null ? 0 : note.hashCode) +
        active.hashCode;

  factory MfSamityPatch.fromJson(Map<String, dynamic> json) => _$MfSamityPatchFromJson(json);

  Map<String, dynamic> toJson() => _$MfSamityPatchToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_samity_create.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSamityCreate {
  /// Returns a new [MfSamityCreate] instance.
  MfSamityCreate({

    required  this.branchId,

    required  this.code,

    required  this.name,

     this.note,
  });

  @JsonKey(
    
    name: r'branchId',
    required: true,
    includeIfNull: false,
  )


  final String branchId;



      /// 2 to 12 letters, digits or hyphens (stored upper case); unique inside the branch (409 SAMITY_CODE_TAKEN)
  @JsonKey(
    
    name: r'code',
    required: true,
    includeIfNull: false,
  )


  final String code;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final MfName name;



  @JsonKey(
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSamityCreate &&
      other.branchId == branchId &&
      other.code == code &&
      other.name == name &&
      other.note == note;

    @override
    int get hashCode =>
        branchId.hashCode +
        code.hashCode +
        name.hashCode +
        note.hashCode;

  factory MfSamityCreate.fromJson(Map<String, dynamic> json) => _$MfSamityCreateFromJson(json);

  Map<String, dynamic> toJson() => _$MfSamityCreateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


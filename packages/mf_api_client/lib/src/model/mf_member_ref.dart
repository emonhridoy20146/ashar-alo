//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_member_ref.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfMemberRef {
  /// Returns a new [MfMemberRef] instance.
  MfMemberRef({

     this.id,

     this.name,

     this.code,

     this.village,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final MfName? name;



  @JsonKey(
    
    name: r'code',
    required: false,
    includeIfNull: false,
  )


  final String? code;



  @JsonKey(
    
    name: r'village',
    required: false,
    includeIfNull: false,
  )


  final String? village;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfMemberRef &&
      other.id == id &&
      other.name == name &&
      other.code == code &&
      other.village == village;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        code.hashCode +
        village.hashCode;

  factory MfMemberRef.fromJson(Map<String, dynamic> json) => _$MfMemberRefFromJson(json);

  Map<String, dynamic> toJson() => _$MfMemberRefToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


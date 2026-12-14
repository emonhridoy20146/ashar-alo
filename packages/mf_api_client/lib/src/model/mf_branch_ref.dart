//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_branch_ref.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfBranchRef {
  /// Returns a new [MfBranchRef] instance.
  MfBranchRef({

    required  this.id,

    required  this.code,

    required  this.name,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'code',
    required: true,
    includeIfNull: false,
  )


  final String code;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: true,
  )


  final MfName? name;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfBranchRef &&
      other.id == id &&
      other.code == code &&
      other.name == name;

    @override
    int get hashCode =>
        id.hashCode +
        code.hashCode +
        (name == null ? 0 : name.hashCode);

  factory MfBranchRef.fromJson(Map<String, dynamic> json) => _$MfBranchRefFromJson(json);

  Map<String, dynamic> toJson() => _$MfBranchRefToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


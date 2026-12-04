//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_user_ref.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfUserRef {
  /// Returns a new [MfUserRef] instance.
  MfUserRef({

    required  this.id,

    required  this.name,

    required  this.employeeCode,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final MfName name;



  @JsonKey(
    
    name: r'employeeCode',
    required: true,
    includeIfNull: false,
  )


  final String employeeCode;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfUserRef &&
      other.id == id &&
      other.name == name &&
      other.employeeCode == employeeCode;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        employeeCode.hashCode;

  factory MfUserRef.fromJson(Map<String, dynamic> json) => _$MfUserRefFromJson(json);

  Map<String, dynamic> toJson() => _$MfUserRefToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


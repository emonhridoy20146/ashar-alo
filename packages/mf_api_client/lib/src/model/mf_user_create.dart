//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_user_create.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfUserCreate {
  /// Returns a new [MfUserCreate] instance.
  MfUserCreate({

    required  this.name,

    required  this.phone,

     this.username,

    required  this.role,

    required  this.branchIds,

    required  this.employeeCode,
  });

  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final MfName name;



  @JsonKey(
    
    name: r'phone',
    required: true,
    includeIfNull: false,
  )


  final String phone;



  @JsonKey(
    
    name: r'username',
    required: false,
    includeIfNull: false,
  )


  final String? username;



  @JsonKey(
    
    name: r'role',
    required: true,
    includeIfNull: false,
  )


  final String role;



  @JsonKey(
    
    name: r'branchIds',
    required: true,
    includeIfNull: false,
  )


  final List<String> branchIds;



  @JsonKey(
    
    name: r'employeeCode',
    required: true,
    includeIfNull: false,
  )


  final String employeeCode;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfUserCreate &&
      other.name == name &&
      other.phone == phone &&
      other.username == username &&
      other.role == role &&
      other.branchIds == branchIds &&
      other.employeeCode == employeeCode;

    @override
    int get hashCode =>
        name.hashCode +
        phone.hashCode +
        username.hashCode +
        role.hashCode +
        branchIds.hashCode +
        employeeCode.hashCode;

  factory MfUserCreate.fromJson(Map<String, dynamic> json) => _$MfUserCreateFromJson(json);

  Map<String, dynamic> toJson() => _$MfUserCreateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


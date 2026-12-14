//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_branch_ref.dart';
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_me.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfMe {
  /// Returns a new [MfMe] instance.
  MfMe({

    required  this.id,

    required  this.name,

    required  this.role,

     this.samityIds,

    required  this.branches,

    required  this.homeBranchId,

    required  this.permissions,

    required  this.flags,

    required  this.attendanceRequired,

    required  this.mustChangePassword,

    required  this.locale,

     this.digits,

    required  this.linkedFos,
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
    
    name: r'role',
    required: true,
    includeIfNull: false,
  )


  final MfMeRoleEnum role;



      /// Samities the user is limited to (empty = no limit)
  @JsonKey(
    
    name: r'samityIds',
    required: false,
    includeIfNull: false,
  )


  final List<String>? samityIds;



  @JsonKey(
    
    name: r'branches',
    required: true,
    includeIfNull: false,
  )


  final List<MfBranchRef> branches;



  @JsonKey(
    
    name: r'homeBranchId',
    required: true,
    includeIfNull: false,
  )


  final String homeBranchId;



  @JsonKey(
    
    name: r'permissions',
    required: true,
    includeIfNull: false,
  )


  final List<String> permissions;



  @JsonKey(
    
    name: r'flags',
    required: true,
    includeIfNull: false,
  )


  final Map<String, bool> flags;



  @JsonKey(
    
    name: r'attendanceRequired',
    required: true,
    includeIfNull: false,
  )


  final bool attendanceRequired;



  @JsonKey(
    
    name: r'mustChangePassword',
    required: true,
    includeIfNull: false,
  )


  final bool mustChangePassword;



  @JsonKey(
    
    name: r'locale',
    required: true,
    includeIfNull: false,
  )


  final MfMeLocaleEnum locale;



  @JsonKey(
    
    name: r'digits',
    required: false,
    includeIfNull: false,
  )


  final MfMeDigitsEnum? digits;



  @JsonKey(
    
    name: r'linkedFos',
    required: true,
    includeIfNull: false,
  )


  final bool linkedFos;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfMe &&
      other.id == id &&
      other.name == name &&
      other.role == role &&
      other.samityIds == samityIds &&
      other.branches == branches &&
      other.homeBranchId == homeBranchId &&
      other.permissions == permissions &&
      other.flags == flags &&
      other.attendanceRequired == attendanceRequired &&
      other.mustChangePassword == mustChangePassword &&
      other.locale == locale &&
      other.digits == digits &&
      other.linkedFos == linkedFos;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        role.hashCode +
        samityIds.hashCode +
        branches.hashCode +
        homeBranchId.hashCode +
        permissions.hashCode +
        flags.hashCode +
        attendanceRequired.hashCode +
        mustChangePassword.hashCode +
        locale.hashCode +
        digits.hashCode +
        linkedFos.hashCode;

  factory MfMe.fromJson(Map<String, dynamic> json) => _$MfMeFromJson(json);

  Map<String, dynamic> toJson() => _$MfMeToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfMeRoleEnum {
@JsonValue(r'mf_super_admin')
superAdmin(r'mf_super_admin'),
@JsonValue(r'mf_area_manager')
areaManager(r'mf_area_manager'),
@JsonValue(r'mf_branch_manager')
branchManager(r'mf_branch_manager'),
@JsonValue(r'mf_field_staff')
fieldStaff(r'mf_field_staff'),
@JsonValue(r'mf_viewer')
viewer(r'mf_viewer');

const MfMeRoleEnum(this.value);

final String value;

@override
String toString() => value;
}



enum MfMeLocaleEnum {
@JsonValue(r'bn')
bn(r'bn'),
@JsonValue(r'en')
en(r'en');

const MfMeLocaleEnum(this.value);

final String value;

@override
String toString() => value;
}



enum MfMeDigitsEnum {
@JsonValue(r'bn')
bn(r'bn'),
@JsonValue(r'en')
en(r'en');

const MfMeDigitsEnum(this.value);

final String value;

@override
String toString() => value;
}



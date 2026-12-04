//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_user_patch.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfUserPatch {
  /// Returns a new [MfUserPatch] instance.
  MfUserPatch({

     this.name,

     this.phone,

     this.username,

     this.role,

     this.branchIds,

     this.employeeCode,

     this.linkedFosUserId,
  });

  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final MfName? name;



  @JsonKey(
    
    name: r'phone',
    required: false,
    includeIfNull: false,
  )


  final String? phone;



  @JsonKey(
    
    name: r'username',
    required: false,
    includeIfNull: false,
  )


  final String? username;



  @JsonKey(
    
    name: r'role',
    required: false,
    includeIfNull: false,
  )


  final String? role;



  @JsonKey(
    
    name: r'branchIds',
    required: false,
    includeIfNull: false,
  )


  final List<String>? branchIds;



  @JsonKey(
    
    name: r'employeeCode',
    required: false,
    includeIfNull: false,
  )


  final String? employeeCode;



      /// Super admin only; audited in both audit logs
  @JsonKey(
    
    name: r'linkedFosUserId',
    required: false,
    includeIfNull: false,
  )


  final String? linkedFosUserId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfUserPatch &&
      other.name == name &&
      other.phone == phone &&
      other.username == username &&
      other.role == role &&
      other.branchIds == branchIds &&
      other.employeeCode == employeeCode &&
      other.linkedFosUserId == linkedFosUserId;

    @override
    int get hashCode =>
        name.hashCode +
        phone.hashCode +
        username.hashCode +
        role.hashCode +
        branchIds.hashCode +
        employeeCode.hashCode +
        (linkedFosUserId == null ? 0 : linkedFosUserId.hashCode);

  factory MfUserPatch.fromJson(Map<String, dynamic> json) => _$MfUserPatchFromJson(json);

  Map<String, dynamic> toJson() => _$MfUserPatchToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


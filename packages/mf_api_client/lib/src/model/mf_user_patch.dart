//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_enum_weekly_off_days.dart';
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

     this.samityIds,

     this.employeeCode,

     this.shiftId,

     this.weeklyOffDays,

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



      /// Samities (clusters) this person is limited to; empty = no limit (every samity of their branches). Each must belong to one of their branches (400 VALIDATION_FAILED otherwise). Taking a branch away drops its samities. All-branch roles (super admin, area manager) carry none (the list is stored and returned empty).
  @JsonKey(
    
    name: r'samityIds',
    required: false,
    includeIfNull: false,
  )


  final List<String>? samityIds;



  @JsonKey(
    
    name: r'employeeCode',
    required: false,
    includeIfNull: false,
  )


  final String? employeeCode;



      /// The person's own shift (`/mf/shifts`); null follows the branch's default shift
  @JsonKey(
    
    name: r'shiftId',
    required: false,
    includeIfNull: false,
  )


  final String? shiftId;



      /// The person's own weekly off days (empty = works every day); null follows the branch
  @JsonKey(
    
    name: r'weeklyOffDays',
    required: false,
    includeIfNull: false,
  )


  final List<MfEnumWeeklyOffDays>? weeklyOffDays;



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
      other.samityIds == samityIds &&
      other.employeeCode == employeeCode &&
      other.shiftId == shiftId &&
      other.weeklyOffDays == weeklyOffDays &&
      other.linkedFosUserId == linkedFosUserId;

    @override
    int get hashCode =>
        name.hashCode +
        phone.hashCode +
        username.hashCode +
        role.hashCode +
        branchIds.hashCode +
        samityIds.hashCode +
        employeeCode.hashCode +
        (shiftId == null ? 0 : shiftId.hashCode) +
        (weeklyOffDays == null ? 0 : weeklyOffDays.hashCode) +
        (linkedFosUserId == null ? 0 : linkedFosUserId.hashCode);

  factory MfUserPatch.fromJson(Map<String, dynamic> json) => _$MfUserPatchFromJson(json);

  Map<String, dynamic> toJson() => _$MfUserPatchToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


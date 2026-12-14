//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_enum_weekly_off_days.dart';
import 'package:mf_api_client/src/model/mf_user_device.dart';
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_user.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfUser {
  /// Returns a new [MfUser] instance.
  MfUser({

    required  this.id,

    required  this.name,

    required  this.phone,

     this.username,

    required  this.role,

    required  this.branchIds,

     this.samityIds,

    required  this.employeeCode,

    required  this.active,

     this.linkedFosUserId,

     this.lastLoginAt,

     this.shiftId,

     this.weeklyOffDays,

     this.device,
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



      /// Samities (clusters) this person is limited to; empty = no limit (every samity of their branches). Each must belong to one of their branches (400 VALIDATION_FAILED otherwise). Taking a branch away drops its samities. All-branch roles (super admin, area manager) carry none (the list is stored and returned empty).
  @JsonKey(
    
    name: r'samityIds',
    required: false,
    includeIfNull: false,
  )


  final List<String>? samityIds;



  @JsonKey(
    
    name: r'employeeCode',
    required: true,
    includeIfNull: false,
  )


  final String employeeCode;



  @JsonKey(
    
    name: r'active',
    required: true,
    includeIfNull: false,
  )


  final bool active;



  @JsonKey(
    
    name: r'linkedFosUserId',
    required: false,
    includeIfNull: false,
  )


  final String? linkedFosUserId;



  @JsonKey(
    
    name: r'lastLoginAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? lastLoginAt;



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



  @JsonKey(
    
    name: r'device',
    required: false,
    includeIfNull: false,
  )


  final MfUserDevice? device;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfUser &&
      other.id == id &&
      other.name == name &&
      other.phone == phone &&
      other.username == username &&
      other.role == role &&
      other.branchIds == branchIds &&
      other.samityIds == samityIds &&
      other.employeeCode == employeeCode &&
      other.active == active &&
      other.linkedFosUserId == linkedFosUserId &&
      other.lastLoginAt == lastLoginAt &&
      other.shiftId == shiftId &&
      other.weeklyOffDays == weeklyOffDays &&
      other.device == device;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        phone.hashCode +
        username.hashCode +
        role.hashCode +
        branchIds.hashCode +
        samityIds.hashCode +
        employeeCode.hashCode +
        active.hashCode +
        (linkedFosUserId == null ? 0 : linkedFosUserId.hashCode) +
        (lastLoginAt == null ? 0 : lastLoginAt.hashCode) +
        (shiftId == null ? 0 : shiftId.hashCode) +
        (weeklyOffDays == null ? 0 : weeklyOffDays.hashCode) +
        device.hashCode;

  factory MfUser.fromJson(Map<String, dynamic> json) => _$MfUserFromJson(json);

  Map<String, dynamic> toJson() => _$MfUserToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_point.dart';
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_branch.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfBranch {
  /// Returns a new [MfBranch] instance.
  MfBranch({

    required  this.id,

    required  this.code,

    required  this.name,

     this.address,

     this.phone,

     this.district,

     this.upazila,

     this.location,

     this.defaultShiftId,

     this.weeklyOffDays,

    required  this.active,

    required  this.codeLocked,

     this.version,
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
    includeIfNull: false,
  )


  final MfName name;



  @JsonKey(
    
    name: r'address',
    required: false,
    includeIfNull: false,
  )


  final String? address;



  @JsonKey(
    
    name: r'phone',
    required: false,
    includeIfNull: false,
  )


  final String? phone;



  @JsonKey(
    
    name: r'district',
    required: false,
    includeIfNull: false,
  )


  final String? district;



  @JsonKey(
    
    name: r'upazila',
    required: false,
    includeIfNull: false,
  )


  final String? upazila;



  @JsonKey(
    
    name: r'location',
    required: false,
    includeIfNull: false,
  )


  final MfPoint? location;



  @JsonKey(
    
    name: r'defaultShiftId',
    required: false,
    includeIfNull: false,
  )


  final String? defaultShiftId;



  @JsonKey(
    
    name: r'weeklyOffDays',
    required: false,
    includeIfNull: false,
  )


  final List<String>? weeklyOffDays;



  @JsonKey(
    
    name: r'active',
    required: true,
    includeIfNull: false,
  )


  final bool active;



  @JsonKey(
    
    name: r'codeLocked',
    required: true,
    includeIfNull: false,
  )


  final bool codeLocked;



  @JsonKey(
    
    name: r'version',
    required: false,
    includeIfNull: false,
  )


  final int? version;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfBranch &&
      other.id == id &&
      other.code == code &&
      other.name == name &&
      other.address == address &&
      other.phone == phone &&
      other.district == district &&
      other.upazila == upazila &&
      other.location == location &&
      other.defaultShiftId == defaultShiftId &&
      other.weeklyOffDays == weeklyOffDays &&
      other.active == active &&
      other.codeLocked == codeLocked &&
      other.version == version;

    @override
    int get hashCode =>
        id.hashCode +
        code.hashCode +
        name.hashCode +
        address.hashCode +
        phone.hashCode +
        district.hashCode +
        upazila.hashCode +
        location.hashCode +
        defaultShiftId.hashCode +
        weeklyOffDays.hashCode +
        active.hashCode +
        codeLocked.hashCode +
        version.hashCode;

  factory MfBranch.fromJson(Map<String, dynamic> json) => _$MfBranchFromJson(json);

  Map<String, dynamic> toJson() => _$MfBranchToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


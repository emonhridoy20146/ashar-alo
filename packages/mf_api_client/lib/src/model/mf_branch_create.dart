//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_branch_create.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfBranchCreate {
  /// Returns a new [MfBranchCreate] instance.
  MfBranchCreate({

    required  this.code,

    required  this.name,

     this.address,

     this.phone,

     this.district,

     this.upazila,

     this.defaultShiftId,

     this.weeklyOffDays,
  });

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





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfBranchCreate &&
      other.code == code &&
      other.name == name &&
      other.address == address &&
      other.phone == phone &&
      other.district == district &&
      other.upazila == upazila &&
      other.defaultShiftId == defaultShiftId &&
      other.weeklyOffDays == weeklyOffDays;

    @override
    int get hashCode =>
        code.hashCode +
        name.hashCode +
        address.hashCode +
        phone.hashCode +
        district.hashCode +
        upazila.hashCode +
        defaultShiftId.hashCode +
        weeklyOffDays.hashCode;

  factory MfBranchCreate.fromJson(Map<String, dynamic> json) => _$MfBranchCreateFromJson(json);

  Map<String, dynamic> toJson() => _$MfBranchCreateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


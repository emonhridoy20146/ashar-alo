//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_branch_ref.dart';
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_samity.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSamity {
  /// Returns a new [MfSamity] instance.
  MfSamity({

    required  this.id,

    required  this.branchId,

    required  this.branch,

    required  this.code,

    required  this.name,

     this.note,

    required  this.active,

    required  this.memberCount,

    required  this.userCount,

    required  this.version,

    required  this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'branchId',
    required: true,
    includeIfNull: false,
  )


  final String branchId;



  @JsonKey(
    
    name: r'branch',
    required: true,
    includeIfNull: false,
  )


  final MfBranchRef branch;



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
    
    name: r'note',
    required: false,
    includeIfNull: false,
  )


  final String? note;



      /// An inactive samity takes no new members; existing members and staff access stay.
  @JsonKey(
    
    name: r'active',
    required: true,
    includeIfNull: false,
  )


  final bool active;



      /// Members of the samity that are not closed
  @JsonKey(
    
    name: r'memberCount',
    required: true,
    includeIfNull: false,
  )


  final int memberCount;



      /// Active staff explicitly limited to it (staff without a limit are not counted)
  @JsonKey(
    
    name: r'userCount',
    required: true,
    includeIfNull: false,
  )


  final int userCount;



  @JsonKey(
    
    name: r'version',
    required: true,
    includeIfNull: false,
  )


  final int version;



  @JsonKey(
    
    name: r'createdAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSamity &&
      other.id == id &&
      other.branchId == branchId &&
      other.branch == branch &&
      other.code == code &&
      other.name == name &&
      other.note == note &&
      other.active == active &&
      other.memberCount == memberCount &&
      other.userCount == userCount &&
      other.version == version &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        branchId.hashCode +
        branch.hashCode +
        code.hashCode +
        name.hashCode +
        note.hashCode +
        active.hashCode +
        memberCount.hashCode +
        userCount.hashCode +
        version.hashCode +
        createdAt.hashCode;

  factory MfSamity.fromJson(Map<String, dynamic> json) => _$MfSamityFromJson(json);

  Map<String, dynamic> toJson() => _$MfSamityToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_notice_audience.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfNoticeAudience {
  /// Returns a new [MfNoticeAudience] instance.
  MfNoticeAudience({

     this.kind,

     this.branchIds,

     this.roles,

     this.userIds,
  });

  @JsonKey(
    
    name: r'kind',
    required: false,
    includeIfNull: false,
  )


  final MfNoticeAudienceKindEnum? kind;



  @JsonKey(
    
    name: r'branchIds',
    required: false,
    includeIfNull: false,
  )


  final List<String>? branchIds;



  @JsonKey(
    
    name: r'roles',
    required: false,
    includeIfNull: false,
  )


  final List<String>? roles;



  @JsonKey(
    
    name: r'userIds',
    required: false,
    includeIfNull: false,
  )


  final List<String>? userIds;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfNoticeAudience &&
      other.kind == kind &&
      other.branchIds == branchIds &&
      other.roles == roles &&
      other.userIds == userIds;

    @override
    int get hashCode =>
        kind.hashCode +
        branchIds.hashCode +
        roles.hashCode +
        userIds.hashCode;

  factory MfNoticeAudience.fromJson(Map<String, dynamic> json) => _$MfNoticeAudienceFromJson(json);

  Map<String, dynamic> toJson() => _$MfNoticeAudienceToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfNoticeAudienceKindEnum {
@JsonValue(r'all')
all(r'all'),
@JsonValue(r'branch')
branch(r'branch'),
@JsonValue(r'role')
role(r'role'),
@JsonValue(r'users')
users(r'users');

const MfNoticeAudienceKindEnum(this.value);

final String value;

@override
String toString() => value;
}



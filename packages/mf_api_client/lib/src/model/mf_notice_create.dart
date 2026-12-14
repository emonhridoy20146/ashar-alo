//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_notice_create.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfNoticeCreate {
  /// Returns a new [MfNoticeCreate] instance.
  MfNoticeCreate({

    required  this.title,

    required  this.body,

     this.branchIds,

     this.roles,

     this.userIds,

     this.requireAck,

     this.priority,

     this.expiresAt,
  });

  @JsonKey(
    
    name: r'title',
    required: true,
    includeIfNull: false,
  )


  final MfName title;



  @JsonKey(
    
    name: r'body',
    required: true,
    includeIfNull: false,
  )


  final MfName body;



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



      /// Specific people. Must be active users in the caller's scope, else 400 VALIDATION_FAILED. Cannot be combined with branchIds or roles.
  @JsonKey(
    
    name: r'userIds',
    required: false,
    includeIfNull: false,
  )


  final List<String>? userIds;



  @JsonKey(
    
    name: r'requireAck',
    required: false,
    includeIfNull: false,
  )


  final bool? requireAck;



  @JsonKey(
    
    name: r'priority',
    required: false,
    includeIfNull: false,
  )


  final MfNoticeCreatePriorityEnum? priority;



      /// A future time, else 400 VALIDATION_FAILED.
  @JsonKey(
    
    name: r'expiresAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? expiresAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfNoticeCreate &&
      other.title == title &&
      other.body == body &&
      other.branchIds == branchIds &&
      other.roles == roles &&
      other.userIds == userIds &&
      other.requireAck == requireAck &&
      other.priority == priority &&
      other.expiresAt == expiresAt;

    @override
    int get hashCode =>
        title.hashCode +
        body.hashCode +
        branchIds.hashCode +
        roles.hashCode +
        userIds.hashCode +
        requireAck.hashCode +
        priority.hashCode +
        expiresAt.hashCode;

  factory MfNoticeCreate.fromJson(Map<String, dynamic> json) => _$MfNoticeCreateFromJson(json);

  Map<String, dynamic> toJson() => _$MfNoticeCreateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfNoticeCreatePriorityEnum {
@JsonValue(r'normal')
normal(r'normal'),
@JsonValue(r'important')
important(r'important'),
@JsonValue(r'urgent')
urgent(r'urgent');

const MfNoticeCreatePriorityEnum(this.value);

final String value;

@override
String toString() => value;
}



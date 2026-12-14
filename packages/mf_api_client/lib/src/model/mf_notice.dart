//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_notice_created_by.dart';
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:mf_api_client/src/model/mf_notice_audience.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_notice.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfNotice {
  /// Returns a new [MfNotice] instance.
  MfNotice({

    required  this.id,

    required  this.title,

    required  this.body,

     this.branchIds,

     this.roles,

    required  this.requireAck,

    required  this.createdAt,

     this.acked,

     this.priority,

     this.expiresAt,

     this.userIds,

     this.audience,

     this.expired,

     this.createdBy,

     this.recipientCount,

     this.ackCount,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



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



  @JsonKey(
    
    name: r'requireAck',
    required: true,
    includeIfNull: false,
  )


  final bool requireAck;



  @JsonKey(
    
    name: r'createdAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;



  @JsonKey(
    
    name: r'acked',
    required: false,
    includeIfNull: false,
  )


  final bool? acked;



      /// Default normal. Also in the sync `notice` payload.
  @JsonKey(
    
    name: r'priority',
    required: false,
    includeIfNull: false,
  )


  final MfNoticePriorityEnum? priority;



      /// Optional. After it the notice is no longer delivered to phones (sync); the office list keeps it.
  @JsonKey(
    
    name: r'expiresAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? expiresAt;



      /// Office list and create response only. Set when the notice was sent to specific people.
  @JsonKey(
    
    name: r'userIds',
    required: false,
    includeIfNull: false,
  )


  final List<String>? userIds;



  @JsonKey(
    
    name: r'audience',
    required: false,
    includeIfNull: false,
  )


  final MfNoticeAudience? audience;



      /// Office list and create response only.
  @JsonKey(
    
    name: r'expired',
    required: false,
    includeIfNull: false,
  )


  final bool? expired;



  @JsonKey(
    
    name: r'createdBy',
    required: false,
    includeIfNull: false,
  )


  final MfNoticeCreatedBy? createdBy;



      /// Office list and create response only.
  @JsonKey(
    
    name: r'recipientCount',
    required: false,
    includeIfNull: false,
  )


  final int? recipientCount;



      /// Office list and create response only. Recipients who read (acknowledged) it.
  @JsonKey(
    
    name: r'ackCount',
    required: false,
    includeIfNull: false,
  )


  final int? ackCount;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfNotice &&
      other.id == id &&
      other.title == title &&
      other.body == body &&
      other.branchIds == branchIds &&
      other.roles == roles &&
      other.requireAck == requireAck &&
      other.createdAt == createdAt &&
      other.acked == acked &&
      other.priority == priority &&
      other.expiresAt == expiresAt &&
      other.userIds == userIds &&
      other.audience == audience &&
      other.expired == expired &&
      other.createdBy == createdBy &&
      other.recipientCount == recipientCount &&
      other.ackCount == ackCount;

    @override
    int get hashCode =>
        id.hashCode +
        title.hashCode +
        body.hashCode +
        branchIds.hashCode +
        roles.hashCode +
        requireAck.hashCode +
        createdAt.hashCode +
        acked.hashCode +
        priority.hashCode +
        expiresAt.hashCode +
        userIds.hashCode +
        audience.hashCode +
        expired.hashCode +
        createdBy.hashCode +
        recipientCount.hashCode +
        ackCount.hashCode;

  factory MfNotice.fromJson(Map<String, dynamic> json) => _$MfNoticeFromJson(json);

  Map<String, dynamic> toJson() => _$MfNoticeToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}

/// Default normal. Also in the sync `notice` payload.
enum MfNoticePriorityEnum {
    /// Default normal. Also in the sync `notice` payload.
@JsonValue(r'normal')
normal(r'normal'),
    /// Default normal. Also in the sync `notice` payload.
@JsonValue(r'important')
important(r'important'),
    /// Default normal. Also in the sync `notice` payload.
@JsonValue(r'urgent')
urgent(r'urgent');

const MfNoticePriorityEnum(this.value);

final String value;

@override
String toString() => value;
}



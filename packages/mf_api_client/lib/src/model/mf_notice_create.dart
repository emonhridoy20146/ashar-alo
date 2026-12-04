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

     this.requireAck,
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



  @JsonKey(
    
    name: r'requireAck',
    required: false,
    includeIfNull: false,
  )


  final bool? requireAck;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfNoticeCreate &&
      other.title == title &&
      other.body == body &&
      other.branchIds == branchIds &&
      other.roles == roles &&
      other.requireAck == requireAck;

    @override
    int get hashCode =>
        title.hashCode +
        body.hashCode +
        branchIds.hashCode +
        roles.hashCode +
        requireAck.hashCode;

  factory MfNoticeCreate.fromJson(Map<String, dynamic> json) => _$MfNoticeCreateFromJson(json);

  Map<String, dynamic> toJson() => _$MfNoticeCreateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


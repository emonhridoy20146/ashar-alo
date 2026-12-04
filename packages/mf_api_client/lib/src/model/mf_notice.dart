//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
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





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfNotice &&
      other.id == id &&
      other.title == title &&
      other.body == body &&
      other.branchIds == branchIds &&
      other.roles == roles &&
      other.requireAck == requireAck &&
      other.createdAt == createdAt &&
      other.acked == acked;

    @override
    int get hashCode =>
        id.hashCode +
        title.hashCode +
        body.hashCode +
        branchIds.hashCode +
        roles.hashCode +
        requireAck.hashCode +
        createdAt.hashCode +
        acked.hashCode;

  factory MfNotice.fromJson(Map<String, dynamic> json) => _$MfNoticeFromJson(json);

  Map<String, dynamic> toJson() => _$MfNoticeToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


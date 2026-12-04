//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_notification.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfNotification {
  /// Returns a new [MfNotification] instance.
  MfNotification({

    required  this.id,

    required  this.type,

    required  this.title,

     this.body,

     this.link,

     this.read,

    required  this.createdAt,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'type',
    required: true,
    includeIfNull: false,
  )


  final String type;



  @JsonKey(
    
    name: r'title',
    required: true,
    includeIfNull: false,
  )


  final String title;



  @JsonKey(
    
    name: r'body',
    required: false,
    includeIfNull: false,
  )


  final String? body;



  @JsonKey(
    
    name: r'link',
    required: false,
    includeIfNull: false,
  )


  final String? link;



  @JsonKey(
    
    name: r'read',
    required: false,
    includeIfNull: false,
  )


  final bool? read;



  @JsonKey(
    
    name: r'createdAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfNotification &&
      other.id == id &&
      other.type == type &&
      other.title == title &&
      other.body == body &&
      other.link == link &&
      other.read == read &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        type.hashCode +
        title.hashCode +
        body.hashCode +
        link.hashCode +
        read.hashCode +
        createdAt.hashCode;

  factory MfNotification.fromJson(Map<String, dynamic> json) => _$MfNotificationFromJson(json);

  Map<String, dynamic> toJson() => _$MfNotificationToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


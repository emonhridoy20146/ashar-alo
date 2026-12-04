//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_inbox_item.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfInboxItem {
  /// Returns a new [MfInboxItem] instance.
  MfInboxItem({

    required  this.id,

    required  this.type,

    required  this.severity,

    required  this.status,

     this.title,

     this.link,

     this.branchId,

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
    
    name: r'severity',
    required: true,
    includeIfNull: false,
  )


  final String severity;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final String status;



  @JsonKey(
    
    name: r'title',
    required: false,
    includeIfNull: false,
  )


  final String? title;



  @JsonKey(
    
    name: r'link',
    required: false,
    includeIfNull: false,
  )


  final String? link;



  @JsonKey(
    
    name: r'branchId',
    required: false,
    includeIfNull: false,
  )


  final String? branchId;



  @JsonKey(
    
    name: r'createdAt',
    required: true,
    includeIfNull: false,
  )


  final DateTime createdAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfInboxItem &&
      other.id == id &&
      other.type == type &&
      other.severity == severity &&
      other.status == status &&
      other.title == title &&
      other.link == link &&
      other.branchId == branchId &&
      other.createdAt == createdAt;

    @override
    int get hashCode =>
        id.hashCode +
        type.hashCode +
        severity.hashCode +
        status.hashCode +
        title.hashCode +
        link.hashCode +
        branchId.hashCode +
        createdAt.hashCode;

  factory MfInboxItem.fromJson(Map<String, dynamic> json) => _$MfInboxItemFromJson(json);

  Map<String, dynamic> toJson() => _$MfInboxItemToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


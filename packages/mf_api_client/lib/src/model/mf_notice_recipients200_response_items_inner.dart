//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_notice_recipients200_response_items_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfNoticeRecipients200ResponseItemsInner {
  /// Returns a new [MfNoticeRecipients200ResponseItemsInner] instance.
  MfNoticeRecipients200ResponseItemsInner({

    required  this.userId,

     this.name,

    required  this.role,

     this.employeeCode,

    required  this.readAt,

     this.acked,

     this.ackedAt,
  });

  @JsonKey(
    
    name: r'userId',
    required: true,
    includeIfNull: false,
  )


  final String userId;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final MfName? name;



  @JsonKey(
    
    name: r'role',
    required: true,
    includeIfNull: false,
  )


  final String role;



  @JsonKey(
    
    name: r'employeeCode',
    required: false,
    includeIfNull: false,
  )


  final String? employeeCode;



  @JsonKey(
    
    name: r'readAt',
    required: true,
    includeIfNull: true,
  )


  final DateTime? readAt;



  @JsonKey(
    
    name: r'acked',
    required: false,
    includeIfNull: false,
  )


  final bool? acked;



  @JsonKey(
    
    name: r'ackedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? ackedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfNoticeRecipients200ResponseItemsInner &&
      other.userId == userId &&
      other.name == name &&
      other.role == role &&
      other.employeeCode == employeeCode &&
      other.readAt == readAt &&
      other.acked == acked &&
      other.ackedAt == ackedAt;

    @override
    int get hashCode =>
        userId.hashCode +
        (name == null ? 0 : name.hashCode) +
        role.hashCode +
        employeeCode.hashCode +
        (readAt == null ? 0 : readAt.hashCode) +
        acked.hashCode +
        ackedAt.hashCode;

  factory MfNoticeRecipients200ResponseItemsInner.fromJson(Map<String, dynamic> json) => _$MfNoticeRecipients200ResponseItemsInnerFromJson(json);

  Map<String, dynamic> toJson() => _$MfNoticeRecipients200ResponseItemsInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


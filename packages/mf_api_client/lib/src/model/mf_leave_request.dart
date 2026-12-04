//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_leave_request.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLeaveRequest {
  /// Returns a new [MfLeaveRequest] instance.
  MfLeaveRequest({

    required  this.id,

    required  this.userId,

    required  this.from,

    required  this.to,

    required  this.status,

     this.reason,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'userId',
    required: true,
    includeIfNull: false,
  )


  final String userId;



  @JsonKey(
    
    name: r'from',
    required: true,
    includeIfNull: false,
  )


  final DateTime from;



  @JsonKey(
    
    name: r'to',
    required: true,
    includeIfNull: false,
  )


  final DateTime to;



  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final MfLeaveRequestStatusEnum status;



  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLeaveRequest &&
      other.id == id &&
      other.userId == userId &&
      other.from == from &&
      other.to == to &&
      other.status == status &&
      other.reason == reason;

    @override
    int get hashCode =>
        id.hashCode +
        userId.hashCode +
        from.hashCode +
        to.hashCode +
        status.hashCode +
        reason.hashCode;

  factory MfLeaveRequest.fromJson(Map<String, dynamic> json) => _$MfLeaveRequestFromJson(json);

  Map<String, dynamic> toJson() => _$MfLeaveRequestToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfLeaveRequestStatusEnum {
@JsonValue(r'pending')
pending(r'pending'),
@JsonValue(r'approved')
approved(r'approved'),
@JsonValue(r'rejected')
rejected(r'rejected'),
@JsonValue(r'cancelled')
cancelled(r'cancelled');

const MfLeaveRequestStatusEnum(this.value);

final String value;

@override
String toString() => value;
}



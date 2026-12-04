//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_leave_create.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLeaveCreate {
  /// Returns a new [MfLeaveCreate] instance.
  MfLeaveCreate({

    required  this.from,

    required  this.to,

     this.reason,

     this.clientId,
  });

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
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;



  @JsonKey(
    
    name: r'clientId',
    required: false,
    includeIfNull: false,
  )


  final String? clientId;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLeaveCreate &&
      other.from == from &&
      other.to == to &&
      other.reason == reason &&
      other.clientId == clientId;

    @override
    int get hashCode =>
        from.hashCode +
        to.hashCode +
        reason.hashCode +
        clientId.hashCode;

  factory MfLeaveCreate.fromJson(Map<String, dynamic> json) => _$MfLeaveCreateFromJson(json);

  Map<String, dynamic> toJson() => _$MfLeaveCreateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


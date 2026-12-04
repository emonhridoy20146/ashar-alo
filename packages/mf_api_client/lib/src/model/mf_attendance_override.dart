//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_attendance_override.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfAttendanceOverride {
  /// Returns a new [MfAttendanceOverride] instance.
  MfAttendanceOverride({

    required  this.status,

    required  this.reason,
  });

  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final String status;



  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final String reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfAttendanceOverride &&
      other.status == status &&
      other.reason == reason;

    @override
    int get hashCode =>
        status.hashCode +
        reason.hashCode;

  factory MfAttendanceOverride.fromJson(Map<String, dynamic> json) => _$MfAttendanceOverrideFromJson(json);

  Map<String, dynamic> toJson() => _$MfAttendanceOverrideToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


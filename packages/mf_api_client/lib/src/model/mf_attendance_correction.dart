//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_attendance_correction.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfAttendanceCorrection {
  /// Returns a new [MfAttendanceCorrection] instance.
  MfAttendanceCorrection({

    required  this.userId,

    required  this.date,

     this.type,

     this.at,

    required  this.reason,
  });

  @JsonKey(
    
    name: r'userId',
    required: true,
    includeIfNull: false,
  )


  final String userId;



  @JsonKey(
    
    name: r'date',
    required: true,
    includeIfNull: false,
  )


  final DateTime date;



  @JsonKey(
    
    name: r'type',
    required: false,
    includeIfNull: false,
  )


  final String? type;



  @JsonKey(
    
    name: r'at',
    required: false,
    includeIfNull: false,
  )


  final DateTime? at;



  @JsonKey(
    
    name: r'reason',
    required: true,
    includeIfNull: false,
  )


  final String reason;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfAttendanceCorrection &&
      other.userId == userId &&
      other.date == date &&
      other.type == type &&
      other.at == at &&
      other.reason == reason;

    @override
    int get hashCode =>
        userId.hashCode +
        date.hashCode +
        type.hashCode +
        at.hashCode +
        reason.hashCode;

  factory MfAttendanceCorrection.fromJson(Map<String, dynamic> json) => _$MfAttendanceCorrectionFromJson(json);

  Map<String, dynamic> toJson() => _$MfAttendanceCorrectionToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


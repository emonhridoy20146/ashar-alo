//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_attendance_days200_response_summary.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfAttendanceDays200ResponseSummary {
  /// Returns a new [MfAttendanceDays200ResponseSummary] instance.
  MfAttendanceDays200ResponseSummary({

     this.present,

     this.late_,

     this.absent,

     this.leave,

     this.notStarted,

     this.onBreak,
  });

  @JsonKey(
    
    name: r'present',
    required: false,
    includeIfNull: false,
  )


  final int? present;



  @JsonKey(
    
    name: r'late',
    required: false,
    includeIfNull: false,
  )


  final int? late_;



  @JsonKey(
    
    name: r'absent',
    required: false,
    includeIfNull: false,
  )


  final int? absent;



  @JsonKey(
    
    name: r'leave',
    required: false,
    includeIfNull: false,
  )


  final int? leave;



  @JsonKey(
    
    name: r'notStarted',
    required: false,
    includeIfNull: false,
  )


  final int? notStarted;



  @JsonKey(
    
    name: r'onBreak',
    required: false,
    includeIfNull: false,
  )


  final int? onBreak;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfAttendanceDays200ResponseSummary &&
      other.present == present &&
      other.late_ == late_ &&
      other.absent == absent &&
      other.leave == leave &&
      other.notStarted == notStarted &&
      other.onBreak == onBreak;

    @override
    int get hashCode =>
        present.hashCode +
        late_.hashCode +
        absent.hashCode +
        leave.hashCode +
        notStarted.hashCode +
        onBreak.hashCode;

  factory MfAttendanceDays200ResponseSummary.fromJson(Map<String, dynamic> json) => _$MfAttendanceDays200ResponseSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$MfAttendanceDays200ResponseSummaryToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


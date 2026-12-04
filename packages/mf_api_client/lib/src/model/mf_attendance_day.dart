//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_attendance_event.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_attendance_day.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfAttendanceDay {
  /// Returns a new [MfAttendanceDay] instance.
  MfAttendanceDay({

    required  this.userId,

    required  this.date,

    required  this.status,

     this.late_,

     this.lateMin,

     this.breaks,

     this.overrideValue,

     this.events,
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
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final String status;



  @JsonKey(
    
    name: r'late',
    required: false,
    includeIfNull: false,
  )


  final bool? late_;



  @JsonKey(
    
    name: r'lateMin',
    required: false,
    includeIfNull: false,
  )


  final int? lateMin;



  @JsonKey(
    
    name: r'breaks',
    required: false,
    includeIfNull: false,
  )


  final List<Map<String, Object>>? breaks;



  @JsonKey(
    
    name: r'override',
    required: false,
    includeIfNull: false,
  )


  final Map<String, Object>? overrideValue;



  @JsonKey(
    
    name: r'events',
    required: false,
    includeIfNull: false,
  )


  final List<MfAttendanceEvent>? events;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfAttendanceDay &&
      other.userId == userId &&
      other.date == date &&
      other.status == status &&
      other.late_ == late_ &&
      other.lateMin == lateMin &&
      other.breaks == breaks &&
      other.overrideValue == overrideValue &&
      other.events == events;

    @override
    int get hashCode =>
        userId.hashCode +
        date.hashCode +
        status.hashCode +
        late_.hashCode +
        lateMin.hashCode +
        breaks.hashCode +
        overrideValue.hashCode +
        events.hashCode;

  factory MfAttendanceDay.fromJson(Map<String, dynamic> json) => _$MfAttendanceDayFromJson(json);

  Map<String, dynamic> toJson() => _$MfAttendanceDayToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


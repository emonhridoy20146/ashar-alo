//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_schedule.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfSchedule {
  /// Returns a new [MfSchedule] instance.
  MfSchedule({

    required  this.lines,

     this.expectedByTodayPoisha,

    required  this.arrearsPoisha,

    required  this.missedCount,
  });

  @JsonKey(
    
    name: r'lines',
    required: true,
    includeIfNull: false,
  )


  final List<Map<String, Object>> lines;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'expectedByTodayPoisha',
    required: false,
    includeIfNull: false,
  )


  final int? expectedByTodayPoisha;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'arrearsPoisha',
    required: true,
    includeIfNull: false,
  )


  final int arrearsPoisha;



  @JsonKey(
    
    name: r'missedCount',
    required: true,
    includeIfNull: false,
  )


  final int missedCount;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfSchedule &&
      other.lines == lines &&
      other.expectedByTodayPoisha == expectedByTodayPoisha &&
      other.arrearsPoisha == arrearsPoisha &&
      other.missedCount == missedCount;

    @override
    int get hashCode =>
        lines.hashCode +
        expectedByTodayPoisha.hashCode +
        arrearsPoisha.hashCode +
        missedCount.hashCode;

  factory MfSchedule.fromJson(Map<String, dynamic> json) => _$MfScheduleFromJson(json);

  Map<String, dynamic> toJson() => _$MfScheduleToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


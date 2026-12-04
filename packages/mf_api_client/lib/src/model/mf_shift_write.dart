//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_shift_write.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfShiftWrite {
  /// Returns a new [MfShiftWrite] instance.
  MfShiftWrite({

     this.name,

     this.startTime,

     this.endTime,

     this.graceMin,

     this.breakMin,

     this.active,
  });

  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final MfName? name;



  @JsonKey(
    
    name: r'startTime',
    required: false,
    includeIfNull: false,
  )


  final String? startTime;



  @JsonKey(
    
    name: r'endTime',
    required: false,
    includeIfNull: false,
  )


  final String? endTime;



  @JsonKey(
    
    name: r'graceMin',
    required: false,
    includeIfNull: false,
  )


  final int? graceMin;



  @JsonKey(
    
    name: r'breakMin',
    required: false,
    includeIfNull: false,
  )


  final int? breakMin;



  @JsonKey(
    
    name: r'active',
    required: false,
    includeIfNull: false,
  )


  final bool? active;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfShiftWrite &&
      other.name == name &&
      other.startTime == startTime &&
      other.endTime == endTime &&
      other.graceMin == graceMin &&
      other.breakMin == breakMin &&
      other.active == active;

    @override
    int get hashCode =>
        name.hashCode +
        startTime.hashCode +
        endTime.hashCode +
        graceMin.hashCode +
        breakMin.hashCode +
        active.hashCode;

  factory MfShiftWrite.fromJson(Map<String, dynamic> json) => _$MfShiftWriteFromJson(json);

  Map<String, dynamic> toJson() => _$MfShiftWriteToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


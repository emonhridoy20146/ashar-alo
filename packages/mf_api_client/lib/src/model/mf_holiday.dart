//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_holiday.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfHoliday {
  /// Returns a new [MfHoliday] instance.
  MfHoliday({

    required  this.id,

    required  this.date,

    required  this.name,

    required  this.branchIds,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'date',
    required: true,
    includeIfNull: false,
  )


  final DateTime date;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final MfName name;



  @JsonKey(
    
    name: r'branchIds',
    required: true,
    includeIfNull: false,
  )


  final List<String> branchIds;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfHoliday &&
      other.id == id &&
      other.date == date &&
      other.name == name &&
      other.branchIds == branchIds;

    @override
    int get hashCode =>
        id.hashCode +
        date.hashCode +
        name.hashCode +
        branchIds.hashCode;

  factory MfHoliday.fromJson(Map<String, dynamic> json) => _$MfHolidayFromJson(json);

  Map<String, dynamic> toJson() => _$MfHolidayToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_holiday_create.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfHolidayCreate {
  /// Returns a new [MfHolidayCreate] instance.
  MfHolidayCreate({

    required  this.date,

    required  this.name,

     this.branchIds,
  });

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
    required: false,
    includeIfNull: false,
  )


  final List<String>? branchIds;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfHolidayCreate &&
      other.date == date &&
      other.name == name &&
      other.branchIds == branchIds;

    @override
    int get hashCode =>
        date.hashCode +
        name.hashCode +
        branchIds.hashCode;

  factory MfHolidayCreate.fromJson(Map<String, dynamic> json) => _$MfHolidayCreateFromJson(json);

  Map<String, dynamic> toJson() => _$MfHolidayCreateToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


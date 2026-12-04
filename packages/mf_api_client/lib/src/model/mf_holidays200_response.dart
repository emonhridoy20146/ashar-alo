//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_holiday.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_holidays200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfHolidays200Response {
  /// Returns a new [MfHolidays200Response] instance.
  MfHolidays200Response({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfHoliday> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfHolidays200Response &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory MfHolidays200Response.fromJson(Map<String, dynamic> json) => _$MfHolidays200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfHolidays200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


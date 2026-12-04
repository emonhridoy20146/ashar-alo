//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_point.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_customer_list_item_location.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCustomerListItemLocation {
  /// Returns a new [MfCustomerListItemLocation] instance.
  MfCustomerListItemLocation({

    required  this.status,

     this.point,
  });

  @JsonKey(
    
    name: r'status',
    required: true,
    includeIfNull: false,
  )


  final MfCustomerListItemLocationStatusEnum status;



  @JsonKey(
    
    name: r'point',
    required: false,
    includeIfNull: false,
  )


  final MfPoint? point;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCustomerListItemLocation &&
      other.status == status &&
      other.point == point;

    @override
    int get hashCode =>
        status.hashCode +
        point.hashCode;

  factory MfCustomerListItemLocation.fromJson(Map<String, dynamic> json) => _$MfCustomerListItemLocationFromJson(json);

  Map<String, dynamic> toJson() => _$MfCustomerListItemLocationToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfCustomerListItemLocationStatusEnum {
@JsonValue(r'ok')
ok(r'ok'),
@JsonValue(r'missing')
missing(r'missing');

const MfCustomerListItemLocationStatusEnum(this.value);

final String value;

@override
String toString() => value;
}



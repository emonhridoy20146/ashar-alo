//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_location_points_points_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLocationPointsPointsInner {
  /// Returns a new [MfLocationPointsPointsInner] instance.
  MfLocationPointsPointsInner({

    required  this.t,

    required  this.lat,

    required  this.lng,

    required  this.acc,

     this.spd,

     this.hdg,

     this.alt,

     this.act,

     this.bat,

     this.chg,

    required  this.mock,
  });

  @JsonKey(
    
    name: r't',
    required: true,
    includeIfNull: false,
  )


  final DateTime t;



  @JsonKey(
    
    name: r'lat',
    required: true,
    includeIfNull: false,
  )


  final num lat;



  @JsonKey(
    
    name: r'lng',
    required: true,
    includeIfNull: false,
  )


  final num lng;



  @JsonKey(
    
    name: r'acc',
    required: true,
    includeIfNull: false,
  )


  final num acc;



  @JsonKey(
    
    name: r'spd',
    required: false,
    includeIfNull: false,
  )


  final num? spd;



  @JsonKey(
    
    name: r'hdg',
    required: false,
    includeIfNull: false,
  )


  final num? hdg;



  @JsonKey(
    
    name: r'alt',
    required: false,
    includeIfNull: false,
  )


  final num? alt;



  @JsonKey(
    
    name: r'act',
    required: false,
    includeIfNull: false,
  )


  final String? act;



  @JsonKey(
    
    name: r'bat',
    required: false,
    includeIfNull: false,
  )


  final num? bat;



  @JsonKey(
    
    name: r'chg',
    required: false,
    includeIfNull: false,
  )


  final bool? chg;



  @JsonKey(
    
    name: r'mock',
    required: true,
    includeIfNull: false,
  )


  final bool mock;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLocationPointsPointsInner &&
      other.t == t &&
      other.lat == lat &&
      other.lng == lng &&
      other.acc == acc &&
      other.spd == spd &&
      other.hdg == hdg &&
      other.alt == alt &&
      other.act == act &&
      other.bat == bat &&
      other.chg == chg &&
      other.mock == mock;

    @override
    int get hashCode =>
        t.hashCode +
        lat.hashCode +
        lng.hashCode +
        acc.hashCode +
        spd.hashCode +
        hdg.hashCode +
        alt.hashCode +
        act.hashCode +
        bat.hashCode +
        chg.hashCode +
        mock.hashCode;

  factory MfLocationPointsPointsInner.fromJson(Map<String, dynamic> json) => _$MfLocationPointsPointsInnerFromJson(json);

  Map<String, dynamic> toJson() => _$MfLocationPointsPointsInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


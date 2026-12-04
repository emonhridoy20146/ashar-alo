//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_point.dart';
import 'package:mf_api_client/src/model/mf_pay_state.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_map_pins_pins_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfMapPinsPinsInner {
  /// Returns a new [MfMapPinsPinsInner] instance.
  MfMapPinsPinsInner({

    required  this.id,

    required  this.point,

    required  this.payState,

    required  this.name,

     this.outstandingPoisha,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'point',
    required: true,
    includeIfNull: false,
  )


  final MfPoint point;



  @JsonKey(
    
    name: r'payState',
    required: true,
    includeIfNull: false,
  )


  final MfPayState payState;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



      /// Poisha (1 taka = 100 poisha)
  @JsonKey(
    
    name: r'outstandingPoisha',
    required: false,
    includeIfNull: false,
  )


  final int? outstandingPoisha;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfMapPinsPinsInner &&
      other.id == id &&
      other.point == point &&
      other.payState == payState &&
      other.name == name &&
      other.outstandingPoisha == outstandingPoisha;

    @override
    int get hashCode =>
        id.hashCode +
        point.hashCode +
        payState.hashCode +
        name.hashCode +
        outstandingPoisha.hashCode;

  factory MfMapPinsPinsInner.fromJson(Map<String, dynamic> json) => _$MfMapPinsPinsInnerFromJson(json);

  Map<String, dynamic> toJson() => _$MfMapPinsPinsInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


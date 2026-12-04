//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_address.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfAddress {
  /// Returns a new [MfAddress] instance.
  MfAddress({

    required  this.line,

     this.village,

     this.union,

     this.upazila,

     this.district,
  });

  @JsonKey(
    
    name: r'line',
    required: true,
    includeIfNull: false,
  )


  final String line;



  @JsonKey(
    
    name: r'village',
    required: false,
    includeIfNull: false,
  )


  final String? village;



  @JsonKey(
    
    name: r'union',
    required: false,
    includeIfNull: false,
  )


  final String? union;



  @JsonKey(
    
    name: r'upazila',
    required: false,
    includeIfNull: false,
  )


  final String? upazila;



  @JsonKey(
    
    name: r'district',
    required: false,
    includeIfNull: false,
  )


  final String? district;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfAddress &&
      other.line == line &&
      other.village == village &&
      other.union == union &&
      other.upazila == upazila &&
      other.district == district;

    @override
    int get hashCode =>
        line.hashCode +
        village.hashCode +
        union.hashCode +
        upazila.hashCode +
        district.hashCode;

  factory MfAddress.fromJson(Map<String, dynamic> json) => _$MfAddressFromJson(json);

  Map<String, dynamic> toJson() => _$MfAddressToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


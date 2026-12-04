//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:json_annotation/json_annotation.dart';

part 'mf_guarantor.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfGuarantor {
  /// Returns a new [MfGuarantor] instance.
  MfGuarantor({

    required  this.name,

    required  this.phone,

    required  this.address,

     this.relation,
  });

  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final String name;



  @JsonKey(
    
    name: r'phone',
    required: true,
    includeIfNull: false,
  )


  final String phone;



  @JsonKey(
    
    name: r'address',
    required: true,
    includeIfNull: false,
  )


  final String address;



  @JsonKey(
    
    name: r'relation',
    required: false,
    includeIfNull: false,
  )


  final String? relation;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfGuarantor &&
      other.name == name &&
      other.phone == phone &&
      other.address == address &&
      other.relation == relation;

    @override
    int get hashCode =>
        name.hashCode +
        phone.hashCode +
        address.hashCode +
        relation.hashCode;

  factory MfGuarantor.fromJson(Map<String, dynamic> json) => _$MfGuarantorFromJson(json);

  Map<String, dynamic> toJson() => _$MfGuarantorToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


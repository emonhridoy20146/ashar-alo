//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_collection_customer.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCollectionCustomer {
  /// Returns a new [MfCollectionCustomer] instance.
  MfCollectionCustomer({

    required  this.id,

    required  this.name,

    required  this.code,
  });

  @JsonKey(
    
    name: r'id',
    required: true,
    includeIfNull: false,
  )


  final String id;



  @JsonKey(
    
    name: r'name',
    required: true,
    includeIfNull: false,
  )


  final MfName name;



  @JsonKey(
    
    name: r'code',
    required: true,
    includeIfNull: false,
  )


  final String code;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCollectionCustomer &&
      other.id == id &&
      other.name == name &&
      other.code == code;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        code.hashCode;

  factory MfCollectionCustomer.fromJson(Map<String, dynamic> json) => _$MfCollectionCustomerFromJson(json);

  Map<String, dynamic> toJson() => _$MfCollectionCustomerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


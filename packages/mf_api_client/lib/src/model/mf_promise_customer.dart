//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_promise_customer.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfPromiseCustomer {
  /// Returns a new [MfPromiseCustomer] instance.
  MfPromiseCustomer({

     this.id,

     this.name,

     this.code,
  });

  @JsonKey(
    
    name: r'id',
    required: false,
    includeIfNull: false,
  )


  final String? id;



  @JsonKey(
    
    name: r'name',
    required: false,
    includeIfNull: false,
  )


  final MfName? name;



  @JsonKey(
    
    name: r'code',
    required: false,
    includeIfNull: false,
  )


  final String? code;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfPromiseCustomer &&
      other.id == id &&
      other.name == name &&
      other.code == code;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        code.hashCode;

  factory MfPromiseCustomer.fromJson(Map<String, dynamic> json) => _$MfPromiseCustomerFromJson(json);

  Map<String, dynamic> toJson() => _$MfPromiseCustomerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


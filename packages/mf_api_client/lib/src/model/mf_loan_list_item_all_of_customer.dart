//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_loan_list_item_all_of_customer.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfLoanListItemAllOfCustomer {
  /// Returns a new [MfLoanListItemAllOfCustomer] instance.
  MfLoanListItemAllOfCustomer({

    required  this.id,

    required  this.name,

    required  this.fatherName,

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
    
    name: r'fatherName',
    required: true,
    includeIfNull: false,
  )


  final String fatherName;



  @JsonKey(
    
    name: r'code',
    required: true,
    includeIfNull: false,
  )


  final String code;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfLoanListItemAllOfCustomer &&
      other.id == id &&
      other.name == name &&
      other.fatherName == fatherName &&
      other.code == code;

    @override
    int get hashCode =>
        id.hashCode +
        name.hashCode +
        fatherName.hashCode +
        code.hashCode;

  factory MfLoanListItemAllOfCustomer.fromJson(Map<String, dynamic> json) => _$MfLoanListItemAllOfCustomerFromJson(json);

  Map<String, dynamic> toJson() => _$MfLoanListItemAllOfCustomerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


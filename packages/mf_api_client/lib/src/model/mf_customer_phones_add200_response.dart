//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_phone.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_customer_phones_add200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCustomerPhonesAdd200Response {
  /// Returns a new [MfCustomerPhonesAdd200Response] instance.
  MfCustomerPhonesAdd200Response({

    required  this.phones,
  });

  @JsonKey(
    
    name: r'phones',
    required: true,
    includeIfNull: false,
  )


  final List<MfPhone> phones;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCustomerPhonesAdd200Response &&
      other.phones == phones;

    @override
    int get hashCode =>
        phones.hashCode;

  factory MfCustomerPhonesAdd200Response.fromJson(Map<String, dynamic> json) => _$MfCustomerPhonesAdd200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfCustomerPhonesAdd200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


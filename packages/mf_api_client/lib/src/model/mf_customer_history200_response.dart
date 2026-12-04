//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_audit_entry.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_customer_history200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfCustomerHistory200Response {
  /// Returns a new [MfCustomerHistory200Response] instance.
  MfCustomerHistory200Response({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfAuditEntry> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfCustomerHistory200Response &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory MfCustomerHistory200Response.fromJson(Map<String, dynamic> json) => _$MfCustomerHistory200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfCustomerHistory200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


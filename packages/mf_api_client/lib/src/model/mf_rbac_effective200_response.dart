//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_effective_permission.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_rbac_effective200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfRbacEffective200Response {
  /// Returns a new [MfRbacEffective200Response] instance.
  MfRbacEffective200Response({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfEffectivePermission> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfRbacEffective200Response &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory MfRbacEffective200Response.fromJson(Map<String, dynamic> json) => _$MfRbacEffective200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfRbacEffective200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


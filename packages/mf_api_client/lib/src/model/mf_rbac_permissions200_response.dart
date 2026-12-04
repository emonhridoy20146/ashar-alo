//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_permission_def.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_rbac_permissions200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfRbacPermissions200Response {
  /// Returns a new [MfRbacPermissions200Response] instance.
  MfRbacPermissions200Response({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfPermissionDef> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfRbacPermissions200Response &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory MfRbacPermissions200Response.fromJson(Map<String, dynamic> json) => _$MfRbacPermissions200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfRbacPermissions200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


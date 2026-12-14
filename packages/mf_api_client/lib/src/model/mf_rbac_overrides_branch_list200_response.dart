//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_rbac_overrides_branch_list200_response_items_inner.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_rbac_overrides_branch_list200_response.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfRbacOverridesBranchList200Response {
  /// Returns a new [MfRbacOverridesBranchList200Response] instance.
  MfRbacOverridesBranchList200Response({

    required  this.items,
  });

  @JsonKey(
    
    name: r'items',
    required: true,
    includeIfNull: false,
  )


  final List<MfRbacOverridesBranchList200ResponseItemsInner> items;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfRbacOverridesBranchList200Response &&
      other.items == items;

    @override
    int get hashCode =>
        items.hashCode;

  factory MfRbacOverridesBranchList200Response.fromJson(Map<String, dynamic> json) => _$MfRbacOverridesBranchList200ResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MfRbacOverridesBranchList200ResponseToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


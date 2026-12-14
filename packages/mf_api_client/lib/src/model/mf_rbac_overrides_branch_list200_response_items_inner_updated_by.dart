//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_name.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_rbac_overrides_branch_list200_response_items_inner_updated_by.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfRbacOverridesBranchList200ResponseItemsInnerUpdatedBy {
  /// Returns a new [MfRbacOverridesBranchList200ResponseItemsInnerUpdatedBy] instance.
  MfRbacOverridesBranchList200ResponseItemsInnerUpdatedBy({

     this.id,

     this.name,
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





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfRbacOverridesBranchList200ResponseItemsInnerUpdatedBy &&
      other.id == id &&
      other.name == name;

    @override
    int get hashCode =>
        id.hashCode +
        (name == null ? 0 : name.hashCode);

  factory MfRbacOverridesBranchList200ResponseItemsInnerUpdatedBy.fromJson(Map<String, dynamic> json) => _$MfRbacOverridesBranchList200ResponseItemsInnerUpdatedByFromJson(json);

  Map<String, dynamic> toJson() => _$MfRbacOverridesBranchList200ResponseItemsInnerUpdatedByToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


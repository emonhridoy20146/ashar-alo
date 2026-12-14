//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:mf_api_client/src/model/mf_rbac_overrides_branch_list200_response_items_inner_updated_by.dart';
import 'package:json_annotation/json_annotation.dart';

part 'mf_rbac_overrides_branch_list200_response_items_inner.g.dart';


@JsonSerializable(
  checked: true,
  createToJson: true,
  disallowUnrecognizedKeys: false,
  explicitToJson: true,
)
class MfRbacOverridesBranchList200ResponseItemsInner {
  /// Returns a new [MfRbacOverridesBranchList200ResponseItemsInner] instance.
  MfRbacOverridesBranchList200ResponseItemsInner({

    required  this.branchId,

     this.role,

    required  this.key,

    required  this.effect,

     this.reason,

     this.updatedBy,

     this.updatedAt,
  });

  @JsonKey(
    
    name: r'branchId',
    required: true,
    includeIfNull: false,
  )


  final String branchId;



  @JsonKey(
    
    name: r'role',
    required: false,
    includeIfNull: false,
  )


  final String? role;



  @JsonKey(
    
    name: r'key',
    required: true,
    includeIfNull: false,
  )


  final String key;



  @JsonKey(
    
    name: r'effect',
    required: true,
    includeIfNull: false,
  )


  final MfRbacOverridesBranchList200ResponseItemsInnerEffectEnum effect;



  @JsonKey(
    
    name: r'reason',
    required: false,
    includeIfNull: false,
  )


  final String? reason;



  @JsonKey(
    
    name: r'updatedBy',
    required: false,
    includeIfNull: false,
  )


  final MfRbacOverridesBranchList200ResponseItemsInnerUpdatedBy? updatedBy;



  @JsonKey(
    
    name: r'updatedAt',
    required: false,
    includeIfNull: false,
  )


  final DateTime? updatedAt;





    @override
    bool operator ==(Object other) => identical(this, other) || other is MfRbacOverridesBranchList200ResponseItemsInner &&
      other.branchId == branchId &&
      other.role == role &&
      other.key == key &&
      other.effect == effect &&
      other.reason == reason &&
      other.updatedBy == updatedBy &&
      other.updatedAt == updatedAt;

    @override
    int get hashCode =>
        branchId.hashCode +
        (role == null ? 0 : role.hashCode) +
        key.hashCode +
        effect.hashCode +
        reason.hashCode +
        updatedBy.hashCode +
        (updatedAt == null ? 0 : updatedAt.hashCode);

  factory MfRbacOverridesBranchList200ResponseItemsInner.fromJson(Map<String, dynamic> json) => _$MfRbacOverridesBranchList200ResponseItemsInnerFromJson(json);

  Map<String, dynamic> toJson() => _$MfRbacOverridesBranchList200ResponseItemsInnerToJson(this);

  @override
  String toString() {
    return toJson().toString();
  }

}


enum MfRbacOverridesBranchList200ResponseItemsInnerEffectEnum {
@JsonValue(r'allow')
allow(r'allow'),
@JsonValue(r'deny')
deny(r'deny');

const MfRbacOverridesBranchList200ResponseItemsInnerEffectEnum(this.value);

final String value;

@override
String toString() => value;
}


